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
#include "mediapipe/framework/inference_diagnostics_service.h"

#include <array>
#include <cstdint>
#include <cstring>
#include <string>
#include <utility>
#include <vector>

#if defined(__ANDROID__)
#include <dlfcn.h>
#endif

#include "absl/strings/ascii.h"
#include "absl/strings/match.h"
#include "absl/strings/str_cat.h"
#include "absl/strings/str_format.h"
#include "absl/strings/string_view.h"
#include "absl/synchronization/mutex.h"

namespace mediapipe {
namespace {

void AppendJsonEscaped(absl::string_view input, std::string* out) {
  out->push_back('"');
  for (const unsigned char ch : input) {
    switch (ch) {
      case '"':
        out->append("\\\"");
        break;
      case '\\':
        out->append("\\\\");
        break;
      case '\b':
        out->append("\\b");
        break;
      case '\f':
        out->append("\\f");
        break;
      case '\n':
        out->append("\\n");
        break;
      case '\r':
        out->append("\\r");
        break;
      case '\t':
        out->append("\\t");
        break;
      default:
        if (ch < 0x20) {
          absl::StrAppendFormat(out, "\\u%04x", static_cast<unsigned int>(ch));
        } else {
          out->push_back(static_cast<char>(ch));
        }
        break;
    }
  }
  out->push_back('"');
}

std::string NnapiDeviceTypeName(int32_t type) {
  switch (type) {
    case 0:
      return "UNKNOWN";
    case 1:
      return "OTHER";
    case 2:
      return "CPU";
    case 3:
      return "GPU";
    case 4:
      return "ACCELERATOR";
    default:
      return absl::StrCat("TYPE_", type);
  }
}

#if defined(__ANDROID__)
struct ANeuralNetworksDeviceOpaque;

struct DynamicNnapiDeviceTable {
  bool loaded = false;
  std::string load_error;
  int (*get_device_count)(uint32_t* num_devices) = nullptr;
  int (*get_device)(uint32_t dev_index,
                    ANeuralNetworksDeviceOpaque** device) = nullptr;
  int (*device_get_name)(const ANeuralNetworksDeviceOpaque* device,
                         const char** name) = nullptr;
  int (*device_get_type)(const ANeuralNetworksDeviceOpaque* device,
                         int32_t* type) = nullptr;
  int (*device_get_version)(const ANeuralNetworksDeviceOpaque* device,
                            const char** version) = nullptr;
  int (*device_get_feature_level)(const ANeuralNetworksDeviceOpaque* device,
                                  int64_t* feature_level) = nullptr;
};

const DynamicNnapiDeviceTable& GetDynamicNnapiDeviceTable() {
  static const DynamicNnapiDeviceTable table = [] {
    DynamicNnapiDeviceTable result;
    void* handle = dlopen("libneuralnetworks.so", RTLD_NOW | RTLD_LOCAL);
    if (handle == nullptr) {
      const char* err = dlerror();
      result.load_error = err != nullptr ? err : "dlopen(libneuralnetworks.so) failed";
      return result;
    }
    result.get_device_count = reinterpret_cast<decltype(result.get_device_count)>(
        dlsym(handle, "ANeuralNetworks_getDeviceCount"));
    result.get_device = reinterpret_cast<decltype(result.get_device)>(
        dlsym(handle, "ANeuralNetworks_getDevice"));
    result.device_get_name = reinterpret_cast<decltype(result.device_get_name)>(
        dlsym(handle, "ANeuralNetworksDevice_getName"));
    result.device_get_type = reinterpret_cast<decltype(result.device_get_type)>(
        dlsym(handle, "ANeuralNetworksDevice_getType"));
    result.device_get_version =
        reinterpret_cast<decltype(result.device_get_version)>(
            dlsym(handle, "ANeuralNetworksDevice_getVersion"));
    result.device_get_feature_level =
        reinterpret_cast<decltype(result.device_get_feature_level)>(
            dlsym(handle, "ANeuralNetworksDevice_getFeatureLevel"));
    if (result.get_device_count == nullptr || result.get_device == nullptr ||
        result.device_get_name == nullptr || result.device_get_type == nullptr ||
        result.device_get_version == nullptr ||
        result.device_get_feature_level == nullptr) {
      result.load_error =
          "libneuralnetworks.so is missing one or more ANeuralNetworksDevice symbols";
      return result;
    }
    result.loaded = true;
    return result;
  }();
  return table;
}
#endif  // defined(__ANDROID__)

constexpr std::array<uint32_t, 64> kSha256K = {
    0x428a2f98u, 0x71374491u, 0xb5c0fbcfu, 0xe9b5dba5u, 0x3956c25bu,
    0x59f111f1u, 0x923f82a4u, 0xab1c5ed5u, 0xd807aa98u, 0x12835b01u,
    0x243185beu, 0x550c7dc3u, 0x72be5d74u, 0x80deb1feu, 0x9bdc06a7u,
    0xc19bf174u, 0xe49b69c1u, 0xefbe4786u, 0x0fc19dc6u, 0x240ca1ccu,
    0x2de92c6fu, 0x4a7484aau, 0x5cb0a9dcu, 0x76f988dau, 0x983e5152u,
    0xa831c66du, 0xb00327c8u, 0xbf597fc7u, 0xc6e00bf3u, 0xd5a79147u,
    0x06ca6351u, 0x14292967u, 0x27b70a85u, 0x2e1b2138u, 0x4d2c6dfcu,
    0x53380d13u, 0x650a7354u, 0x766a0abbu, 0x81c2c92eu, 0x92722c85u,
    0xa2bfe8a1u, 0xa81a664bu, 0xc24b8b70u, 0xc76c51a3u, 0xd192e819u,
    0xd6990624u, 0xf40e3585u, 0x106aa070u, 0x19a4c116u, 0x1e376c08u,
    0x2748774cu, 0x34b0bcb5u, 0x391c0cb3u, 0x4ed8aa4au, 0x5b9cca4fu,
    0x682e6ff3u, 0x748f82eeu, 0x78a5636fu, 0x84c87814u, 0x8cc70208u,
    0x90befffau, 0xa4506cebu, 0xbef9a3f7u, 0xc67178f2u};

inline uint32_t RotateRight32(uint32_t value, uint32_t bits) {
  return (value >> bits) | (value << (32u - bits));
}

void Sha256TransformBlock(const uint8_t block[64], uint32_t state[8]) {
  uint32_t w[64];
  for (int i = 0; i < 16; ++i) {
    w[i] = (static_cast<uint32_t>(block[i * 4]) << 24) |
           (static_cast<uint32_t>(block[i * 4 + 1]) << 16) |
           (static_cast<uint32_t>(block[i * 4 + 2]) << 8) |
           static_cast<uint32_t>(block[i * 4 + 3]);
  }
  for (int i = 16; i < 64; ++i) {
    const uint32_t s0 = RotateRight32(w[i - 15], 7) ^
                        RotateRight32(w[i - 15], 18) ^ (w[i - 15] >> 3);
    const uint32_t s1 = RotateRight32(w[i - 2], 17) ^
                        RotateRight32(w[i - 2], 19) ^ (w[i - 2] >> 10);
    w[i] = w[i - 16] + s0 + w[i - 7] + s1;
  }
  uint32_t a = state[0];
  uint32_t b = state[1];
  uint32_t c = state[2];
  uint32_t d = state[3];
  uint32_t e = state[4];
  uint32_t f = state[5];
  uint32_t g = state[6];
  uint32_t h = state[7];
  for (int i = 0; i < 64; ++i) {
    const uint32_t s1 =
        RotateRight32(e, 6) ^ RotateRight32(e, 11) ^ RotateRight32(e, 25);
    const uint32_t ch = (e & f) ^ ((~e) & g);
    const uint32_t temp1 = h + s1 + ch + kSha256K[i] + w[i];
    const uint32_t s0 =
        RotateRight32(a, 2) ^ RotateRight32(a, 13) ^ RotateRight32(a, 22);
    const uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
    const uint32_t temp2 = s0 + maj;
    h = g;
    g = f;
    f = e;
    e = d + temp1;
    d = c;
    c = b;
    b = a;
    a = temp1 + temp2;
  }
  state[0] += a;
  state[1] += b;
  state[2] += c;
  state[3] += d;
  state[4] += e;
  state[5] += f;
  state[6] += g;
  state[7] += h;
}

}  // namespace

NnapiEnumerationSnapshot EnumerateNnapiDevices() {
  NnapiEnumerationSnapshot snapshot;
#if defined(__ANDROID__)
  const auto& api = GetDynamicNnapiDeviceTable();
  if (!api.loaded) {
    snapshot.nnapi_available = false;
    snapshot.error = api.load_error;
    return snapshot;
  }
  uint32_t device_count = 0;
  const int count_status = api.get_device_count(&device_count);
  snapshot.status_code = count_status;
  if (count_status != 0) {
    snapshot.nnapi_available = false;
    snapshot.error = absl::StrCat(
        "ANeuralNetworks_getDeviceCount failed with status=", count_status);
    return snapshot;
  }
  snapshot.nnapi_available = true;
  snapshot.devices.reserve(device_count);
  for (uint32_t idx = 0; idx < device_count; ++idx) {
    ANeuralNetworksDeviceOpaque* device = nullptr;
    const int dev_status = api.get_device(idx, &device);
    if (dev_status != 0 || device == nullptr) {
      snapshot.error = absl::StrCat("ANeuralNetworks_getDevice(", idx,
                                    ") failed with status=", dev_status);
      continue;
    }
    const char* raw_name = nullptr;
    const char* raw_version = nullptr;
    int32_t raw_type = 0;
    int64_t raw_feature_level = 0;
    api.device_get_name(device, &raw_name);
    api.device_get_type(device, &raw_type);
    api.device_get_version(device, &raw_version);
    api.device_get_feature_level(device, &raw_feature_level);
    NnapiDeviceDescriptor desc;
    desc.name = raw_name != nullptr ? raw_name : "";
    desc.type = raw_type;
    desc.type_name = NnapiDeviceTypeName(raw_type);
    desc.version = raw_version != nullptr ? raw_version : "";
    desc.feature_level = raw_feature_level;
    snapshot.devices.push_back(std::move(desc));
  }
#else
  snapshot.nnapi_available = false;
  snapshot.error = "NNAPI is available only on Android.";
#endif
  return snapshot;
}

std::optional<NnapiDeviceDescriptor> FindNnapiDeviceByName(
    const NnapiEnumerationSnapshot& snapshot, absl::string_view driver_name) {
  for (const auto& device : snapshot.devices) {
    if (device.name == driver_name) {
      return device;
    }
  }
  return std::nullopt;
}

std::string SerializeNnapiDevicesJson() {
  const NnapiEnumerationSnapshot snapshot = EnumerateNnapiDevices();
  std::string json = "{";
  absl::StrAppend(&json, "\"nnapi_available\":",
                  snapshot.nnapi_available ? "true" : "false", ",");
  absl::StrAppend(&json, "\"status_code\":", snapshot.status_code, ",");
  json.append("\"error\":");
  AppendJsonEscaped(snapshot.error, &json);
  json.append(",\"devices\":[");
  for (size_t i = 0; i < snapshot.devices.size(); ++i) {
    if (i > 0) json.push_back(',');
    const auto& dev = snapshot.devices[i];
    json.append("{\"name\":");
    AppendJsonEscaped(dev.name, &json);
    absl::StrAppend(&json, ",\"type\":", dev.type, ",\"type_name\":");
    AppendJsonEscaped(dev.type_name, &json);
    json.append(",\"version\":");
    AppendJsonEscaped(dev.version, &json);
    absl::StrAppend(&json, ",\"feature_level\":", dev.feature_level, "}");
  }
  json.append("]}");
  return json;
}

std::string ComputeSha256Hex(const void* data, size_t size) {
  uint32_t state[8] = {0x6a09e667u, 0xbb67ae85u, 0x3c6ef372u, 0xa54ff53au,
                       0x510e527fu, 0x9b05688cu, 0x1f83d9abu, 0x5be0cd19u};
  const auto* bytes = static_cast<const uint8_t*>(data);
  size_t offset = 0;
  if (bytes != nullptr) {
    while (offset + 64 <= size) {
      Sha256TransformBlock(bytes + offset, state);
      offset += 64;
    }
  } else {
    size = 0;
  }
  uint8_t tail[128] = {0};
  const size_t rem = size - offset;
  if (rem > 0 && bytes != nullptr) {
    std::memcpy(tail, bytes + offset, rem);
  }
  tail[rem] = 0x80u;
  const size_t pad_blocks = (rem < 56) ? 1 : 2;
  const uint64_t bit_len = static_cast<uint64_t>(size) * 8u;
  const size_t len_offset = pad_blocks * 64 - 8;
  for (int i = 0; i < 8; ++i) {
    tail[len_offset + i] =
        static_cast<uint8_t>((bit_len >> ((7 - i) * 8)) & 0xffu);
  }
  for (size_t b = 0; b < pad_blocks; ++b) {
    Sha256TransformBlock(tail + b * 64, state);
  }
  return absl::StrFormat("%08x%08x%08x%08x%08x%08x%08x%08x", state[0], state[1],
                         state[2], state[3], state[4], state[5], state[6],
                         state[7]);
}

std::string InferModelRoleFromNodeName(absl::string_view node_name) {
  const std::string lower = absl::AsciiStrToLower(node_name);
  if (absl::StrContains(lower, "poselandmarksdetector") ||
      absl::StrContains(lower, "landmarks")) {
    return "landmarks";
  }
  if (absl::StrContains(lower, "posedetector") ||
      absl::StrContains(lower, "detector")) {
    return "detector";
  }
  return "model";
}

void InferenceDiagnosticsCollector::RegisterInstance(
    std::shared_ptr<InferenceInstanceDiagnosticRecord> record) {
  if (!record) return;
  absl::MutexLock lock(&mutex_);
  records_.push_back(std::move(record));
}

std::string InferenceDiagnosticsCollector::SerializeToJson() const {
  std::vector<std::shared_ptr<InferenceInstanceDiagnosticRecord>> snapshot;
  {
    absl::MutexLock lock(&mutex_);
    snapshot = records_;
  }
  std::string json = "{\"instances\":[";
  for (size_t i = 0; i < snapshot.size(); ++i) {
    if (i > 0) json.push_back(',');
    const auto& r = *snapshot[i];
    json.append("{\"node_name\":");
    AppendJsonEscaped(r.node_name, &json);
    json.append(",\"model_role\":");
    AppendJsonEscaped(r.model_role, &json);
    json.append(",\"model_sha256\":");
    AppendJsonEscaped(r.model_sha256, &json);
    absl::StrAppend(&json, ",\"model_bytes\":", r.model_bytes);
    json.append(",\"requested_backend\":");
    AppendJsonEscaped(r.requested_backend, &json);
    json.append(",\"selected_driver_name\":");
    AppendJsonEscaped(r.selected_driver_name, &json);
    absl::StrAppend(&json, ",\"selected_driver_type\":", r.selected_driver_type);
    json.append(",\"selected_driver_type_name\":");
    AppendJsonEscaped(r.selected_driver_type_name, &json);
    json.append(",\"selected_driver_version\":");
    AppendJsonEscaped(r.selected_driver_version, &json);
    absl::StrAppend(&json, ",\"selected_driver_feature_level\":",
                    r.selected_driver_feature_level);
    json.append(",\"precision\":");
    AppendJsonEscaped(r.precision, &json);
    absl::StrAppend(
        &json, ",\"disallow_nnapi_cpu\":", r.disallow_nnapi_cpu ? "true" : "false",
        ",\"require_full_delegation\":",
        r.require_full_delegation ? "true" : "false",
        ",\"original_node_count\":", r.original_node_count,
        ",\"original_compute_node_count\":", r.original_compute_node_count,
        ",\"original_conv2d_count\":", r.original_conv2d_count,
        ",\"original_depthwise_conv2d_count\":", r.original_depthwise_conv2d_count,
        ",\"delegate_partition_count\":", r.delegate_partition_count,
        ",\"other_delegate_partition_count\":", r.other_delegate_partition_count,
        ",\"delegated_node_count\":", r.delegated_node_count,
        ",\"delegated_compute_node_count\":", r.delegated_compute_node_count,
        ",\"delegated_conv2d_count\":", r.delegated_conv2d_count,
        ",\"delegated_depthwise_conv2d_count\":",
        r.delegated_depthwise_conv2d_count,
        ",\"residual_cpu_node_count\":", r.residual_cpu_node_count,
        ",\"residual_cpu_compute_node_count\":", r.residual_cpu_compute_node_count,
        ",\"nnapi_errno\":", r.nnapi_errno,
        ",\"setup_succeeded\":", r.setup_succeeded ? "true" : "false",
        ",\"full_delegation_satisfied\":",
        r.full_delegation_satisfied ? "true" : "false",
        ",\"successful_invocations\":",
        r.successful_invocations.load(std::memory_order_relaxed),
        ",\"failed_invocations\":",
        r.failed_invocations.load(std::memory_order_relaxed),
        ",\"last_invocation_succeeded\":",
        r.last_invocation_succeeded.load(std::memory_order_acquire) ? "true"
                                                                    : "false");
    json.append(",\"last_error\":");
    AppendJsonEscaped(r.GetLastError(), &json);
    json.push_back('}');
  }
  json.append("]}");
  return json;
}

}  // namespace mediapipe
