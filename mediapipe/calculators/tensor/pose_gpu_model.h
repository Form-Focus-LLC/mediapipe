// Copyright 2026 The MediaPipe Authors.
// Licensed under the Apache License, Version 2.0.
#ifndef MEDIAPIPE_CALCULATORS_TENSOR_POSE_GPU_MODEL_H_
#define MEDIAPIPE_CALCULATORS_TENSOR_POSE_GPU_MODEL_H_

#include <algorithm>
#include <cstddef>
#include <memory>
#include <vector>

#include "tflite/schema/schema_generated.h"

namespace mediapipe::api2 {

// Called only for the advanced GPU calculator with output 2 explicitly omitted.
// Do not mutate the shared model packet. Unknown layouts, signature mappings,
// external buffers and operators with possible side effects keep the original
// graph and use the existing internal output binding.
inline bool BuildPoseOnlyGpuModel(const tflite::Model& source,
                                  flatbuffers::FlatBufferBuilder& builder) {
  if (!source.subgraphs() || source.subgraphs()->size() != 1 ||
      (source.signature_defs() && source.signature_defs()->size() != 0)) {
    return false;
  }
  std::unique_ptr<tflite::ModelT> model(source.UnPack());
  auto& graph = *model->subgraphs.front();
  const size_t count = graph.tensors.size();
  const auto valid = [count](int id) { return id >= 0 && id < count; };
  const auto matches = [&](int id, std::vector<int> shape) {
    return valid(id) && graph.tensors[id]->type == tflite::TensorType_FLOAT32 &&
           graph.tensors[id]->shape == shape;
  };
  auto& outputs = graph.outputs;
  if (graph.inputs.size() != 1 || outputs.size() != 5 ||
      !matches(graph.inputs[0], {1, 256, 256, 3}) ||
      !matches(outputs[0], {1, 195}) || !matches(outputs[1], {1, 1}) ||
      !matches(outputs[2], {1, 256, 256, 1}) ||
      !matches(outputs[3], {1, 64, 64, 39}) ||
      !matches(outputs[4], {1, 117})) return false;
  for (const auto& b : model->buffers) {
    if (b->offset || b->size) return false;
  }
  for (const auto& t : graph.tensors) {
    if (t->is_variable || t->buffer >= model->buffers.size()) return false;
  }

  // The pose models are topologically ordered, single-output, pure operators.
  // Mark producers backwards from the four retained outputs. Track mask
  // reachability independently so an unrelated dead operation is never removed.
  constexpr int kPose = 1, kMask = 2;
  std::vector<unsigned char> needed(count, 0);
  for (int i = 0; i < outputs.size(); ++i) {
    needed[outputs[i]] |= i == 2 ? kMask : kPose;
  }
  auto& ops = graph.operators;
  size_t removed = 0;
  for (auto it = ops.rbegin(); it != ops.rend(); ++it) {
    auto& op = **it;
    if (op.opcode_index >= model->operator_codes.size() ||
        op.outputs.size() != 1 || !valid(op.outputs[0]) ||
        !op.mutating_variable_inputs.empty() || op.large_custom_options_size) {
      return false;
    }
    const auto& code = *model->operator_codes[op.opcode_index];
    switch (std::max(static_cast<int>(code.builtin_code),
                     static_cast<int>(code.deprecated_builtin_code))) {
      case tflite::BuiltinOperator_ADD:
      case tflite::BuiltinOperator_CONV_2D:
      case tflite::BuiltinOperator_DEPTHWISE_CONV_2D:
      case tflite::BuiltinOperator_DEQUANTIZE:
      case tflite::BuiltinOperator_LOGISTIC:
      case tflite::BuiltinOperator_MAX_POOL_2D:
      case tflite::BuiltinOperator_PAD:
      case tflite::BuiltinOperator_RESHAPE:
      case tflite::BuiltinOperator_RESIZE_BILINEAR:
        break;
      default:
        return false;
    }
    const auto use = needed[op.outputs[0]];
    if (!use) return false;
    for (int input : op.inputs) {
      if (input == -1) continue;
      if (!valid(input)) return false;
      needed[input] |= use;
    }
    if (use == kMask) {
      it->reset();
      ++removed;
    }
  }
  if (!removed || needed[outputs[2]] != kMask) return false;
  ops.erase(std::remove(ops.begin(), ops.end(), nullptr), ops.end());
  outputs.erase(outputs.begin() + 2);
  // Leave tensor IDs intact for shared weights, quantization and metadata.
  tflite::FinishModelBuffer(builder, tflite::Model::Pack(builder, model.get()));
  flatbuffers::Verifier verifier(builder.GetBufferPointer(), builder.GetSize());
  return tflite::VerifyModelBuffer(verifier);
}

}  // namespace mediapipe::api2

#endif  // MEDIAPIPE_CALCULATORS_TENSOR_POSE_GPU_MODEL_H_
