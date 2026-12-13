// Copyright 2026 The MediaPipe Authors.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

#include "mediapipe/calculators/tensor/nnapi_pose_input.h"

// Resolve API 26/29 entry points at runtime to preserve MediaPipe's API 21
// Tensor ABI.
#include <EGL/egl.h>
#include <EGL/eglext.h>
#include <GLES3/gl31.h>

// gl2ext.h needs the GL types and calling conventions declared by gl31.h.
#include <GLES2/gl2ext.h>
#include <android/hardware_buffer.h>
#include <dlfcn.h>
#include <jni.h>
#include <unistd.h>

#include <cstdint>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <utility>

#include "absl/cleanup/cleanup.h"
#include "mediapipe/framework/port/ret_check.h"
#include "tflite/delegates/nnapi/nnapi_delegate.h"
#include "tflite/interpreter.h"
#include "tflite/nnapi/nnapi_implementation.h"

namespace mediapipe::pose_pipe {
constexpr int kBytes = 256 * 256 * 3 * sizeof(float);
using NnDelegate = tflite::StatefulNnApiDelegate;

namespace {
struct FreeEvent {
  void operator()(ANeuralNetworksEvent* event) const {
    NnApiImplementation()->ANeuralNetworksEvent_free(event);
  }
};
using Event = std::unique_ptr<ANeuralNetworksEvent, FreeEvent>;

// Owned by the synchronous Invoke stack on the graph worker, which may
// differ from the EGL owner. Each lane has its own dependency.
struct Dependency {
  const ANeuralNetworksEvent* event;
  bool consumed = false;
};
thread_local Dependency* pending = nullptr;

int Compute(ANeuralNetworksExecution* execution, ANeuralNetworksBurst* burst) {
  const auto* api = NnApiImplementation();
  if (!pending) {
    return burst ? api->ANeuralNetworksExecution_burstCompute(execution, burst)
                 : api->ANeuralNetworksExecution_compute(execution);
  }
  if (pending->consumed) return ANEURALNETWORKS_BAD_STATE;
  pending->consumed = true;
  ANeuralNetworksEvent* done = nullptr;
  const int status = api->ANeuralNetworksExecution_startComputeWithDependencies(
      execution, &pending->event, 1, 0, &done);
  Event completion(done);
  if (status != ANEURALNETWORKS_NO_ERROR) return status;
  if (!completion) return ANEURALNETWORKS_OP_FAILED;
  // LiteRT reads outputs immediately after this callback. Never retry a
  // submitted execution or recycle the slot before completion.
  return api->ANeuralNetworksEvent_wait(completion.get());
}

Event ExportFence() {
  const auto* api = NnApiImplementation();
  static auto create = reinterpret_cast<PFNEGLCREATESYNCKHRPROC>(
      eglGetProcAddress("eglCreateSyncKHR"));
  static auto destroy = reinterpret_cast<PFNEGLDESTROYSYNCKHRPROC>(
      eglGetProcAddress("eglDestroySyncKHR"));
  static auto duplicate = reinterpret_cast<PFNEGLDUPNATIVEFENCEFDANDROIDPROC>(
      eglGetProcAddress("eglDupNativeFenceFDANDROID"));
  if (!create || !destroy || !duplicate || api->android_sdk_version < 30 ||
      !api->ANeuralNetworksEvent_createFromSyncFenceFd ||
      !api->ANeuralNetworksExecution_startComputeWithDependencies ||
      !api->ANeuralNetworksEvent_wait || !api->ANeuralNetworksEvent_free)
    return {};
  EGLDisplay display = eglGetCurrentDisplay();
  if (display == EGL_NO_DISPLAY) return {};
  EGLSyncKHR fence = create(display, EGL_SYNC_NATIVE_FENCE_ANDROID, nullptr);
  if (fence == EGL_NO_SYNC_KHR) return {};
  glFlush();
  const int fd = duplicate(display, fence);
  const auto destroyed = destroy(display, fence);
  if (fd < 0) return {};
  auto close_fd = absl::MakeCleanup([fd] { close(fd); });
  if (!destroyed) return {};
  ANeuralNetworksEvent* raw = nullptr;
  const int status = api->ANeuralNetworksEvent_createFromSyncFenceFd(fd, &raw);
  Event event(raw);
  if (status != ANEURALNETWORKS_NO_ERROR) return {};
  return event;
}
}  // namespace

// Private copy. Ordinary/acquisition frames retain the driver's stock calls.
const NnApi* ExecutionApi() {
  static const NnApi api = [] {
    NnApi copy = *NnApiImplementation();
    copy.ANeuralNetworksExecution_compute =
        [](ANeuralNetworksExecution* e) { return Compute(e, nullptr); };
    // LiteRT forces bursts on some driver feature levels despite the options.
    copy.ANeuralNetworksExecution_burstCompute = &Compute;
    return copy;
  }();
  return &api;
}

// Graph workers can differ from the EGL owner. The key is the actual borrowed
// tensor address, never a timestamp or a lane index shared across generations.
struct Slot {
  void* key = nullptr;
  AHardwareBuffer* ahb = nullptr;
  ANeuralNetworksMemory* memory = nullptr;
  void (*release)(AHardwareBuffer*) = nullptr;
  void (*free_memory)(ANeuralNetworksMemory*) = nullptr;
  NnDelegate* owner = nullptr;
  TfLiteBufferHandle handle = kTfLiteNullBufferHandle;
  Event dependency;
  enum { Idle, Armed, Running, Complete, Failed } state = Idle;
  jlong token = 0;

