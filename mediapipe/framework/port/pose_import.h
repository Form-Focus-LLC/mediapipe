// Isolated Android arm64 OpenCL pose profiling build. Not a general tensor API.
#pragma once
#include <EGL/egl.h>
#include <EGL/eglext.h>
#include <GLES3/gl31.h>
#include <GLES2/gl2ext.h>
#include <android/hardware_buffer.h>
#include <dlfcn.h>
#include <poll.h>
#include <unistd.h>
#include <cstdlib>
#include <cstring>
#include <mutex>
#include <memory>
#include <utility>

namespace pose_import {
constexpr size_t kBytes = 256 * 256 * 3 * sizeof(float);
struct Android {
  void* library = dlopen("libandroid.so", RTLD_NOW | RTLD_LOCAL);
  int (*allocate)(const AHardwareBuffer_Desc*, AHardwareBuffer**) =
      reinterpret_cast<decltype(allocate)>(dlsym(library, "AHardwareBuffer_allocate"));
  void (*acquire)(AHardwareBuffer*) =
      reinterpret_cast<decltype(acquire)>(dlsym(library, "AHardwareBuffer_acquire"));
  void (*release)(AHardwareBuffer*) =
      reinterpret_cast<decltype(release)>(dlsym(library, "AHardwareBuffer_release"));
  PFNEGLGETNATIVECLIENTBUFFERANDROIDPROC client =
      reinterpret_cast<decltype(client)>(eglGetProcAddress("eglGetNativeClientBufferANDROID"));
  PFNGLBUFFERSTORAGEEXTERNALEXTPROC storage =
      reinterpret_cast<decltype(storage)>(eglGetProcAddress("glBufferStorageExternalEXT"));
  PFNEGLCREATESYNCKHRPROC create =
      reinterpret_cast<decltype(create)>(eglGetProcAddress("eglCreateSyncKHR"));
  PFNEGLDESTROYSYNCKHRPROC destroy =
      reinterpret_cast<decltype(destroy)>(eglGetProcAddress("eglDestroySyncKHR"));
  PFNEGLDUPNATIVEFENCEFDANDROIDPROC duplicate =
      reinterpret_cast<decltype(duplicate)>(eglGetProcAddress("eglDupNativeFenceFDANDROID"));
};
inline const Android& Api() {
  static const Android api;
  return api;
}

// Only the prepared packet owns this storage. Its foreign holder prevents slot
// reuse until the runner has returned from its blocking CL output reads.
struct Slot {
  const void* key = nullptr;
  GLuint name = 0;
  AHardwareBuffer* buffer = nullptr;
  int fd = -1;
  Slot* next = nullptr;
  bool use_semaphore = false;
  Slot() = default;
  Slot(const Slot&) = delete;
  Slot& operator=(const Slot&) = delete;

  // Match the exact input Tensor, never a process-wide GL name or a shape.
  inline static std::mutex lock;
  inline static Slot* head = nullptr;

  // Set once by the isolated test harness before the first graph is built.
  // An ordinary graph keeps its original GL storage and handoff.
  bool Bind(const void* tensor, GLuint id) {
    const char* route = std::getenv("FF_POSE_OPENCL_INPUT");
    if (!route) return true;
    use_semaphore = std::strcmp(route, "semaphore") == 0;
    if (!use_semaphore && std::strcmp(route, "import") != 0) return true;
    const auto& api = Api();
    if (!api.library || !api.allocate || !api.release || !api.client ||
        !api.storage || !api.create || !api.duplicate || !api.destroy) return false;
    AHardwareBuffer_Desc desc{};
    desc.width = kBytes;
    desc.height = desc.layers = 1;
    desc.format = AHARDWAREBUFFER_FORMAT_BLOB;
    desc.usage = AHARDWAREBUFFER_USAGE_GPU_DATA_BUFFER;
    if (api.allocate(&desc, &buffer) != 0 || !buffer) return false;
    EGLClientBuffer client = api.client(buffer);
    if (!client) return false;
    GLint previous = 0;
    glGetIntegerv(GL_SHADER_STORAGE_BUFFER_BINDING, &previous);
    glBindBuffer(GL_SHADER_STORAGE_BUFFER, id);
    api.storage(GL_SHADER_STORAGE_BUFFER, 0, kBytes, client, 0);
    glBindBuffer(GL_SHADER_STORAGE_BUFFER, previous);
    if (glGetError() != GL_NO_ERROR) return false;
    name = id;
    key = tensor;
    std::lock_guard<std::mutex> guard(lock);
    next = head;
    head = this;
    return true;
  }

  bool Publish() {
    if (fd != -1) return false;
    auto display = eglGetCurrentDisplay();
    auto sync = Api().create(display, EGL_SYNC_NATIVE_FENCE_ANDROID, nullptr);
    if (sync == EGL_NO_SYNC_KHR) return false;
    glFlush();
    fd = Api().duplicate(display, sync);
    return Api().destroy(display, sync) && fd >= 0 && glGetError() == GL_NO_ERROR;
  }

  ~Slot() {
    if (key) {
      std::lock_guard<std::mutex> guard(lock);
      Slot** p = &head;
      while (*p && *p != this) p = &(*p)->next;
      if (*p) *p = next;
    }
    if (fd >= 0) close(fd);
    if (buffer) Api().release(buffer);
  }
};

inline bool Wait(int fd) {
  if (fd < 0) return false;
  pollfd p{fd, POLLIN, 0};
  const int ready = poll(&p, 1, 100);
  close(fd);
  return ready == 1 && p.revents == POLLIN;
}

// Invoke is synchronous on this runner. The nested converter must consume
// the fence exactly once before it can read the shared GL allocation.
inline thread_local Slot* current = nullptr;
struct Scope {
  Slot* previous = current;
  explicit Scope(const void* key) {
    std::lock_guard<std::mutex> guard(Slot::lock);
    current = Slot::head;
    while (current && current->key != key) current = current->next;
  }
  ~Scope() { current = previous; }
};
}  // namespace pose_import
