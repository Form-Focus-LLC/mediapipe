#include <array>
#include <optional>
#include "mediapipe/framework/port/pose_import.h"
#include "mediapipe/framework/port/pose_timing.h"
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

#include <memory>
#include <string>
#include <utility>
#include <vector>

#include "absl/log/absl_log.h"
#include "absl/status/status.h"
#include "absl/status/statusor.h"
#include "absl/strings/string_view.h"
#include "absl/time/time.h"
#include "mediapipe/calculators/tensor/inference_calculator.h"
#include "mediapipe/calculators/tensor/inference_io_mapper.h"
#include "mediapipe/calculators/tensor/inference_on_disk_cache_helper.h"
#include "mediapipe/calculators/tensor/inference_runner.h"
#include "mediapipe/calculators/tensor/tensor_span.h"
#include "mediapipe/framework/api2/packet.h"
#include "mediapipe/framework/calculator_framework.h"
#include "mediapipe/framework/formats/tensor.h"
#include "mediapipe/framework/memory_manager.h"
#include "mediapipe/framework/memory_manager_service.h"
#include "mediapipe/framework/mediapipe_profiling.h"
#include "mediapipe/framework/port/ret_check.h"
#include "mediapipe/framework/port/status_macros.h"
#include "mediapipe/gpu/gl_calculator_helper.h"
#include "mediapipe/gpu/gl_context.h"
#include "mediapipe/util/tflite/tflite_gpu_runner.h"
#include "mediapipe/util/tflite/tflite_model_loader.h"

