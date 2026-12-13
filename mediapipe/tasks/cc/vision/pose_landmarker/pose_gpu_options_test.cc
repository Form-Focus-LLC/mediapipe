#include "mediapipe/tasks/cc/vision/pose_landmarker/pose_gpu_options.h"

#include <set>
#include <string>
#include "mediapipe/calculators/tensor/inference_calculator.pb.h"
#include "mediapipe/framework/port/gtest.h"

namespace mediapipe::tasks::vision::pose_landmarker {
namespace {
using Gpu = InferenceCalculatorOptions::Delegate::Gpu;

TEST(PoseGpuOptionsTest, PrunesBeforeInterpreterCreationAndPreservesMaskRequests) {
  core::proto::Acceleration cpu, xnn, nnapi, litert, gpu;
  cpu.mutable_tflite();
  xnn.mutable_xnnpack()->set_num_threads(2);
  nnapi.mutable_nnapi()->set_require_full_delegation(true);
  litert.mutable_litert()->mutable_gpu();
  gpu.mutable_gpu();
  for (const auto& config : {cpu, xnn, nnapi, litert, gpu}) {
    EXPECT_TRUE(NeedsPoseOnlyResource(config, false, false));
    EXPECT_FALSE(NeedsPoseOnlyResource(config, true, false));
  }
  EXPECT_FALSE(NeedsPoseOnlyResource(gpu, false, true));
  nnapi.mutable_nnapi()->set_enable_output_tensor_pruning(false);
  EXPECT_FALSE(NeedsPoseOnlyResource(nnapi, false, false));
  EXPECT_EQ(PoseOnlyAcceleration(xnn).SerializeAsString(), xnn.SerializeAsString());
}

TEST(PoseGpuOptionsTest, FourOutputCacheIsDistinctAndPreservesStrictDelegation) {
  core::proto::Acceleration parent;
  auto* nnapi = parent.mutable_nnapi();
  nnapi->set_cache_dir("/private/nnapi");
  nnapi->set_model_token("driver");
  nnapi->set_enable_zero_copy_tensor_io(true);
  nnapi->set_disallow_nnapi_cpu(true);
  nnapi->set_require_full_delegation(true);
  const auto original = PoseSubtaskAcceleration(parent, "landmarks");
  const auto compact = PoseOnlyAcceleration(original);
  EXPECT_EQ(compact.nnapi().model_token(), original.nnapi().model_token() + "_pose4_v1");
  EXPECT_NE(compact.nnapi().model_token(),
            PoseSubtaskAcceleration(parent, "detector").nnapi().model_token());
  EXPECT_TRUE(compact.nnapi().enable_zero_copy_tensor_io());
  EXPECT_TRUE(compact.nnapi().disallow_nnapi_cpu());
  EXPECT_TRUE(compact.nnapi().require_full_delegation());
  EXPECT_EQ(compact.nnapi().cache_dir(), original.nnapi().cache_dir());
  EXPECT_EQ(nnapi->model_token(), "driver");
  nnapi->clear_model_token();
  EXPECT_FALSE(PoseOnlyAcceleration(parent).nnapi().has_model_token());
}

TEST(PoseGpuOptionsTest, LiteRtGpuOnlyRekeysAnEnabledCache) {
  core::proto::Acceleration parent;
  auto* gpu = parent.mutable_litert()->mutable_gpu();
  EXPECT_FALSE(PoseOnlyAcceleration(parent).litert().gpu().has_cache_options());
  gpu->mutable_cache_options()->set_model_cache_key("litert");
  EXPECT_EQ(PoseOnlyAcceleration(parent).litert().gpu().cache_options().model_cache_key(),
            "litert_pose4_v1");
  EXPECT_EQ(gpu->cache_options().model_cache_key(), "litert");
}

TEST(PoseGpuOptionsTest, PinsVideoDefaultsBeforeDerivingCacheTokens) {
  for (auto api : {Gpu::ANY, Gpu::OPENGL, Gpu::OPENCL}) {
    core::proto::Acceleration parent;
    parent.mutable_gpu()->set_api(api);
    for (const auto* role : {"detector", "landmarks"}) {
      const auto uncached = PoseSubtaskAcceleration(parent, role);
      EXPECT_EQ(uncached.gpu().api(), api);
      EXPECT_TRUE(uncached.gpu().use_advanced_gpu_api());
      EXPECT_TRUE(uncached.gpu().has_allow_precision_loss());
      EXPECT_TRUE(uncached.gpu().allow_precision_loss());
      EXPECT_TRUE(uncached.gpu().has_usage());
      EXPECT_EQ(uncached.gpu().usage(), Gpu::SUSTAINED_SPEED);

      auto cached = parent;
      cached.mutable_gpu()->set_model_token("model");
      const auto child = PoseSubtaskAcceleration(cached, role);
      EXPECT_TRUE(child.gpu().has_allow_precision_loss());
      EXPECT_TRUE(child.gpu().has_usage());
      cached.mutable_gpu()->set_allow_precision_loss(true);
      cached.mutable_gpu()->set_usage(Gpu::SUSTAINED_SPEED);
      EXPECT_EQ(child.SerializeAsString(),
                PoseSubtaskAcceleration(cached, role).SerializeAsString());
      cached.mutable_gpu()->set_usage(Gpu::FAST_SINGLE_ANSWER);
      const auto single = PoseSubtaskAcceleration(cached, role);
      EXPECT_EQ(single.gpu().usage(), Gpu::FAST_SINGLE_ANSWER);
      EXPECT_NE(single.gpu().model_token(), child.gpu().model_token());
    }
    EXPECT_FALSE(parent.gpu().has_allow_precision_loss());
    EXPECT_FALSE(parent.gpu().has_usage());
  }
}

TEST(PoseGpuOptionsTest, PreservesBackendAndSeparatesBothModelsAndAllApis) {
  std::set<std::string> tokens;
  for (auto api : {Gpu::ANY, Gpu::OPENGL, Gpu::OPENCL}) {
    core::proto::Acceleration parent;
    auto* gpu = parent.mutable_gpu();
    gpu->set_api(api);
    gpu->set_cached_kernel_path("/private/kernels");
    gpu->set_serialized_model_dir("/private/models");
    gpu->set_model_token("full_model_hash");
    gpu->set_allow_precision_loss(false);
    gpu->set_usage(Gpu::SUSTAINED_SPEED);
    gpu->set_cache_writing_behavior(Gpu::TRY_WRITE);
    const auto original = parent.SerializeAsString();
    for (const auto* role : {"detector", "landmarks"}) {
      const auto child = PoseSubtaskAcceleration(parent, role);
      EXPECT_EQ(child.gpu().api(), api);
      EXPECT_TRUE(child.gpu().use_advanced_gpu_api());
      EXPECT_FALSE(child.gpu().allow_precision_loss());
      EXPECT_EQ(child.gpu().usage(), Gpu::SUSTAINED_SPEED);
      EXPECT_EQ(child.gpu().cache_writing_behavior(), Gpu::TRY_WRITE);
      EXPECT_EQ(child.gpu().cached_kernel_path(), "/private/kernels");
      EXPECT_EQ(child.gpu().serialized_model_dir(), "/private/models");
      EXPECT_TRUE(tokens.insert(child.gpu().model_token()).second);
      EXPECT_EQ(child.SerializeAsString(), PoseSubtaskAcceleration(parent, role).SerializeAsString());
    }
    EXPECT_EQ(parent.SerializeAsString(), original);
  }
  EXPECT_EQ(tokens.size(), 6);
}

TEST(PoseGpuOptionsTest, MissingTokenDisablesUnsafeEmbeddedModelCaching) {
  core::proto::Acceleration parent;
  parent.mutable_gpu()->set_api(Gpu::OPENCL);
  parent.mutable_gpu()->set_cached_kernel_path("/private/kernels");
  parent.mutable_gpu()->set_serialized_model_dir("/private/models");
  const auto child = PoseSubtaskAcceleration(parent, "detector");
  EXPECT_EQ(child.gpu().api(), Gpu::OPENCL);
  EXPECT_FALSE(child.gpu().has_cached_kernel_path());
  EXPECT_FALSE(child.gpu().has_serialized_model_dir());
}

TEST(PoseGpuOptionsTest, CpuAccelerationRemainsUnchanged) {
  core::proto::Acceleration parent;
  parent.mutable_xnnpack()->set_num_threads(4);
  EXPECT_EQ(PoseSubtaskAcceleration(parent, "detector").SerializeAsString(),
            parent.SerializeAsString());
}

TEST(PoseGpuOptionsTest, NnapiCacheSeparatesRolesAndPreservesRuntimePolicy) {
  core::proto::Acceleration parent;
  auto* nnapi = parent.mutable_nnapi();
  nnapi->set_cache_dir("/private/nnapi");
  nnapi->set_model_token("task_and_driver_hash");
  nnapi->set_accelerator_name("test-accelerator");
  nnapi->set_allow_fp16(true);
  nnapi->set_disallow_nnapi_cpu(true);
  nnapi->set_require_full_delegation(true);
  nnapi->set_enable_zero_copy_tensor_io(true);
  nnapi->set_enable_output_tensor_pruning(false);

  const auto detector = PoseSubtaskAcceleration(parent, "detector");
  const auto landmarks = PoseSubtaskAcceleration(parent, "landmarks");
  EXPECT_NE(detector.nnapi().model_token(), landmarks.nnapi().model_token());
  EXPECT_EQ(detector.nnapi().cache_dir(), "/private/nnapi");
  EXPECT_EQ(detector.nnapi().accelerator_name(), "test-accelerator");
  EXPECT_TRUE(detector.nnapi().allow_fp16());
  EXPECT_TRUE(detector.nnapi().disallow_nnapi_cpu());
  EXPECT_TRUE(detector.nnapi().require_full_delegation());
  EXPECT_TRUE(detector.nnapi().enable_zero_copy_tensor_io());
  EXPECT_FALSE(detector.nnapi().enable_output_tensor_pruning());
  EXPECT_FALSE(landmarks.nnapi().enable_output_tensor_pruning());
  EXPECT_EQ(parent.nnapi().model_token(), "task_and_driver_hash");
}

TEST(PoseGpuOptionsTest, PartialNnapiCacheIsDisabledForBothRoles) {
  core::proto::Acceleration parent;
  parent.mutable_nnapi()->set_cache_dir("/private/nnapi");
  parent.mutable_nnapi()->set_accelerator_name("test-accelerator");
  const auto child = PoseSubtaskAcceleration(parent, "detector");
  EXPECT_FALSE(child.nnapi().has_cache_dir());
  EXPECT_FALSE(child.nnapi().has_model_token());
  EXPECT_EQ(child.nnapi().accelerator_name(), "test-accelerator");
}
}  // namespace
}  // namespace mediapipe::tasks::vision::pose_landmarker
