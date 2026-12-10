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

#include "mediapipe/calculators/tensor/inference_interpreter_delegate_runner.h"

#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <memory>
#include <string>
#include <utility>
#include <vector>

#include "absl/cleanup/cleanup.h"
#include "absl/container/flat_hash_map.h"
#include "absl/container/flat_hash_set.h"
#include "absl/log/absl_log.h"
#include "absl/status/status.h"
#include "absl/status/statusor.h"
#include "absl/strings/str_cat.h"
#include "mediapipe/calculators/tensor/inference_calculator_utils.h"
#include "mediapipe/calculators/tensor/inference_feedback_manager.h"
#include "mediapipe/calculators/tensor/inference_io_mapper.h"
#include "mediapipe/calculators/tensor/tensor_span.h"
#include "mediapipe/calculators/tensor/tflite_delegate_ptr.h"
#include "mediapipe/framework/api2/packet.h"
#include "mediapipe/framework/calculator_framework.h"
#include "mediapipe/framework/formats/tensor.h"
#include "mediapipe/framework/inference_diagnostics_service.h"
#include "mediapipe/framework/memory_manager.h"
#include "mediapipe/framework/mediapipe_profiling.h"
#include "mediapipe/framework/port/ret_check.h"
#include "mediapipe/framework/port/status_macros.h"
#include "tflite/builtin_ops.h"
#include "tflite/c/c_api_types.h"
#include "tflite/c/common.h"
#include "tflite/interpreter_builder.h"
#include "tflite/util.h"

