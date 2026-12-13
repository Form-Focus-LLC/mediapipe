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
#include <arm_neon.h>
#include <dlfcn.h>
#include <jni.h>
#include <unistd.h>

#include <atomic>
#include <chrono>
#include <cstdint>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <utility>

#include "absl/cleanup/cleanup.h"
#include "mediapipe/framework/port/pose_trace.h"
#include "mediapipe/framework/port/ret_check.h"
#include "tflite/delegates/nnapi/nnapi_delegate.h"
#include "tflite/interpreter.h"
#include "tflite/nnapi/nnapi_implementation.h"

namespace mediapipe::pose_pipe {
constexpr int kBytes = 256 * 256 * 3 * sizeof(float);
using Clock = std::chrono::steady_clock;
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
    pose_trace::Scope compute(burst ? "MP.burstCompute" : "MP.compute");
    return burst ? api->ANeuralNetworksExecution_burstCompute(execution, burst)
                 : api->ANeuralNetworksExecution_compute(execution);
  }
  if (pending->consumed) return ANEURALNETWORKS_BAD_STATE;
  pending->consumed = true;
  ANeuralNetworksEvent* done = nullptr;
  int status;
  {
    pose_trace::Scope submit("MP.submitDependency");
    status = api->ANeuralNetworksExecution_startComputeWithDependencies(
        execution, &pending->event, 1, 0, &done);
  }
  Event completion(done);
  if (status != ANEURALNETWORKS_NO_ERROR) return status;
  if (!completion) return ANEURALNETWORKS_OP_FAILED;
  // LiteRT reads outputs immediately after this callback. Never retry a
  // submitted execution or recycle the slot before completion.
  pose_trace::Scope wait("MP.waitCompletion");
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
  EGLSyncKHR fence;
  {
    pose_trace::Scope create_fence("MP.createFence");
    fence = create(display, EGL_SYNC_NATIVE_FENCE_ANDROID, nullptr);
  }
  if (fence == EGL_NO_SYNC_KHR) return {};
  {
    pose_trace::Scope flush("MP.flushFence");
    glFlush();
  }
  const int fd = duplicate(display, fence);
  const auto destroyed = destroy(display, fence);
  if (fd < 0) return {};
  auto close_fd = absl::MakeCleanup([fd] { close(fd); });
  if (!destroyed) return {};
  ANeuralNetworksEvent* raw = nullptr;
  int status;
  {
    pose_trace::Scope import_event("MP.importFence");
    status = api->ANeuralNetworksEvent_createFromSyncFenceFd(fd, &raw);
  }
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
  bool direct = false;
  enum { Idle, Armed, Running, Complete } state = Idle;
  int64_t invoke_ns = 0;
  int64_t trace_id = 0;
  jlong token = 0;

  ~Slot() {
    if (memory) free_memory(memory);
    if (ahb) release(ahb);
  }
};
namespace {
std::mutex guard;
std::shared_ptr<Slot> slots[2];
// Live registrations are independent of the isolated benchmark's two slots.
// Never retain the registry mutex across a driver call, GL wait or inference.
std::unordered_map<const void*, std::shared_ptr<Slot>> live;
jlong next_token = 0;
// The landmark subgraph rewrites timestamps. Carry an independent ID through
// the exclusive slot until acknowledgement, without publishing addresses.
std::atomic<int64_t> next_trace_id{0};

void TraceAck(int64_t id) {
  if (!id) return;
  pose_trace::Scope ack("MP.ack");
  ack.Counter("MP.ackId", id);
}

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
  // reset.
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
                                                      jobject cpu, jlong token,
                                                      jboolean direct) {
  const void* key = cpu ? env->GetDirectBufferAddress(cpu) : nullptr;
  std::lock_guard<std::mutex> lock(guard);
  auto it = live.find(key);
  if (it == live.end() || it->second->token != token ||
      it->second->state != Slot::Idle)
    return false;
  it->second->direct = direct;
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
  it->second->direct = true;
  it->second->state = Slot::Armed;
  return 1;
}

