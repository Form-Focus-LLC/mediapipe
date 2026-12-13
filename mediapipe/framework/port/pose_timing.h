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

#ifndef MEDIAPIPE_FRAMEWORK_PORT_POSE_TRACE_H_
#define MEDIAPIPE_FRAMEWORK_PORT_POSE_TRACE_H_

#include <cstdint>

#if defined(__ANDROID__) && defined(__aarch64__)
#include <dlfcn.h>
#endif

namespace mediapipe::pose_trace {

#if defined(__ANDROID__) && defined(__aarch64__)
// Keep the API 21 Tensor ABI. Resolve API 23 sections and API 29 counters
// once, with the library retained for the lifetime of the worker threads.
struct Api {
  bool (*enabled)() = nullptr;
  void (*begin)(const char*) = nullptr;
  void (*end)() = nullptr;
  void (*counter)(const char*, int64_t) = nullptr;

  Api() {
    void* lib = dlopen("libandroid.so", RTLD_NOW | RTLD_LOCAL);
    if (!lib) return;
    enabled = reinterpret_cast<decltype(enabled)>(dlsym(lib, "ATrace_isEnabled"));
    begin = reinterpret_cast<decltype(begin)>(dlsym(lib, "ATrace_beginSection"));
    end = reinterpret_cast<decltype(end)>(dlsym(lib, "ATrace_endSection"));
    counter = reinterpret_cast<decltype(counter)>(dlsym(lib, "ATrace_setCounter"));
  }
};

inline const Api& AndroidTrace() {
  static const Api api;
  return api;
}
#endif

// Thread-local synchronous sections only. Restore nesting on every early
// return, even if the recording stops inside a driver call.
class Scope {
 public:
  explicit Scope(const char* name, bool selected = true) {
#if defined(__ANDROID__) && defined(__aarch64__)
    if (!selected) return;
    const Api& api = AndroidTrace();
    if (!api.begin || !api.end || !api.enabled || !api.enabled()) return;
    api.begin(name);
    end_ = api.end;
#endif
  }
  ~Scope() {
    if (end_) end_();
  }
  Scope(const Scope&) = delete;
  Scope& operator=(const Scope&) = delete;

  bool active() const { return end_ != nullptr; }
  void Counter(const char* name, int64_t value) const {
#if defined(__ANDROID__) && defined(__aarch64__)
    if (end_ && AndroidTrace().counter) AndroidTrace().counter(name, value);
#endif
  }

 private:
  void (*end_)() = nullptr;
};

}  // namespace mediapipe::pose_trace

namespace {
using PoseTiming = ::mediapipe::pose_trace::Scope;
[[maybe_unused]] int64_t TensorKey(const void* storage) {
  uint64_t h = reinterpret_cast<uintptr_t>(storage);
  h ^= h >> 33; h *= 0xff51afd7ed558ccdULL;
  h ^= h >> 33; h *= 0xc4ceb9fe1a85ec53ULL;
  return (h ^ (h >> 33)) & 0x7FFFFFFF;
}
}

#endif  // MEDIAPIPE_FRAMEWORK_PORT_POSE_TRACE_H_
