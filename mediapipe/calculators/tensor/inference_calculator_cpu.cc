// Copyright 2019 The MediaPipe Authors.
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

#include <algorithm>
#include <memory>
#include <string>
#include <utility>
#include <vector>

#include "absl/status/status.h"
#include "absl/status/statusor.h"
#include "absl/strings/str_cat.h"
#include "absl/strings/str_join.h"
#include "absl/time/time.h"
#include "mediapipe/calculators/tensor/inference_calculator.h"
#include "mediapipe/calculators/tensor/inference_calculator_utils.h"
#include "mediapipe/calculators/tensor/inference_interpreter_delegate_runner.h"
#include "mediapipe/calculators/tensor/inference_runner.h"
#include "mediapipe/calculators/tensor/tensor_span.h"
#include "mediapipe/framework/calculator_framework.h"
#include "mediapipe/framework/formats/tensor.h"
#include "mediapipe/framework/inference_diagnostics_service.h"
#include "mediapipe/framework/memory_manager.h"
#include "mediapipe/framework/memory_manager_service.h"
#include "mediapipe/framework/port/ret_check.h"
#include "mediapipe/framework/port/status_macros.h"
#if defined(MEDIAPIPE_ANDROID)
#include "tflite/delegates/nnapi/nnapi_delegate.h"
#if defined(MEDIAPIPE_ANDROID_NNAPI_POSE_INPUT)
#include "mediapipe/calculators/tensor/nnapi_pose_input.h"
#endif
#endif  // ANDROID
#include "tflite/delegates/xnnpack/xnnpack_delegate.h"

namespace mediapipe {
namespace api2 {

namespace {

// Preserves task/custom op registrations while suppressing resolver-provided
// lazy delegates so NNAPI or explicit delegate configurations cannot silently
// fall back to an implicit XNNPACK delegate during AllocateTensors().
class NoDefaultDelegatesOpResolver final : public tflite::OpResolver {
 public:
  explicit NoDefaultDelegatesOpResolver(Packet<tflite::OpResolver> source)
      : source_(std::move(source)) {}

  const TfLiteRegistration* FindOp(tflite::BuiltinOperator op,
                                   int version) const override {
    return source_.Get().FindOp(op, version);
  }

  const TfLiteRegistration* FindOp(const char* op,
                                   int version) const override {
    return source_.Get().FindOp(op, version);
  }