extern "C" JNIEXPORT jlong JNICALL PIPE_JNI(end)(JNIEnv* env, jobject,
                                                 jobject cpu, jlong token) {
  const void* key = cpu ? env->GetDirectBufferAddress(cpu) : nullptr;
  int64_t id, ns;
  {
    std::lock_guard<std::mutex> lock(guard);
    auto it = live.find(key);
    if (it == live.end() || it->second->token != token ||
        it->second->state != Slot::Complete)
      return -1;
    id = it->second->trace_id;
    ns = it->second->invoke_ns;
    it->second->state = Slot::Idle;
  }
  TraceAck(id);
  return ns;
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

extern "C" JNIEXPORT jint JNICALL PIPE_JNI(open)(JNIEnv* env, jobject, jint i,
                                                 jobject cpu, jboolean import) {
  std::lock_guard<std::mutex> lock(guard);
  if (i < 0 || i >= 2 || slots[i] || !cpu ||
      env->GetDirectBufferCapacity(cpu) != kBytes)
    return -5;
  auto s = std::make_shared<Slot>();
  s->key = env->GetDirectBufferAddress(cpu);
  if (!s->key || (slots[1 - i] && slots[1 - i]->key == s->key)) return -6;
  slots[i] = s;
  return import ? Import(*s) : 0;
}

// Called only after graph.close and EGL buffer deletion. A runner also holds
// a reference until after interpreter and delegate destruction.
extern "C" JNIEXPORT void JNICALL PIPE_JNI(reset)(JNIEnv*, jobject) {
  std::lock_guard<std::mutex> lock(guard);
  for (auto& slot : slots) slot.reset();
}

extern "C" JNIEXPORT jboolean JNICALL PIPE_JNI(arm)(JNIEnv* env, jobject,
                                                    jint i, jobject rgba) {
  std::lock_guard<std::mutex> lock(guard);
  if (i < 0 || i >= 2 || !slots[i] || slots[i]->state != Slot::Idle)
    return false;
  auto& s = *slots[i];
  s.direct = rgba == nullptr;
  if (s.direct) {
    if (!s.memory) return false;
  } else {
    if (env->GetDirectBufferCapacity(rgba) != 256 * 256 * 4) return false;
    const auto* src =
        static_cast<const uint8_t*>(env->GetDirectBufferAddress(rgba));
    if (!src || src == s.key) return false;
    auto* dst = static_cast<float*>(s.key);
    // Same interleaved NEON conversion and scale as frame_kernels.cpp.
    for (int p = 0; p < 256 * 256; p += 16) {
      const auto x = vld4q_u8(src + 4 * p);
      for (int half = 0; half < 2; ++half) {
        uint16x8_t wide[3];
        for (int c = 0; c < 3; ++c)
          wide[c] =
              vmovl_u8(half ? vget_high_u8(x.val[c]) : vget_low_u8(x.val[c]));
        for (int block = 0; block < 2; ++block) {
          float32x4x3_t out;
          for (int c = 0; c < 3; ++c) {
            auto v = block ? vget_high_u16(wide[c]) : vget_low_u16(wide[c]);
            out.val[c] = vmulq_n_f32(vcvtq_f32_u32(vmovl_u16(v)), 1.f / 255.f);
          }
          vst3q_f32(dst, out);
          dst += 12;
        }
      }
    }
  }
  s.state = Slot::Armed;
  return true;
}

extern "C" JNIEXPORT jlong JNICALL PIPE_JNI(finish)(JNIEnv*, jobject, jint i) {
  int64_t id, ns;
  {
    std::lock_guard<std::mutex> lock(guard);
    if (i < 0 || i >= 2 || !slots[i] || slots[i]->state != Slot::Complete)
      return -1;
    id = slots[i]->trace_id;
    ns = slots[i]->invoke_ns;
    slots[i]->state = Slot::Idle;
  }
  TraceAck(id);
  return ns;
}

#undef PIPE_JNI

static std::shared_ptr<Slot> Claim(const void* key) {
  std::lock_guard<std::mutex> lock(guard);
  auto it = live.find(key);
  if (it != live.end() && it->second->state == Slot::Armed) {
    it->second->state = Slot::Running;
    return it->second;
  }
  for (auto& s : slots) {
    if (s && s->key == key && s->state == Slot::Armed) {
      s->state = Slot::Running;
      return s;
    }
  }
  return nullptr;
}

absl::StatusOr<TfLiteStatus> Binding::Invoke(tflite::Interpreter& interpreter,
                                             TfLiteDelegate* delegate) {
  auto* tensor = interpreter.input_tensor(0);
  // A failed detach must never make a later RGBA frame read stale shared input.
  RET_CHECK(tensor->buffer_handle == kTfLiteNullBufferHandle);
  auto s = [&] {
    pose_trace::Scope claim("MP.claimSlot");
    return Claim(tensor->data.raw);
  }();
  if (!s) return interpreter.Invoke();  // Acquisition or uninstrumented input.
  int64_t ns = -1;
  int64_t id = 0;
  auto complete = absl::MakeCleanup([&] {
    std::lock_guard<std::mutex> lock(guard);
    s->invoke_ns = ns;
    s->trace_id = id;
    s->state = Slot::Complete;
  });
  Event fence = std::move(s->dependency);
  RET_CHECK(!pending);
  // Claim only updates the registration. This serialized runner still owns
  // the interpreter and checked its buffer handle before the unclaimed path.
  RET_CHECK(tensor->type == kTfLiteFloat32 && tensor->bytes == kBytes && delegate);
  if (s->direct) {
    pose_trace::Scope bind("MP.attachHandle");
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
  }
  Dependency dependency{fence.get()};
  TfLiteStatus status;
  {
    pose_trace::Scope invoke(fence       ? "MP.invoke.fenced"
                             : s->direct ? "MP.invoke.shared"
                                         : "MP.invoke.rgba");
    if (invoke.active()) {
      id = next_trace_id.fetch_add(1, std::memory_order_relaxed) + 1;
      invoke.Counter("MP.invokeId", id);
    }
    auto start = Clock::now();
    status = [&] {
      if (fence) pending = &dependency;
      auto clear = absl::MakeCleanup([] { pending = nullptr; });
      return interpreter.Invoke();
    }();
    ns = std::chrono::duration_cast<std::chrono::nanoseconds>(Clock::now() - start)
             .count();
  }
  // Detach even on error. Keep the registration and its execution-cache
  // identity alive across frames. The next invocation may be acquisition.
  if (s->direct) {
    pose_trace::Scope detach("MP.detachHandle");
    RET_CHECK_EQ(signature->SetInputBufferHandle(input, kTfLiteNullBufferHandle,
                                                 delegate, false),
                 kTfLiteOk);
  }
  RET_CHECK(!fence || dependency.consumed);
  return status;
}
}  // namespace mediapipe::pose_pipe