namespace mediapipe {

namespace {

using Interpreter = ::tflite::Interpreter;
using InterpreterBuilder = ::tflite::InterpreterBuilder;

absl::Status VerifyModelTensorsForCustomAllocation(
    const Interpreter& interpreter,
    const absl::flat_hash_set<int>& ignored_output_tensor_indices) {
  absl::flat_hash_set<int> input_tensor_indices_set(
      interpreter.inputs().begin(), interpreter.inputs().end());
  RET_CHECK(input_tensor_indices_set.size() == interpreter.inputs().size())
      << "Custom allocation is not supported for models with duplicate input "
         "tensor indices.";
  absl::flat_hash_set<int> output_tensor_indices_set;
  for (int output_index = 0; output_index < interpreter.outputs().size();
       ++output_index) {
    if (ignored_output_tensor_indices.contains(output_index)) continue;
    const int output_tensor_index = interpreter.outputs()[output_index];
    const auto [_, inserted] =
        output_tensor_indices_set.insert(output_tensor_index);
    RET_CHECK(inserted) << "Custom allocation is not supported for models with "
                           "duplicate output tensor indices: "
                        << output_tensor_index;
    RET_CHECK(!input_tensor_indices_set.contains(output_tensor_index))
        << "Custom allocation is not supported for models with input->output "
           "passthrough tensors, i.e. the same tensor index appears in the "
           "model input and output tensors: "
        << output_tensor_index;
  }
  return absl::OkStatus();
}

absl::StatusOr<std::vector<Tensor>> AllocateOutputTensors(
    const std::vector<int>& model_output_indexes,
    const Interpreter& interpreter, MemoryManager* memory_manager) {
  std::vector<Tensor> output_tensors;
  output_tensors.reserve(model_output_indexes.size());
  for (int i = 0; i < model_output_indexes.size(); ++i) {
    const TfLiteTensor* reference_tensor =
        interpreter.tensor(interpreter.outputs()[model_output_indexes[i]]);
    ABSL_ASSIGN_OR_RETURN(Tensor output_tensor,
                          CreateTensorWithTfLiteTensorSpecs(
                              *reference_tensor, memory_manager,
                              tflite::kDefaultTensorAlignment));
    output_tensors.push_back(std::move(output_tensor));
  }
  return output_tensors;
}

absl::Status CopyCpuInputIntoInterpreterTensor(const Tensor& input_tensor,
                                               tflite::Interpreter& interpreter,
                                               int input_tensor_index) {
  TfLiteTensor* tflite_tensor = interpreter.input_tensor(input_tensor_index);
  RET_CHECK(tflite_tensor);
  ABSL_RETURN_IF_ERROR(
      CopyCpuInputIntoTfLiteTensor(input_tensor, *tflite_tensor))
      << " at index " << input_tensor_index;
  return absl::OkStatus();
}

absl::Status CopyInterpreterTensorIntoCpuOutput(
    const tflite::Interpreter& interpreter, int output_tensor_index,
    Tensor& output_tensor) {
  const TfLiteTensor* tflite_tensor = interpreter.tensor(output_tensor_index);
  RET_CHECK(tflite_tensor);
  ABSL_RETURN_IF_ERROR(
      CopyTfLiteTensorIntoCpuOutput(*tflite_tensor, output_tensor))
      << " at index " << output_tensor_index;
  return absl::OkStatus();
}

// Constant-only DEQUANTIZE and DENSIFY nodes unpack FP16 or sparse weights and
// may be folded away during delegate partitioning. They are not treated as
// runtime activation compute unless one of their inputs is non-constant.
bool IsConstantWeightUnpackNode(const Interpreter& interpreter,
                                const TfLiteNode& node,
                                const TfLiteRegistration& registration) {
  if (registration.builtin_code != kTfLiteBuiltinDequantize &&
      registration.builtin_code != kTfLiteBuiltinDensify) {
    return false;
  }
  if (node.inputs == nullptr || node.inputs->size <= 0) {
    return false;
  }
  bool has_real_input = false;
  for (int i = 0; i < node.inputs->size; ++i) {
    const int tensor_index = node.inputs->data[i];
    if (tensor_index == kTfLiteOptionalTensor) continue;
    const TfLiteTensor* tensor = interpreter.tensor(tensor_index);
    if (tensor == nullptr) return false;
    if (tensor->allocation_type != kTfLiteMmapRo &&
        tensor->allocation_type != kTfLitePersistentRo) {
      return false;
    }
    has_real_input = true;
  }
  return has_real_input;
}

struct OriginalNodeClassification {
  int builtin_code = 0;
  bool executable_compute = true;
};

}  // namespace

class InferenceInterpreterDelegateRunner : public InferenceRunner {
 public:
  InferenceInterpreterDelegateRunner(
      api2::Packet<TfLiteModelPtr> model,
      std::unique_ptr<Interpreter> interpreter, TfLiteDelegatePtr delegate,
      InputOutputTensorNames&& input_output_tensor_names,
      std::unique_ptr<InferenceFeedbackManager> feedback_manager,
      bool enable_zero_copy_tensor_io,
      absl::flat_hash_set<int> ignored_output_tensor_indices,
      MemoryManager* memory_manager,
      std::shared_ptr<InferenceInstanceDiagnosticRecord> diagnostic_record,
      std::function<int()> get_delegate_errno)
      : model_(std::move(model)),
        delegate_(std::move(delegate)),
        interpreter_(std::move(interpreter)),
        input_output_tensor_names_(std::move(input_output_tensor_names)),
        feedback_manager_(std::move(feedback_manager)),
        enable_zero_copy_tensor_io_(enable_zero_copy_tensor_io),
        ignored_output_tensor_indices_(
            std::move(ignored_output_tensor_indices)),
        memory_manager_(memory_manager),
        diagnostic_record_(std::move(diagnostic_record)),
        get_delegate_errno_(std::move(get_delegate_errno)) {}

  absl::StatusOr<std::vector<Tensor>> Run(
      CalculatorContext* cc, const TensorSpan& tensor_span) override;

  const InputOutputTensorNames& GetInputOutputTensorNames() const override {
    return input_output_tensor_names_;
  }

