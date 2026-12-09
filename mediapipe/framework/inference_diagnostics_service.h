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
#ifndef MEDIAPIPE_FRAMEWORK_INFERENCE_DIAGNOSTICS_SERVICE_H_
#define MEDIAPIPE_FRAMEWORK_INFERENCE_DIAGNOSTICS_SERVICE_H_

#include <atomic>
#include <cstddef>
#include <cstdint>
#include <memory>
#include <optional>
#include <string>
#include <vector>

#include "absl/base/thread_annotations.h"
#include "absl/strings/string_view.h"
#include "absl/synchronization/mutex.h"
#include "mediapipe/framework/graph_service.h"

namespace mediapipe {

// Enumerated Android NNAPI driver metadata without linking @litert into
// framework JNI targets.
struct NnapiDeviceDescriptor {
  std::string name;
  int type = 0;
  std::string type_name;
  std::string version;
  int64_t feature_level = 0;
};

struct NnapiEnumerationSnapshot {
  bool nnapi_available = false;
  int32_t status_code = 0;
  std::string error;
  std::vector<NnapiDeviceDescriptor> devices;
};

// Enumerates NNAPI devices via libneuralnetworks.so on Android; returns an
// unavailable snapshot on non-Android hosts.
NnapiEnumerationSnapshot EnumerateNnapiDevices();

// Looks up an enumerated NNAPI device by exact driver name.
std::optional<NnapiDeviceDescriptor> FindNnapiDeviceByName(
    const NnapiEnumerationSnapshot& snapshot, absl::string_view driver_name);

// Serializes EnumerateNnapiDevices() as a compact JSON document for JNI callers.
std::string SerializeNnapiDevicesJson();

// Computes lowercase 64-character hex SHA-256 over a raw model buffer.
std::string ComputeSha256Hex(const void* data, size_t size);

// Maps an expanded MediaPipe calculator node name to its pose subtask role.
std::string InferModelRoleFromNodeName(absl::string_view node_name);

// Per-model-instance inference setup and invocation diagnostics owned by one
// graph's InferenceDiagnosticsCollector. Setup fields are immutable once
// registered; invocation counters and error text are thread-safe.
struct InferenceInstanceDiagnosticRecord {
  std::string node_name;
  std::string model_role;
  std::string model_sha256;
  size_t model_bytes = 0;

  std::string requested_backend;
  std::string selected_driver_name;
  int selected_driver_type = -1;
  std::string selected_driver_type_name;
  std::string selected_driver_version;
  int64_t selected_driver_feature_level = 0;
  std::string precision;
  bool disallow_nnapi_cpu = false;
  bool require_full_delegation = false;

  int original_node_count = 0;
  int original_compute_node_count = 0;
  int original_conv2d_count = 0;
  int original_depthwise_conv2d_count = 0;

  int delegate_partition_count = 0;
  int other_delegate_partition_count = 0;
  int delegated_node_count = 0;
  int delegated_compute_node_count = 0;
  int delegated_conv2d_count = 0;
  int delegated_depthwise_conv2d_count = 0;
  int residual_cpu_node_count = 0;
  int residual_cpu_compute_node_count = 0;
  int nnapi_errno = 0;

  bool setup_succeeded = false;
  bool full_delegation_satisfied = false;

  std::atomic<uint64_t> successful_invocations{0};
  std::atomic<uint64_t> failed_invocations{0};
  std::atomic<bool> last_invocation_succeeded{false};

  void RecordInvocationSuccess() {
    successful_invocations.fetch_add(1, std::memory_order_relaxed);
    last_invocation_succeeded.store(true, std::memory_order_release);
  }

  void RecordInvocationFailure(absl::string_view error_message) {
    failed_invocations.fetch_add(1, std::memory_order_relaxed);
    last_invocation_succeeded.store(false, std::memory_order_release);
    SetLastError(error_message);
  }

  void SetLastError(absl::string_view error_message) {
    absl::MutexLock lock(&error_mutex_);
    last_error_.assign(error_message.data(), error_message.size());
  }

  std::string GetLastError() const {
    absl::MutexLock lock(&error_mutex_);
    return last_error_;
  }

 private:
  mutable absl::Mutex error_mutex_;
  std::string last_error_ ABSL_GUARDED_BY(error_mutex_);
};

// Graph-scoped collector so detector and landmark runners inside one task
// instance record independent diagnostics without any process-global state.
class InferenceDiagnosticsCollector {
 public:
  InferenceDiagnosticsCollector() = default;
  InferenceDiagnosticsCollector(const InferenceDiagnosticsCollector&) = delete;
  InferenceDiagnosticsCollector& operator=(
      const InferenceDiagnosticsCollector&) = delete;

  void RegisterInstance(
      std::shared_ptr<InferenceInstanceDiagnosticRecord> record);

  std::string SerializeToJson() const;

 private:
  mutable absl::Mutex mutex_;
  std::vector<std::shared_ptr<InferenceInstanceDiagnosticRecord>> records_
      ABSL_GUARDED_BY(mutex_);
};

inline constexpr GraphService<InferenceDiagnosticsCollector>
    kInferenceDiagnosticsService(
        "InferenceDiagnosticsService",
        GraphServiceBase::kDisallowDefaultInitialization);

}  // namespace mediapipe

#endif  // MEDIAPIPE_FRAMEWORK_INFERENCE_DIAGNOSTICS_SERVICE_H_