namespace mediapipe {
namespace api2 {

// Runs TFLite GPU delegate API2 directly, bypassing interpreter usage, and
// allows choosing specific API.
//
// To trigger this code path:
//   [mediapipe.InferenceCalculatorOptions.ext] {
//     delegate {
//       gpu {
//         use_advanced_gpu_api: true
//         api: OPENCL  # or OPENGL or ANY
//       }
//     }
//   }
class InferenceCalculatorGlAdvancedImpl
    : public InferenceCalculatorNodeImpl<InferenceCalculatorGlAdvanced,
                                         InferenceCalculatorGlAdvancedImpl> {
 public:
  static absl::Status UpdateContract(CalculatorContract* cc);

  absl::Status Open(CalculatorContext* cc) override;
  absl::Status Close(CalculatorContext* cc) override;

 private:
  // Helper class that wraps everything related to GPU inference acceleration.
  class GpuInferenceRunner : public InferenceRunner {
   public:
    ~GpuInferenceRunner();

    absl::Status Init(CalculatorContext* cc,
                      std::shared_ptr<GlContext> gl_context);

    absl::StatusOr<std::vector<Tensor>> Run(
        CalculatorContext* cc, const TensorSpan& input_tensors) override;

    const InputOutputTensorNames& GetInputOutputTensorNames() const override;

   private:
    absl::Status InitTFLiteGPURunner(
        CalculatorContext* cc,
        const mediapipe::InferenceCalculatorOptions::Delegate& delegate);

    // TfLite requires us to keep the model alive as long as the interpreter
    // is.
    Packet<TfLiteModelPtr> model_packet_;

    std::shared_ptr<GlContext> initialization_gl_context_;
    std::unique_ptr<tflite::gpu::TFLiteGPURunner> tflite_gpu_runner_;

    struct OutputBinding {
      int model_index;
      Tensor::Shape shape;
    };
    std::vector<OutputBinding> output_bindings_;

    InferenceOnDiskCacheHelper on_disk_cache_helper_;

    InputOutputTensorNames input_output_tensor_names_;
    MemoryManager* memory_manager_ = nullptr;
  };

  absl::StatusOr<std::vector<Tensor>> Process(
      CalculatorContext* cc, const TensorSpan& tensor_span) override;
  absl::StatusOr<std::unique_ptr<GpuInferenceRunner>> CreateInferenceRunner(
      CalculatorContext* cc);

  std::unique_ptr<InferenceRunner> inference_runner_;
  mediapipe::GlCalculatorHelper gpu_helper_;
};

InferenceCalculatorGlAdvancedImpl::GpuInferenceRunner::~GpuInferenceRunner() {
  const auto success =
      initialization_gl_context_->Run([this]() -> absl::Status {
        tflite_gpu_runner_.reset();
        return absl::OkStatus();
      });
  if (!success.ok()) {
    ABSL_LOG(DFATAL) << "Failed to close gpu inference runner: " << success;
  }
}

absl::Status InferenceCalculatorGlAdvancedImpl::GpuInferenceRunner::Init(
    CalculatorContext* cc, std::shared_ptr<GlContext> gl_context) {
  initialization_gl_context_ = gl_context;
  if (cc->Service(kMemoryManagerService).IsAvailable()) {
    memory_manager_ = &cc->Service(kMemoryManagerService).GetObject();
  }
  const auto& options = cc->Options<mediapipe::InferenceCalculatorOptions>();

  mediapipe::InferenceCalculatorOptions::Delegate delegate = options.delegate();
  if (!kDelegate(cc).IsEmpty()) {
    const mediapipe::InferenceCalculatorOptions::Delegate&
        input_side_packet_delegate = kDelegate(cc).Get();
    RET_CHECK(
        input_side_packet_delegate.has_gpu() ||
        input_side_packet_delegate.delegate_case() ==
            mediapipe::InferenceCalculatorOptions::Delegate::DELEGATE_NOT_SET)
        << "inference_calculator_gl_advanced only supports gpu delegate "
           "configuration through side packet.";
    delegate.MergeFrom(input_side_packet_delegate);
  }

  ABSL_RETURN_IF_ERROR(on_disk_cache_helper_.Init(options, delegate.gpu()));

  return initialization_gl_context_->Run(
      [this, &cc, &delegate]() -> absl::Status {
        return InitTFLiteGPURunner(cc, delegate);
      });
}

absl::StatusOr<std::vector<Tensor>>
InferenceCalculatorGlAdvancedImpl::GpuInferenceRunner::Run(
    CalculatorContext* cc, const TensorSpan& input_tensors) {
  std::vector<Tensor> output_tensors;
  std::array<std::optional<Tensor::CpuWriteView>, 5> output_views;
  PoseTiming runner("MP.runner");
  if (input_tensors.size()) runner.Counter("MP.runnerKey",TensorKey(&input_tensors[0]));
  { PoseTiming inputs("MP.input");
  for (int i = 0; i < input_tensors.size(); ++i) {
    ABSL_RETURN_IF_ERROR(tflite_gpu_runner_->BindSSBOToInputTensor(
        input_tensors[i].GetOpenGlBufferReadView().name(), i));
  }
  }
  { PoseTiming outputs("MP.outputs");
  output_tensors.reserve(output_bindings_.size());
  for (const auto& binding : output_bindings_) {
    const int i = binding.model_index;
    output_tensors.emplace_back(Tensor::ElementType::kFloat32,
                                binding.shape, memory_manager_);
    if (tflite_gpu_runner_->UseHostPoseOutputs()) {
      PoseTiming binding("MP.hostBind");
      auto& output = output_tensors.back();
      output_views[i].emplace(output.GetCpuWriteView());
      ABSL_RETURN_IF_ERROR(tflite_gpu_runner_->BindPoseOutput(
          output_views[i]->buffer<float>(), output.bytes(), i));
      continue;
    }
    auto write_view = output_tensors.back().GetOpenGlBufferWriteView();
    runner.Counter("MP.outputBuffer", write_view.name());
    ABSL_RETURN_IF_ERROR(tflite_gpu_runner_->BindSSBOToOutputTensor(
        write_view.name(), i));
  }
  }
  // Run inference.
  {
    PoseTiming invoke("MP.invoke");
    MEDIAPIPE_PROFILING(GPU_TASK_INVOKE_ADVANCED, cc);
    pose_import::Scope handoff(input_tensors.size() == 1 ? &input_tensors[0] : nullptr);
    ABSL_RETURN_IF_ERROR(tflite_gpu_runner_->Invoke());
    for (auto& view : output_views) view.reset();
    if (pose_import::current && pose_import::current->fd >= 0)
      return absl::FailedPreconditionError("Pose CL input was not consumed");
  }
  return output_tensors;
}

const InputOutputTensorNames& InferenceCalculatorGlAdvancedImpl::
    GpuInferenceRunner::GetInputOutputTensorNames() const {
  return input_output_tensor_names_;
}

absl::Status
InferenceCalculatorGlAdvancedImpl::GpuInferenceRunner::InitTFLiteGPURunner(
    CalculatorContext* cc,
    const mediapipe::InferenceCalculatorOptions::Delegate& delegate) {
  ABSL_ASSIGN_OR_RETURN(model_packet_, GetModelAsPacket(cc));
  const auto& model = *model_packet_.Get();

  bool allow_precision_loss = delegate.gpu().allow_precision_loss();

  // Create runner
  tflite::gpu::InferenceOptions options;
  options.priority1 = allow_precision_loss
                          ? tflite::gpu::InferencePriority::MIN_LATENCY
                          : tflite::gpu::InferencePriority::MAX_PRECISION;
  options.priority2 = tflite::gpu::InferencePriority::AUTO;
  options.priority3 = tflite::gpu::InferencePriority::AUTO;
  switch (delegate.gpu().usage()) {
    case mediapipe::InferenceCalculatorOptions::Delegate::Gpu::
        FAST_SINGLE_ANSWER: {
      options.usage = tflite::gpu::InferenceUsage::FAST_SINGLE_ANSWER;
      break;
    }
    case mediapipe::InferenceCalculatorOptions::Delegate::Gpu::
        SUSTAINED_SPEED: {
      options.usage = tflite::gpu::InferenceUsage::SUSTAINED_SPEED;
      break;
    }
    case mediapipe::InferenceCalculatorOptions::Delegate::Gpu::UNSPECIFIED: {
      return absl::InternalError("inference usage need to be specified.");
    }
  }
  tflite_gpu_runner_ = std::make_unique<tflite::gpu::TFLiteGPURunner>(options);
  switch (delegate.gpu().api()) {
    case mediapipe::InferenceCalculatorOptions::Delegate::Gpu::ANY: {
      // Do not need to force any specific API.
      break;
    }
    case mediapipe::InferenceCalculatorOptions::Delegate::Gpu::OPENGL: {
      tflite_gpu_runner_->ForceOpenGL();
      break;
    }
    case mediapipe::InferenceCalculatorOptions::Delegate::Gpu::OPENCL: {
      tflite_gpu_runner_->ForceOpenCL();
      break;
    }
  }
  if (kSideInOpResolver(cc).IsConnected()) {
    const tflite::OpResolver& op_resolver = kSideInOpResolver(cc).Get();
    ABSL_RETURN_IF_ERROR(tflite_gpu_runner_->InitializeWithModel(
        model, op_resolver, /*allow_quant_ops=*/true));
    ABSL_ASSIGN_OR_RETURN(input_output_tensor_names_,
                          InferenceIoMapper::GetInputOutputTensorNamesFromModel(
                              model, op_resolver));
  } else {
    tflite::ops::builtin::BuiltinOpResolver op_resolver =
        kSideInCustomOpResolver(cc).GetOr(
            tflite::ops::builtin::BuiltinOpResolverWithoutDefaultDelegates());
    ABSL_RETURN_IF_ERROR(tflite_gpu_runner_->InitializeWithModel(
        model, op_resolver, /*allow_quant_ops=*/true));
    ABSL_ASSIGN_OR_RETURN(input_output_tensor_names_,
                          InferenceIoMapper::GetInputOutputTensorNamesFromModel(
                              model, op_resolver));
  }

  // Validate and compact once. Bind the original model slots on every frame.
  const auto& io = cc->Options<InferenceCalculatorOptions>().input_output_config();
  const auto shapes = tflite_gpu_runner_->GetOutputShapes();
  std::vector<int> ignored(io.ignored_output_tensor_indices().begin(),
                           io.ignored_output_tensor_indices().end());
  if (!ignored.empty()) {
    RET_CHECK(!io.has_output_tensor_indices_map() &&
              !io.has_output_tensor_names_map() && io.feedback_tensor_links().empty())
        << "Internal GPU outputs cannot be remapped or used for feedback";
    RET_CHECK_LT(ignored.size(), shapes.size()) << "GPU needs a published output";
  }
  std::vector<bool> skip(shapes.size(), false);
  for (int index : ignored) {
    RET_CHECK(index >= 0 && index < shapes.size() && !skip[index])
        << "Invalid or duplicate ignored GPU output index " << index;
    skip[index] = true;
  }
  output_bindings_.reserve(shapes.size() - ignored.size());
  for (int i = 0; i < shapes.size(); ++i) {
    if (skip[i]) continue;
    const auto& shape = shapes[i];
    output_bindings_.push_back(
        {i, Tensor::Shape{shape.b, shape.h, shape.w, shape.c}});
  }
  const bool explicit_policy =
      delegate.gpu().has_allow_precision_loss() && delegate.gpu().has_usage() &&
      options.priority1 == tflite::gpu::InferencePriority::MIN_LATENCY &&
      options.usage == tflite::gpu::InferenceUsage::SUSTAINED_SPEED;
  PoseTiming policy("MP.explicitSustainedLatency", explicit_policy);
  PoseTiming internal("MP.internalOutput", !ignored.empty());

  if (on_disk_cache_helper_.UseSerializedModel()) {
    tflite_gpu_runner_->ForceOpenCLInitFromSerializedModel();
  }

  ABSL_RETURN_IF_ERROR(
      on_disk_cache_helper_.ReadGpuCaches(*tflite_gpu_runner_));
  ABSL_RETURN_IF_ERROR(tflite_gpu_runner_->Build(ignored));
  return on_disk_cache_helper_.SaveGpuCachesBasedOnBehavior(
      *tflite_gpu_runner_);
}

absl::Status InferenceCalculatorGlAdvancedImpl::UpdateContract(
    CalculatorContract* cc) {
  ABSL_RETURN_IF_ERROR(TensorContractCheck(cc));

  const auto& options = cc->Options<mediapipe::InferenceCalculatorOptions>();
  RET_CHECK(!options.model_path().empty() ^ kSideInModel(cc).IsConnected())
      << "Either model as side packet or model path in options is required.";

  WarnFeedbackTensorsUnsupported(cc);
  cc->UseService(kMemoryManagerService).Optional();
  ABSL_RETURN_IF_ERROR(mediapipe::GlCalculatorHelper::UpdateContract(cc));
  return absl::OkStatus();
}

absl::Status InferenceCalculatorGlAdvancedImpl::Open(CalculatorContext* cc) {
  ABSL_RETURN_IF_ERROR(gpu_helper_.Open(cc));

  ABSL_ASSIGN_OR_RETURN(inference_runner_, CreateInferenceRunner(cc));
  return InferenceCalculatorNodeImpl::UpdateIoMapping(
      cc, inference_runner_->GetInputOutputTensorNames());
}

absl::StatusOr<std::vector<Tensor>> InferenceCalculatorGlAdvancedImpl::Process(
    CalculatorContext* cc, const TensorSpan& tensor_span) {
  std::vector<Tensor> output_tensors;
  ABSL_RETURN_IF_ERROR(gpu_helper_.RunInGlContext([&]() -> absl::Status {
    ABSL_ASSIGN_OR_RETURN(output_tensors,
                          inference_runner_->Run(cc, tensor_span));
    return absl::OkStatus();
  }));
  return output_tensors;
}

absl::Status InferenceCalculatorGlAdvancedImpl::Close(CalculatorContext* cc) {
  inference_runner_.reset();

  return absl::OkStatus();
}

absl::StatusOr<
    std::unique_ptr<InferenceCalculatorGlAdvancedImpl::GpuInferenceRunner>>
InferenceCalculatorGlAdvancedImpl::CreateInferenceRunner(
    CalculatorContext* cc) {
  auto gpu_inference_runner = std::make_unique<GpuInferenceRunner>();
  ABSL_RETURN_IF_ERROR(
      gpu_inference_runner->Init(cc, gpu_helper_.GetSharedGlContext()));
  return gpu_inference_runner;
}

}  // namespace api2
}  // namespace mediapipe