  ~Slot() {
    if (memory) free_memory(memory);
    if (ahb) release(ahb);
  }
};
namespace {
std::mutex guard;
// Never retain the registry mutex across a driver call, GL wait or inference.
std::unordered_map<const void*, std::shared_ptr<Slot>> live;
jlong next_token = 0;
// Kept loaded for the lifetime of the JNI DSO, including late graph teardown.
static int Import(Slot& s) {
  static void* android = dlopen("libandroid.so", RTLD_NOW);
  static void* nn = dlopen("libneuralnetworks.so", RTLD_NOW);
  if (!android || !nn) return -1;
  auto allocate =
      reinterpret_cast<int (*)(const AHardwareBuffer_Desc*, AHardwareBuffer**)>(
          dlsym(android, "AHardwareBuffer_allocate"));
  s.release = reinterpret_cast<decltype(s.release)>(
      dlsym(android, "AHardwareBuffer_release"));
  auto create =
      reinterpret_cast<ANeuralNetworksMemory_createFromAHardwareBuffer_fn>(
          dlsym(nn, "ANeuralNetworksMemory_createFromAHardwareBuffer"));
  s.free_memory = reinterpret_cast<decltype(s.free_memory)>(
      dlsym(nn, "ANeuralNetworksMemory_free"));
  auto client = reinterpret_cast<PFNEGLGETNATIVECLIENTBUFFERANDROIDPROC>(
      eglGetProcAddress("eglGetNativeClientBufferANDROID"));
  auto storage = reinterpret_cast<PFNGLBUFFERSTORAGEEXTERNALEXTPROC>(
      eglGetProcAddress("glBufferStorageExternalEXT"));
  if (!allocate || !s.release || !create || !s.free_memory || !client ||
      !storage)
    return -2;
  AHardwareBuffer_Desc desc{};
  desc.width = kBytes;
  desc.height = desc.layers = 1;
  desc.format = AHARDWAREBUFFER_FORMAT_BLOB;
  desc.usage = AHARDWAREBUFFER_USAGE_GPU_DATA_BUFFER;
  if (allocate(&desc, &s.ahb) != 0) return -3;
  const int status = create(s.ahb, &s.memory);
  if (status != 0 || !s.memory) return -100 - status;
  EGLClientBuffer buffer = client(s.ahb);
  if (!buffer) return -4;
  // The calling EGL owner has bound its fresh SSBO, and deletes it before
  // detaching the registration.
  storage(GL_SHADER_STORAGE_BUFFER, 0, kBytes, buffer, 0);
  GLenum error = glGetError();
  return error == GL_NO_ERROR ? 0 : -1000 - static_cast<int>(error);
}

}  // namespace

#define PIPE_JNI(method) Java_com_formfocus_pipe_Transport_##method
extern "C" JNIEXPORT jlong JNICALL PIPE_JNI(attach)(JNIEnv* env, jobject,
                                                    jobject cpu) {
  if (!cpu || env->GetDirectBufferCapacity(cpu) != kBytes) return -5;
  auto s = std::make_shared<Slot>();
  s->key = env->GetDirectBufferAddress(cpu);
  if (!s->key) return -6;
  const int result = Import(*s);
  if (result != 0) return result;
  std::lock_guard<std::mutex> lock(guard);
  if (live.count(s->key) || next_token == INT64_MAX) return -7;
  s->token = ++next_token;
  live.emplace(s->key, s);
  return s->token;
}

extern "C" JNIEXPORT jboolean JNICALL PIPE_JNI(begin)(JNIEnv* env, jobject,
                                                      jobject cpu, jlong token) {
  const void* key = cpu ? env->GetDirectBufferAddress(cpu) : nullptr;
  std::lock_guard<std::mutex> lock(guard);
  auto it = live.find(key);
  if (it == live.end() || it->second->token != token ||
      it->second->state != Slot::Idle)
    return false;
  it->second->state = Slot::Armed;
  return true;
}

// 1 = armed, 0 = caller must perform its bounded GL wait before begin(),
// -1 = stale registration. No driver operation runs under the registry lock.
extern "C" JNIEXPORT jint JNICALL PIPE_JNI(beginFenced)(
    JNIEnv* env, jobject, jobject cpu, jlong token) {
  const void* key = cpu ? env->GetDirectBufferAddress(cpu) : nullptr;
  Event event = ExportFence();
  std::lock_guard<std::mutex> lock(guard);
  auto it = live.find(key);
  if (it == live.end() || it->second->token != token ||
      it->second->state != Slot::Idle)
    return -1;
  if (!event) return 0;
  it->second->dependency = std::move(event);
  it->second->state = Slot::Armed;
  return 1;
}

// Acknowledge successful consumption and detach before the slot can be armed again.
extern "C" JNIEXPORT jboolean JNICALL PIPE_JNI(end)(
    JNIEnv* env, jobject, jobject cpu, jlong token) {
  const void* key = cpu ? env->GetDirectBufferAddress(cpu) : nullptr;
  std::lock_guard<std::mutex> lock(guard);
  auto it = live.find(key);
  if (it == live.end() || it->second->token != token ||
      it->second->state != Slot::Complete)
    return false;
  it->second->state = Slot::Idle;
  return true;
}

// The graph has drained and destroyed its prepared CPU buffers by now. Do not
// dereference those buffers or erase a new registration by recycled address.
extern "C" JNIEXPORT jboolean JNICALL PIPE_JNI(detach)(JNIEnv*, jobject,
                                                       jlong token) {
  std::shared_ptr<Slot> retired;
  {
    std::lock_guard<std::mutex> lock(guard);
    for (auto it = live.begin(); it != live.end(); ++it) {
      if (it->second->token != token) continue;
      if (it->second->state == Slot::Running) return false;
      retired = std::move(it->second);
      live.erase(it);
      break;
    }
  }
  return retired != nullptr;
}

#undef PIPE_JNI

static std::shared_ptr<Slot> Claim(const void* key) {
  std::lock_guard<std::mutex> lock(guard);
  auto it = live.find(key);
  if (it != live.end() && it->second->state == Slot::Armed) {
    it->second->state = Slot::Running;
    return it->second;
  }
  return nullptr;
}

absl::StatusOr<TfLiteStatus> Binding::Invoke(tflite::Interpreter& interpreter,
                                             TfLiteDelegate* delegate) {
  auto* tensor = interpreter.input_tensor(0);
  // A failed detach must never make a later RGBA frame read stale shared input.
  RET_CHECK(tensor->buffer_handle == kTfLiteNullBufferHandle);
  auto s = Claim(tensor->data.raw);
  if (!s) return interpreter.Invoke();  // Acquisition or CPU-packed RGBA.
  bool success = false;
  auto complete = absl::MakeCleanup([&] {
    std::lock_guard<std::mutex> lock(guard);
    s->state = success ? Slot::Complete : Slot::Failed;
  });
  Event fence = std::move(s->dependency);
  RET_CHECK(!pending);
  // Claim only updates the registration. This serialized runner still owns
  // the interpreter and checked its buffer handle before the unclaimed path.
  RET_CHECK(tensor->type == kTfLiteFloat32 && tensor->bytes == kBytes && delegate);
  // SignatureRunner exposes non-releasing swaps. Interpreter::SetBufferHandle
  // would free the registration every time we restore the CPU input.
  if (!signature) {
    signature = interpreter.GetSignatureRunner(nullptr);
    RET_CHECK(signature && signature->input_names().size() == 1);
    input = signature->input_names().front();
  }
  RET_CHECK(input && signature->input_tensor(input) == tensor);
  auto* nn = static_cast<NnDelegate*>(delegate);
  if (!s->owner) {
    RET_CHECK(!retained[1]);
    retained[retained[0] ? 1 : 0] = s;
    s->owner = nn;
    s->handle = nn->RegisterNnapiMemory(s->memory, nullptr, nullptr);
  }
  RET_CHECK(s->owner == nn && s->handle >= 0);
  RET_CHECK_EQ(signature->SetInputBufferHandle(input, s->handle, nn, false),
               kTfLiteOk);
  Dependency dependency{fence.get()};
  const TfLiteStatus status = [&] {
    if (fence) pending = &dependency;
    auto clear = absl::MakeCleanup([] { pending = nullptr; });
    return interpreter.Invoke();
  }();
  // Detach even on error. Keep the registration and its execution-cache
  // identity alive across frames. The next invocation may be acquisition.
  RET_CHECK_EQ(signature->SetInputBufferHandle(input, kTfLiteNullBufferHandle,
                                               delegate, false),
               kTfLiteOk);
  RET_CHECK(!fence || dependency.consumed);
  success = status == kTfLiteOk;
  return status;
}
}  // namespace mediapipe::pose_pipe
