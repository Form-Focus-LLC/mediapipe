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

#include <chrono>
#include <cstdint>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <utility>

#include "absl/cleanup/cleanup.h"
#include "mediapipe/framework/port/ret_check.h"
#include "tflite/delegates/nnapi/nnapi_delegate.h"
#include "tflite/interpreter.h"

namespace mediapipe::pose_pipe {
constexpr int kBytes = 256 * 256 * 3 * sizeof(float);
using Clock = std::chrono::steady_clock;
using NnDelegate = tflite::StatefulNnApiDelegate;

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
  bool direct = false;
  enum { Idle, Armed, Running, Complete } state = Idle;
  int64_t invoke_ns = 0;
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

extern "C" JNIEXPORT jlong JNICALL PIPE_JNI(end)(JNIEnv* env, jobject,
                                                 jobject cpu, jlong token) {
  const void* key = cpu ? env->GetDirectBufferAddress(cpu) : nullptr;
  std::lock_guard<std::mutex> lock(guard);
  auto it = live.find(key);
  if (it == live.end() || it->second->token != token ||
      it->second->state != Slot::Complete)
    return -1;
  it->second->state = Slot::Idle;
  return it->second->invoke_ns;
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
  std::lock_guard<std::mutex> lock(guard);
  if (i < 0 || i >= 2 || !slots[i] || slots[i]->state != Slot::Complete)
    return -1;
  slots[i]->state = Slot::Idle;
  return slots[i]->invoke_ns;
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
  auto s = Claim(tensor->data.raw);
  if (!s) return interpreter.Invoke();  // Acquisition or uninstrumented input.
  int64_t ns = -1;
  auto complete = absl::MakeCleanup([&] {
    std::lock_guard<std::mutex> lock(guard);
    s->invoke_ns = ns;
    s->state = Slot::Complete;
  });
  RET_CHECK(tensor->type == kTfLiteFloat32 && tensor->bytes == kBytes &&
            tensor->buffer_handle == kTfLiteNullBufferHandle && delegate);
  if (s->direct) {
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
  auto start = Clock::now();
  auto status = interpreter.Invoke();
  ns =
      std::chrono::duration_cast<std::chrono::nanoseconds>(Clock::now() - start)
          .count();
  // Detach even on error. Keep the registration and its execution-cache
  // identity alive across frames. The next invocation may be acquisition.
  if (s->direct) {
    RET_CHECK_EQ(signature->SetInputBufferHandle(input, kTfLiteNullBufferHandle,
                                                 delegate, false),
                 kTfLiteOk);
  }
  return status;
}
}  // namespace mediapipe::pose_pipe
