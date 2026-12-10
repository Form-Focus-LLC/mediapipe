// Copyright 2022 The MediaPipe Authors.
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

#ifndef MEDIAPIPE_CALCULATORS_TENSOR_INFERENCE_INTERPRETER_DELEGATE_RUNNER_H_
#define MEDIAPIPE_CALCULATORS_TENSOR_INFERENCE_INTERPRETER_DELEGATE_RUNNER_H_

#include <cstdint>
#include <functional>
#include <memory>
#include <string>
#include <vector>

#include "absl/status/statusor.h"
#include "mediapipe/calculators/tensor/inference_runner.h"
#include "mediapipe/calculators/tensor/tflite_delegate_ptr.h"
#include "mediapipe/framework/api2/packet.h"
#include "mediapipe/framework/inference_diagnostics_service.h"
#include "mediapipe/framework/memory_manager.h"
#include "mediapipe/util/tflite/tflite_model_loader.h"
#include "tflite/c/c_api_types.h"
#include "tflite/core/api/op_resolver.h"

namespace mediapipe {

// Optional per-instance metadata and strict coverage policy captured during
// interpreter/delegate setup and runtime invocations.
struct InferenceRunnerDiagnosticsConfig {
  std::string node_name;
  std::string requested_backend = "TFLITE";
  std::string selected_driver_name;
  int selected_driver_type = -1;
  std::string selected_driver_type_name = "HOST_CPU";
  std::string selected_driver_version;
  int64_t selected_driver_feature_level = 0;
  std::string precision = "fp32";
  bool disallow_nnapi_cpu = false;
  bool require_full_delegation = false;
  std::function<int()> get_delegate_errno;
  InferenceDiagnosticsCollector* collector = nullptr;
};

// Creates inference runner which run inference using newly initialized
// interpreter and provided `delegate`.
//
// `delegate` can be nullptr, in that case newly initialized interpreter will
// use what is available by default.
// `input_output_config` optional config to enable feedback tensors.
//
// `enable_zero_copy_tensor_input` and `enable_zero_copy_tensor_output` enable
// zero copy tensor I/O using TfLite's custom allocator API.
// Note that `enable_zero_copy_tensor_input` requires *all* input tensors to be
// aligned to tflite::kDefaultTensorAlignment bytes.
// `enable_zero_copy_tensor_output` requires that the model has no duplicate
// output tensors (tensors with identical TfLite tensor indices) and no
// passthrough input->output tensors (input and output tensors with identical
// TfLite tensor indices).
absl::StatusOr<std::unique_ptr<InferenceRunner>>
CreateInferenceInterpreterDelegateRunner(
    api2::Packet<TfLiteModelPtr> model,
    api2::Packet<tflite::OpResolver> op_resolver, TfLiteDelegatePtr delegate,
    int interpreter_num_threads,
    const mediapipe::InferenceCalculatorOptions::InputOutputConfig*
        input_output_config = nullptr,
    bool enable_zero_copy_tensor_io = false,
    const InferenceRunnerDiagnosticsConfig* diagnostics_config = nullptr,
    MemoryManager* memory_manager = nullptr);

}  // namespace mediapipe

#endif  // MEDIAPIPE_CALCULATORS_TENSOR_INFERENCE_INTERPRETER_DELEGATE_RUNNER_H_