  absl::Status InitializeZeroCopyStorage() {
    if (!enable_zero_copy_tensor_io_) return absl::OkStatus();
    RET_CHECK(!feedback_manager_ || feedback_manager_->GetNumberOfFeedbackTensors() == 0)
        << "Zero-copy tensor I/O does not support feedback bindings.";
    io_indices_ = interpreter_->inputs();
    for (int i = 0; i < interpreter_->outputs().size(); ++i) {
      if (!ignored_output_tensor_indices_.contains(i)) {
        io_indices_.push_back(interpreter_->outputs()[i]);
      }
    }
    for (int index : io_indices_) {
      const TfLiteTensor* tensor = interpreter_->tensor(index);
      RET_CHECK(tensor && tensor->allocation_type != kTfLiteDynamic && tensor->bytes > 0)
          << "Zero-copy tensor I/O requires nonempty static tensors.";
      if (tensor->dims_signature) {
        for (int i = 0; i < tensor->dims_signature->size; ++i) {
          RET_CHECK(tensor->dims_signature->data[i] >= 0)
              << "Zero-copy tensor I/O does not support dynamic dimension signatures.";
        }
      }
      idle_bytes_ = std::max(idle_bytes_, tensor->bytes);
    }
    void* storage = nullptr;
    RET_CHECK_EQ(posix_memalign(&storage, tflite::kDefaultTensorAlignment, idle_bytes_), 0)
        << "Could not allocate owned idle tensor storage.";
    idle_storage_.reset(storage);
    return RestoreIdleBindings();
  }

 private:
  absl::Status RestoreIdleBindings() {
    // Shared idle storage is never invoked. Each Run binds all I/O to distinct live views
    // before AllocateTensors/Invoke; between calls no borrowed tensor address is retained.
    for (int index : io_indices_) {
      ABSL_RETURN_IF_ERROR(SetTfLiteCustomAllocation(
          *interpreter_, idle_storage_.get(), idle_bytes_, index));
    }
    return absl::OkStatus();
  }