 private:
  Packet<tflite::OpResolver> source_;
};

}  // namespace

class InferenceCalculatorCpuImpl
    : public InferenceCalculatorNodeImpl<InferenceCalculatorCpu,
                                         InferenceCalculatorCpuImpl> {
 public:
  static absl::Status UpdateContract(CalculatorContract* cc);

  absl::Status Open(CalculatorContext* cc) override;
  absl::Status Close(CalculatorContext* cc) override;

 private:
  absl::StatusOr<std::unique_ptr<InferenceRunner>> CreateInferenceRunner(
      CalculatorContext* cc);
  absl::StatusOr<TfLiteDelegatePtr> MaybeCreateDelegate(
      CalculatorContext* cc,
      InferenceRunnerDiagnosticsConfig* diagnostics_config);
  absl::StatusOr<std::vector<Tensor>> Process(
      CalculatorContext* cc, const TensorSpan& tensor_span) override;
  std::unique_ptr<InferenceRunner> inference_runner_;
  MemoryManager* memory_manager_ = nullptr;
};

absl::Status InferenceCalculatorCpuImpl::UpdateContract(
    CalculatorContract* cc) {
  const auto& options = cc->Options<mediapipe::InferenceCalculatorOptions>();
  RET_CHECK(!options.model_path().empty() ^ kSideInModel(cc).IsConnected())
      << "Either model as side packet or model path in options is required.";

  ABSL_RETURN_IF_ERROR(TensorContractCheck(cc));
  cc->UseService(kInferenceDiagnosticsService).Optional();
  cc->UseService(kMemoryManagerService).Optional();

  return absl::OkStatus();
}

absl::Status InferenceCalculatorCpuImpl::Open(CalculatorContext* cc) {
  if (cc->Service(kMemoryManagerService).IsAvailable()) {
    memory_manager_ = &cc->Service(kMemoryManagerService).GetObject();
  }
  ABSL_ASSIGN_OR_RETURN(inference_runner_, CreateInferenceRunner(cc));
  return InferenceCalculatorNodeImpl::UpdateIoMapping(
      cc, inference_runner_->GetInputOutputTensorNames());
}

absl::StatusOr<std::vector<Tensor>> InferenceCalculatorCpuImpl::Process(
    CalculatorContext* cc, const TensorSpan& tensor_span) {
  ABSL_ASSIGN_OR_RETURN(std::vector<Tensor> output_tensors,
                        inference_runner_->Run(cc, tensor_span));
  return output_tensors;
}

absl::Status InferenceCalculatorCpuImpl::Close(CalculatorContext* cc) {
  inference_runner_ = nullptr;
  return absl::OkStatus();
}

absl::StatusOr<std::unique_ptr<InferenceRunner>>
InferenceCalculatorCpuImpl::CreateInferenceRunner(CalculatorContext* cc) {
  ABSL_ASSIGN_OR_RETURN(auto model_packet, GetModelAsPacket(cc));
  ABSL_ASSIGN_OR_RETURN(auto op_resolver_packet, GetOpResolverAsPacket(cc));
  const auto& options = cc->Options<mediapipe::InferenceCalculatorOptions>();
  const int interpreter_num_threads =
      cc->Options<mediapipe::InferenceCalculatorOptions>().cpu_num_thread();
  InferenceRunnerDiagnosticsConfig diagnostics_config;
  diagnostics_config.node_name = cc->NodeName();
  if (cc->Service(kInferenceDiagnosticsService).IsAvailable()) {
    diagnostics_config.collector =
        &cc->Service(kInferenceDiagnosticsService).GetObject();
  }
  ABSL_ASSIGN_OR_RETURN(
      TfLiteDelegatePtr delegate,
      MaybeCreateDelegate(cc, &diagnostics_config));
  if (diagnostics_config.requested_backend == "NNAPI") {
    op_resolver_packet = PacketAdopting<tflite::OpResolver>(
        std::make_unique<NoDefaultDelegatesOpResolver>(
            std::move(op_resolver_packet)));
  }
  return CreateInferenceInterpreterDelegateRunner(
      std::move(model_packet), std::move(op_resolver_packet),
      std::move(delegate), interpreter_num_threads,
      &options.input_output_config(),
      options.delegate().has_nnapi() &&
          options.delegate().nnapi().enable_zero_copy_tensor_io(),
      &diagnostics_config,
      // NNAPI output pooling added overhead in the Pixel assessment. Keep each
      // output Tensor's aligned backing independently owned; custom allocation
      // still borrows it only during Run. Use the resolved backend so legacy
      // options and delegate side packets follow the same policy. Other
      // backends retain their pooling policy.
      diagnostics_config.requested_backend == "NNAPI" ? nullptr : memory_manager_);
}

absl::StatusOr<TfLiteDelegatePtr>
InferenceCalculatorCpuImpl::MaybeCreateDelegate(
    CalculatorContext* cc,
    InferenceRunnerDiagnosticsConfig* diagnostics_config) {
  const auto& calculator_opts =
      cc->Options<mediapipe::InferenceCalculatorOptions>();
  auto opts_delegate = calculator_opts.delegate();
  if (!kDelegate(cc).IsEmpty()) {
    const mediapipe::InferenceCalculatorOptions::Delegate&
        input_side_packet_delegate = kDelegate(cc).Get();
    RET_CHECK(
        input_side_packet_delegate.has_tflite() ||
        input_side_packet_delegate.has_xnnpack() ||
        input_side_packet_delegate.has_nnapi() ||
        input_side_packet_delegate.delegate_case() ==
            mediapipe::InferenceCalculatorOptions::Delegate::DELEGATE_NOT_SET)
        << "inference_calculator_cpu only supports delegate input side packet "
        << "for TFLite, XNNPack and Nnapi";
    opts_delegate.MergeFrom(input_side_packet_delegate);
  }
  const bool opts_has_delegate =
      calculator_opts.has_delegate() || !kDelegate(cc).IsEmpty();
  if (opts_has_delegate && opts_delegate.has_tflite()) {
    diagnostics_config->requested_backend = "TFLITE";
    diagnostics_config->selected_driver_name = "tflite-cpu";
    diagnostics_config->selected_driver_type_name = "HOST_CPU";
    diagnostics_config->precision = "fp32";
    // Default tflite inference requested - no need to modify graph.
    return nullptr;
  }

#if defined(MEDIAPIPE_ANDROID)
  const bool nnapi_requested = opts_has_delegate ? opts_delegate.has_nnapi()
                                                 : calculator_opts.use_nnapi();
  if (nnapi_requested) {
    const auto& nnapi = opts_delegate.nnapi();
    const bool allow_fp16 =
        opts_delegate.has_nnapi() ? nnapi.allow_fp16() : true;
    const bool disallow_nnapi_cpu =
        opts_delegate.has_nnapi() ? nnapi.disallow_nnapi_cpu() : true;
    const bool require_full_delegation =
        opts_delegate.has_nnapi() ? nnapi.require_full_delegation() : false;

    diagnostics_config->requested_backend = "NNAPI";
    diagnostics_config->precision =
        allow_fp16 ? "relaxed_fp16" : "strict_fp32";
    diagnostics_config->disallow_nnapi_cpu = disallow_nnapi_cpu;
    diagnostics_config->require_full_delegation = require_full_delegation;

    const NnapiEnumerationSnapshot device_snapshot = EnumerateNnapiDevices();
    if (!device_snapshot.nnapi_available) {
      return absl::UnavailableError(absl::StrCat(
          "NNAPI runtime is unavailable for node=", cc->NodeName(),
          ": ", device_snapshot.error));
    }

    if (nnapi.has_accelerator_name() && !nnapi.accelerator_name().empty()) {
      diagnostics_config->selected_driver_name = nnapi.accelerator_name();
      const auto matched_device =
          FindNnapiDeviceByName(device_snapshot, nnapi.accelerator_name());
      if (!matched_device.has_value()) {
        std::vector<std::string> available_names;
        available_names.reserve(device_snapshot.devices.size());
        for (const auto& dev : device_snapshot.devices) {
          available_names.push_back(
              absl::StrCat(dev.name, "(", dev.type_name, ")"));
        }
        if (diagnostics_config->collector != nullptr) {
          auto failed_record =
              std::make_shared<InferenceInstanceDiagnosticRecord>();
          failed_record->node_name = cc->NodeName();
          failed_record->model_role =
              InferModelRoleFromNodeName(cc->NodeName());
          failed_record->requested_backend = "NNAPI";
          failed_record->selected_driver_name = nnapi.accelerator_name();
          failed_record->selected_driver_type_name = "NOT_FOUND";
          failed_record->precision = diagnostics_config->precision;
          failed_record->disallow_nnapi_cpu = disallow_nnapi_cpu;
          failed_record->require_full_delegation = require_full_delegation;
          failed_record->SetLastError("Requested NNAPI driver not found.");
          diagnostics_config->collector->RegisterInstance(
              std::move(failed_record));
        }
        return absl::NotFoundError(absl::StrCat(
            "Requested NNAPI accelerator '", nnapi.accelerator_name(),
            "' not found for node=", cc->NodeName(), "; available=[",
            absl::StrJoin(available_names, ", "), "]"));
      }
      diagnostics_config->selected_driver_type = matched_device->type;
      diagnostics_config->selected_driver_type_name = matched_device->type_name;
      diagnostics_config->selected_driver_version = matched_device->version;
      diagnostics_config->selected_driver_feature_level =
          matched_device->feature_level;
      if (disallow_nnapi_cpu && matched_device->type == 2 /* CPU */) {
        return absl::FailedPreconditionError(absl::StrCat(
            "Requested NNAPI driver '", matched_device->name,
            "' has type=CPU while disallow_nnapi_cpu=true (node=",
            cc->NodeName(), ")."));
      }
    } else {
      diagnostics_config->selected_driver_name = "<nnapi-auto>";
      diagnostics_config->selected_driver_type_name = "AUTO";
    }

    tflite::StatefulNnApiDelegate::Options options;
    options.allow_fp16 = allow_fp16;
    options.disallow_nnapi_cpu = disallow_nnapi_cpu;
    options.execution_preference =
        tflite::StatefulNnApiDelegate::Options::kSustainedSpeed;
    options.use_burst_computation = false;
    options.cache_dir =
        (nnapi.has_cache_dir() && !nnapi.cache_dir().empty())
            ? nnapi.cache_dir().c_str()
            : nullptr;
    options.model_token =
        (nnapi.has_model_token() && !nnapi.model_token().empty())
            ? nnapi.model_token().c_str()
            : nullptr;
    options.accelerator_name =
        (nnapi.has_accelerator_name() && !nnapi.accelerator_name().empty())
            ? nnapi.accelerator_name().c_str()
            : nullptr;
#if defined(MEDIAPIPE_ANDROID_NNAPI_POSE_INPUT)
    auto* raw_delegate =
        new tflite::StatefulNnApiDelegate(pose_pipe::ExecutionApi(), options);
#else
    auto* raw_delegate = new tflite::StatefulNnApiDelegate(options);
#endif
    diagnostics_config->get_delegate_errno = [raw_delegate]() {
      return raw_delegate->GetNnApiErrno();
    };
    return TfLiteDelegatePtr(
        raw_delegate, [](TfLiteDelegate* delegate) {
          delete static_cast<tflite::StatefulNnApiDelegate*>(delegate);
        });
  }
#endif  // MEDIAPIPE_ANDROID

#if defined(__EMSCRIPTEN__) || MEDIAPIPE_FORCE_CPU_INFERENCE
  const bool use_xnnpack = true;
#else
  const bool use_xnnpack = opts_has_delegate && opts_delegate.has_xnnpack();
#endif  // defined(__EMSCRIPTEN__)

  if (use_xnnpack) {
    diagnostics_config->requested_backend = "XNNPACK";
    diagnostics_config->selected_driver_name = "xnnpack-cpu";
    diagnostics_config->selected_driver_type_name = "HOST_CPU";
    diagnostics_config->precision = "fp32";
    auto xnnpack_opts = TfLiteXNNPackDelegateOptionsDefault();
    xnnpack_opts.num_threads =
        GetXnnpackNumThreads(opts_has_delegate, opts_delegate);
    return TfLiteDelegatePtr(TfLiteXNNPackDelegateCreate(&xnnpack_opts),
                             &TfLiteXNNPackDelegateDelete);
  }

  return nullptr;
}

}  // namespace api2
}  // namespace mediapipe