  api2::Packet<TfLiteModelPtr> model_;
  // Member declaration order enforces teardown: interpreter_ is declared after
  // delegate_ and idle_storage_, so C++ destroys interpreter_ before freeing
  // custom allocations or deleting the StatefulNnApiDelegate/XNNPACK delegate.
  TfLiteDelegatePtr delegate_;
  std::unique_ptr<void, decltype(&std::free)> idle_storage_{nullptr, &std::free};
  size_t idle_bytes_ = 0;
  std::vector<int> io_indices_;
  std::unique_ptr<Interpreter> interpreter_;
  InputOutputTensorNames input_output_tensor_names_;
  std::unique_ptr<InferenceFeedbackManager> feedback_manager_;
  bool enable_zero_copy_tensor_io_ = false;
  absl::flat_hash_set<int> ignored_output_tensor_indices_;
  MemoryManager* memory_manager_ = nullptr;
  std::shared_ptr<InferenceInstanceDiagnosticRecord> diagnostic_record_;
  std::function<int()> get_delegate_errno_;
};

absl::StatusOr<std::vector<Tensor>> InferenceInterpreterDelegateRunner::Run(
    CalculatorContext* cc, const TensorSpan& tensor_span) {
  RET_CHECK(interpreter_) << "Runner was closed after custom allocation cleanup failed.";
  const int num_feedback_tensors =
      feedback_manager_ ? feedback_manager_->GetNumberOfFeedbackTensors() : 0;

  RET_CHECK_EQ(tensor_span.size() + num_feedback_tensors,
               interpreter_->inputs().size());

  std::vector<int> input_indices_excluding_feedback_tensors;
  std::vector<int> output_indices_excluding_feedback_tensors;
  {
    input_indices_excluding_feedback_tensors.reserve(tensor_span.size());
    for (int i = 0; i < interpreter_->inputs().size(); ++i) {
      if (feedback_manager_ &&
          feedback_manager_->IsFeedbackInputTensorAtIndex(i)) {
        // Feedback tensors are stripped from the InferenceRunner input.
        continue;
      }
      input_indices_excluding_feedback_tensors.push_back(i);
    }
    output_indices_excluding_feedback_tensors.reserve(
        interpreter_->outputs().size() - num_feedback_tensors);
    for (int i = 0; i < interpreter_->outputs().size(); ++i) {
      if (ignored_output_tensor_indices_.contains(i)) {
        continue;
      }
      if (feedback_manager_ &&
          feedback_manager_->IsFeedbackOutputTensorAtIndex(i)) {
        // Exclude feedback tensors from InferenceRunner output.
        continue;
      }
      output_indices_excluding_feedback_tensors.push_back(i);
    }
  }

  // Input tensor views for TfLite custom allocation. They must outlive the
  // inference call to provide Tensor read access to the interpreter.
  std::vector<Tensor::CpuReadView> input_tensor_views;
  input_tensor_views.reserve(tensor_span.size());
  std::vector<Tensor> output_tensors;
  std::vector<Tensor::CpuWriteView> output_tensor_views;
  output_tensor_views.reserve(output_indices_excluding_feedback_tensors.size());
  // Declared after every owning view/container, so cleanup runs before their
  // destructors on success AND early return. A poisoned interpreter is
  // destroyed while the views still live.
  auto detach_borrowed_tensors = absl::MakeCleanup([&] {
    if (enable_zero_copy_tensor_io_ && interpreter_) {
      const auto status = RestoreIdleBindings();
      if (!status.ok()) interpreter_.reset();
    }
  });

  // If the input tensors have dynamic shape, then the tensors need to be
  // resized and reallocated before we can copy the tensor values.
  bool resized_tensor_shapes = false;
  {
    for (int i = 0; i < input_indices_excluding_feedback_tensors.size(); ++i) {
      const int input_tensor_index =
          input_indices_excluding_feedback_tensors[i];
      const Tensor& input_tensor = tensor_span[i];
      if (input_tensor.shape().is_dynamic) {
        RET_CHECK(!enable_zero_copy_tensor_io_)
            << "Zero-copy input shape must remain static.";
        const TfLiteTensor* interpreter_tensor =
            interpreter_->tensor(interpreter_->inputs()[input_tensor_index]);
        // TODO: Can avoid copying even these <= 4 values in the future.
        std::vector<int> interpreter_dims{
            interpreter_tensor->dims->data,
            interpreter_tensor->dims->data + interpreter_tensor->dims->size};
        if (interpreter_dims != input_tensor.shape().dims) {
          interpreter_->ResizeInputTensorStrict(input_tensor_index,
                                                input_tensor.shape().dims);
          resized_tensor_shapes = true;
        }
      }
    }
  }
  // Reallocation is needed for memory sanity.
  if (resized_tensor_shapes)
    RET_CHECK_EQ(interpreter_->AllocateTensors(), kTfLiteOk);

  {
    // TODO: Replace this using the util function in
    // inference_calculator_utils.
    for (int i = 0; i < input_indices_excluding_feedback_tensors.size(); ++i) {
      const int input_tensor_index =
          input_indices_excluding_feedback_tensors[i];
      const Tensor& input_tensor = tensor_span[i];
      // TODO b/329100795 - can TfLite custom allocation work with dynamic
      // tensors?
      if (enable_zero_copy_tensor_io_) {
        ABSL_RETURN_IF_ERROR(TensorDimsAndTypeEqual(
            input_tensor, *interpreter_->input_tensor(input_tensor_index)));
        RET_CHECK_EQ(input_tensor.bytes(),
                     interpreter_->input_tensor(input_tensor_index)->bytes)
            << "Zero-copy input size differs from the model tensor.";
        auto input_tensor_view = input_tensor.GetCpuReadView();
        RET_CHECK(IsAlignedWithTFLiteDefaultAlignment(
            input_tensor_view.buffer<const void>()))
            << "TfLite custom tensor allocation of input tensors is enabled but "
               "tensor memory is not aligned to "
               "tflite::kDefaultTensorAlignment.";
        ABSL_RETURN_IF_ERROR(SetTfLiteCustomAllocation(
            *interpreter_, input_tensor_view.buffer<const void>(),
            input_tensor.bytes(), interpreter_->inputs()[input_tensor_index]));
        input_tensor_views.emplace_back(std::move(input_tensor_view));
        continue;
      }

      ABSL_RETURN_IF_ERROR(CopyCpuInputIntoInterpreterTensor(
          input_tensor, *interpreter_, input_tensor_index));
    }
  }

  {
    ABSL_ASSIGN_OR_RETURN(
        output_tensors,
        AllocateOutputTensors(output_indices_excluding_feedback_tensors,
                              *interpreter_, memory_manager_));
  }

  if (enable_zero_copy_tensor_io_) {
    for (int i = 0; i < output_indices_excluding_feedback_tensors.size(); ++i) {
      const int output_tensor_index =
          output_indices_excluding_feedback_tensors[i];
      Tensor& tensor = output_tensors[i];
      auto write_view = output_tensors[i].GetCpuWriteView();
      ABSL_RETURN_IF_ERROR(SetTfLiteCustomAllocation(
          *interpreter_, write_view.buffer<void>(), tensor.bytes(),
          interpreter_->outputs()[output_tensor_index]));
      output_tensor_views.push_back(std::move(write_view));
    }
  }

  // Reallocation is needed for memory sanity.
  if (resized_tensor_shapes || !input_tensor_views.empty() ||
      !output_tensor_views.empty()) {
    RET_CHECK_EQ(interpreter_->AllocateTensors(), kTfLiteOk);
  }

  // Run inference.
  {
    MEDIAPIPE_PROFILING(CPU_TASK_INVOKE, cc);
    const TfLiteStatus invoke_status = interpreter_->Invoke();
    if (invoke_status != kTfLiteOk) {
      const int delegate_errno =
          get_delegate_errno_ ? get_delegate_errno_() : 0;
      const std::string invoke_error =
          absl::StrCat("Interpreter::Invoke failed (status=", invoke_status,
                       ", nnapi_errno=", delegate_errno, ")");
      if (diagnostic_record_ != nullptr) {
        diagnostic_record_->nnapi_errno = delegate_errno;
        diagnostic_record_->RecordInvocationFailure(invoke_error);
      }
      return absl::InternalError(invoke_error);
    }
    if (diagnostic_record_ != nullptr) {
      diagnostic_record_->RecordInvocationSuccess();
    }
  }
  if (enable_zero_copy_tensor_io_) {
    ABSL_RETURN_IF_ERROR(RestoreIdleBindings());
    std::move(detach_borrowed_tensors).Cancel();
    input_tensor_views.clear();
    output_tensor_views.clear();
  } else {
    // Copy output tensors from the interpreter.
    for (int i = 0; i < output_indices_excluding_feedback_tensors.size(); ++i) {
      const int output_tensor_index =
          interpreter_->outputs()[output_indices_excluding_feedback_tensors[i]];
      ABSL_RETURN_IF_ERROR(CopyInterpreterTensorIntoCpuOutput(
          *interpreter_, output_tensor_index, output_tensors[i]));
    }
  }
  if (feedback_manager_) {
    feedback_manager_->SwapFeedbackTensors();
  }
  return output_tensors;
}

absl::StatusOr<std::unique_ptr<InferenceRunner>>
CreateInferenceInterpreterDelegateRunner(
    api2::Packet<TfLiteModelPtr> model,
    api2::Packet<tflite::OpResolver> op_resolver, TfLiteDelegatePtr delegate,
    int interpreter_num_threads,
    const mediapipe::InferenceCalculatorOptions::InputOutputConfig*
        input_output_config,
    bool enable_zero_copy_tensor_io,
    const InferenceRunnerDiagnosticsConfig* diagnostics_config,
    MemoryManager* memory_manager) {
  std::shared_ptr<InferenceInstanceDiagnosticRecord> diagnostic_record;
  if (diagnostics_config != nullptr) {
    diagnostic_record = std::make_shared<InferenceInstanceDiagnosticRecord>();
    diagnostic_record->node_name = diagnostics_config->node_name;
    diagnostic_record->model_role =
        InferModelRoleFromNodeName(diagnostics_config->node_name);
    if (model.Get() != nullptr && model.Get()->allocation() != nullptr) {
      diagnostic_record->model_bytes = model.Get()->allocation()->bytes();
      diagnostic_record->model_sha256 = ComputeSha256Hex(
          model.Get()->allocation()->base(), diagnostic_record->model_bytes);
    }
    diagnostic_record->requested_backend =
        diagnostics_config->requested_backend;
    diagnostic_record->selected_driver_name =
        diagnostics_config->selected_driver_name;
    diagnostic_record->selected_driver_type =
        diagnostics_config->selected_driver_type;
    diagnostic_record->selected_driver_type_name =
        diagnostics_config->selected_driver_type_name;
    diagnostic_record->selected_driver_version =
        diagnostics_config->selected_driver_version;
    diagnostic_record->selected_driver_feature_level =
        diagnostics_config->selected_driver_feature_level;
    diagnostic_record->precision = diagnostics_config->precision;
    diagnostic_record->disallow_nnapi_cpu =
        diagnostics_config->disallow_nnapi_cpu;
    diagnostic_record->require_full_delegation =
        diagnostics_config->require_full_delegation;
  }

  auto register_record_on_exit = absl::MakeCleanup([&] {
    if (diagnostics_config != nullptr &&
        diagnostics_config->collector != nullptr &&
        diagnostic_record != nullptr) {
      diagnostics_config->collector->RegisterInstance(diagnostic_record);
    }
  });


  std::unique_ptr<Interpreter> interpreter;
  {
    InterpreterBuilder interpreter_builder(*model.Get(), op_resolver.Get());
#if defined(__EMSCRIPTEN__)
    interpreter_builder.SetNumThreads(1);
#else
    interpreter_builder.SetNumThreads(interpreter_num_threads);
#endif  // __EMSCRIPTEN__
    RET_CHECK_EQ(interpreter_builder(&interpreter), kTfLiteOk);
    RET_CHECK(interpreter);
  }

  // Capture the original pre-delegation execution plan and operator breakdown
  // before applying any delegate so partition coverage is measured against the
  // actual parsed graph rather than opaque post-delegate counts alone.
  std::vector<int> original_plan;
  absl::flat_hash_map<int, OriginalNodeClassification> original_nodes;
  int original_compute_count = 0;
  int original_conv2d_count = 0;
  int original_depthwise_conv2d_count = 0;
  {
    original_plan = interpreter->execution_plan();
    original_nodes.reserve(original_plan.size());
    for (const int node_id : original_plan) {
      const auto* nr = interpreter->node_and_registration(node_id);
      RET_CHECK(nr != nullptr);
      const bool constant_unpack =
          IsConstantWeightUnpackNode(*interpreter, nr->first, nr->second);
      OriginalNodeClassification info;
      info.builtin_code = nr->second.builtin_code;
      info.executable_compute = !constant_unpack;
      if (info.executable_compute) ++original_compute_count;
      if (info.builtin_code == kTfLiteBuiltinConv2d) ++original_conv2d_count;
      if (info.builtin_code == kTfLiteBuiltinDepthwiseConv2d) {
        ++original_depthwise_conv2d_count;
      }
      original_nodes.emplace(node_id, info);
    }
  }
  if (diagnostic_record != nullptr) {
    diagnostic_record->original_node_count =
        static_cast<int>(original_plan.size());
    diagnostic_record->original_compute_node_count = original_compute_count;
    diagnostic_record->original_conv2d_count = original_conv2d_count;
    diagnostic_record->original_depthwise_conv2d_count =
        original_depthwise_conv2d_count;
  }

  if (delegate != nullptr) {
    const TfLiteStatus delegate_status =
        interpreter->ModifyGraphWithDelegate(delegate.get());
    const int delegate_errno = (diagnostics_config != nullptr &&
                                diagnostics_config->get_delegate_errno)
                                   ? diagnostics_config->get_delegate_errno()
                                   : 0;
    if (diagnostic_record != nullptr) {
      diagnostic_record->nnapi_errno = delegate_errno;
    }
    if (delegate_status != kTfLiteOk) {
      const std::string err = absl::StrCat(
          "ModifyGraphWithDelegate failed for role=",
          diagnostic_record ? diagnostic_record->model_role : "unknown",
          " backend=",
          diagnostic_record ? diagnostic_record->requested_backend : "unknown",
          " driver=",
          diagnostic_record ? diagnostic_record->selected_driver_name
                            : "unknown",
          " status=", delegate_status, " nnapi_errno=", delegate_errno);
      if (diagnostic_record != nullptr) diagnostic_record->SetLastError(err);
      return absl::InternalError(err);
    }
  }

  TfLiteStatus alloc_status;
  {
    alloc_status = interpreter->AllocateTensors();
  }
  const int post_alloc_errno =
      (diagnostics_config != nullptr && diagnostics_config->get_delegate_errno)
          ? diagnostics_config->get_delegate_errno()
          : 0;
  if (diagnostic_record != nullptr) {
    diagnostic_record->nnapi_errno = post_alloc_errno;
  }
  if (alloc_status != kTfLiteOk) {
    const std::string err = absl::StrCat(
        "Interpreter::AllocateTensors failed (status=", alloc_status,
        ", nnapi_errno=", post_alloc_errno, ")");
    if (diagnostic_record != nullptr) diagnostic_record->SetLastError(err);
    return absl::InternalError(err);
  }

  // Inspect post-allocation execution plan: count only delegate nodes owned by
  // THIS specific TfLiteDelegate* instance (never arbitrary delegate nodes).
  std::vector<int> post_plan;
  absl::flat_hash_set<int> remaining_original_nodes;
  int delegate_partition_count = 0;
  int other_delegate_partition_count = 0;
  int residual_cpu_node_count = 0;
  int residual_cpu_compute_node_count = 0;
  int delegated_node_count = 0;
  int delegated_compute_node_count = 0;
  int delegated_conv2d_count = 0;
  int delegated_depthwise_conv2d_count = 0;
  {
    post_plan = interpreter->execution_plan();
    for (const int node_id : post_plan) {
      const auto* nr = interpreter->node_and_registration(node_id);
      RET_CHECK(nr != nullptr);
      if (delegate != nullptr && nr->first.delegate == delegate.get()) {
        ++delegate_partition_count;
      } else if (nr->first.delegate != nullptr) {
        ++other_delegate_partition_count;
      } else {
        ++residual_cpu_node_count;
        if (!IsConstantWeightUnpackNode(*interpreter, nr->first, nr->second)) {
          ++residual_cpu_compute_node_count;
        }
        remaining_original_nodes.insert(node_id);
      }
    }
    if (delegate != nullptr && delegate_partition_count > 0 &&
        other_delegate_partition_count == 0) {
      for (const int orig_id : original_plan) {
        if (remaining_original_nodes.contains(orig_id)) continue;
        ++delegated_node_count;
        const auto it = original_nodes.find(orig_id);
        if (it != original_nodes.end()) {
          if (it->second.executable_compute) ++delegated_compute_node_count;
          if (it->second.builtin_code == kTfLiteBuiltinConv2d) {
            ++delegated_conv2d_count;
          }
          if (it->second.builtin_code == kTfLiteBuiltinDepthwiseConv2d) {
            ++delegated_depthwise_conv2d_count;
          }
        }
      }
    }
  }

  const bool full_delegation_satisfied =
      delegate != nullptr && delegate_partition_count > 0 &&
      other_delegate_partition_count == 0 &&
      residual_cpu_compute_node_count == 0 && original_compute_count > 0 &&
      delegated_compute_node_count == original_compute_count;

  if (diagnostic_record != nullptr) {
    diagnostic_record->delegate_partition_count = delegate_partition_count;
    diagnostic_record->other_delegate_partition_count =
        other_delegate_partition_count;
    diagnostic_record->delegated_node_count = delegated_node_count;
    diagnostic_record->delegated_compute_node_count =
        delegated_compute_node_count;
    diagnostic_record->delegated_conv2d_count = delegated_conv2d_count;
    diagnostic_record->delegated_depthwise_conv2d_count =
        delegated_depthwise_conv2d_count;
    diagnostic_record->residual_cpu_node_count = residual_cpu_node_count;
    diagnostic_record->residual_cpu_compute_node_count =
        residual_cpu_compute_node_count;
    diagnostic_record->full_delegation_satisfied = full_delegation_satisfied;

    ABSL_LOG(INFO) << "MediaPipeInferenceDiagnostics role="
                   << diagnostic_record->model_role
                   << " backend=" << diagnostic_record->requested_backend
                   << " driver=" << diagnostic_record->selected_driver_name
                   << "(" << diagnostic_record->selected_driver_type_name << ")"
                   << " precision=" << diagnostic_record->precision
                   << " partitions=" << delegate_partition_count
                   << " delegated=" << delegated_node_count << "/"
                   << original_plan.size()
                   << " compute=" << delegated_compute_node_count << "/"
                   << original_compute_count
                   << " conv2d=" << delegated_conv2d_count << "/"
                   << original_conv2d_count
                   << " depthwiseConv2d=" << delegated_depthwise_conv2d_count
                   << "/" << original_depthwise_conv2d_count
                   << " residualCpu=" << residual_cpu_node_count
                   << " residualCompute=" << residual_cpu_compute_node_count
                   << " nnapiErrno=" << diagnostic_record->nnapi_errno;

    if (diagnostics_config->require_full_delegation &&
        !full_delegation_satisfied) {
      const std::string gate_error = absl::StrCat(
          "Strict full-delegation gate rejected ",
          diagnostic_record->requested_backend,
          " setup for role=", diagnostic_record->model_role,
          " driver=", diagnostic_record->selected_driver_name, "(",
          diagnostic_record->selected_driver_type_name, ")",
          " precision=", diagnostic_record->precision,
          " partitions=", delegate_partition_count,
          " other_partitions=", other_delegate_partition_count,
          " delegated_nodes=", delegated_node_count, "/", original_plan.size(),
          " delegated_compute=", delegated_compute_node_count, "/",
          original_compute_count, " delegated_conv2d=", delegated_conv2d_count,
          "/", original_conv2d_count,
          " delegated_depthwise_conv2d=", delegated_depthwise_conv2d_count, "/",
          original_depthwise_conv2d_count,
          " residual_cpu_nodes=", residual_cpu_node_count,
          " residual_cpu_compute_nodes=", residual_cpu_compute_node_count,
          " nnapi_errno=", diagnostic_record->nnapi_errno);
      diagnostic_record->SetLastError(gate_error);
      return absl::FailedPreconditionError(gate_error);
    }
  }

  InputOutputTensorNames input_output_tensor_names;
  std::unique_ptr<InferenceFeedbackManager> inference_feedback_manager;
  absl::flat_hash_set<int> ignored_output_tensor_indices;
  {
    ABSL_ASSIGN_OR_RETURN(
        input_output_tensor_names,
        InferenceIoMapper::GetInputOutputTensorNamesFromInterpreter(
            *interpreter));
    if (input_output_config) {
      if (!input_output_config->ignored_output_tensor_indices().empty()) {
        RET_CHECK(!input_output_config->has_output_tensor_indices_map() &&
                  !input_output_config->has_output_tensor_names_map())
            << "Ignored model outputs cannot be combined with output "
               "remapping.";
        RET_CHECK(input_output_config->feedback_tensor_links().empty())
            << "Ignored model outputs cannot be combined with feedback links.";
        for (const int output_index :
             input_output_config->ignored_output_tensor_indices()) {
          RET_CHECK(output_index >= 0 &&
                    output_index < interpreter->outputs().size())
              << "Ignored model output index is out of range: " << output_index;
          RET_CHECK(ignored_output_tensor_indices.insert(output_index).second)
              << "Ignored model output indices must be unique: "
              << output_index;
        }
      }
      // Create inference_feedback_manager if input_output_config is available.
      inference_feedback_manager = std::make_unique<InferenceFeedbackManager>();
      ABSL_RETURN_IF_ERROR(inference_feedback_manager->Init(
          *input_output_config, input_output_tensor_names, interpreter.get()));
    }
    if (enable_zero_copy_tensor_io) {
      ABSL_RETURN_IF_ERROR(VerifyModelTensorsForCustomAllocation(
          *interpreter, ignored_output_tensor_indices));
    }
  }
  std::function<int()> get_delegate_errno;
  if (diagnostics_config != nullptr) {
    get_delegate_errno = diagnostics_config->get_delegate_errno;
  }
  auto runner = std::make_unique<InferenceInterpreterDelegateRunner>(
      std::move(model), std::move(interpreter), std::move(delegate),
      std::move(input_output_tensor_names),
      std::move(inference_feedback_manager), enable_zero_copy_tensor_io,
      std::move(ignored_output_tensor_indices), memory_manager,
      diagnostic_record, std::move(get_delegate_errno));
  {
    ABSL_RETURN_IF_ERROR(runner->InitializeZeroCopyStorage());
  }
  if (diagnostic_record != nullptr) {
    diagnostic_record->setup_succeeded = true;
  }
  return runner;
}

}  // namespace mediapipe
