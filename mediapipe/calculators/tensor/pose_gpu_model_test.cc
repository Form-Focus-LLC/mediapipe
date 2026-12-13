// Standalone host check using the exact schema compiled into the Android AAR.
#include "pose_gpu_model.h"
#include <cassert>
#include <fstream>
#include <iostream>
#include <string>
int main(int argc, char** argv) {
  assert(argc == 3);
  std::ifstream stream(argv[1], std::ios::binary);
  std::string bytes((std::istreambuf_iterator<char>(stream)), {});
  flatbuffers::Verifier v(reinterpret_cast<const uint8_t*>(bytes.data()), bytes.size());
  assert(tflite::VerifyModelBuffer(v));
  const auto* source = tflite::GetModel(bytes.data());
  flatbuffers::FlatBufferBuilder builder;
  assert(mediapipe::api2::BuildPoseOnlyGpuModel(*source, builder));
  auto* before = source->subgraphs()->Get(0);
  const auto* result = tflite::GetModel(builder.GetBufferPointer());
  auto* after = result->subgraphs()->Get(0);
  assert(before->outputs()->size() == 5 && after->outputs()->size() == 4);
  for (int i = 0; i < 4; ++i) {
    assert(after->outputs()->Get(i) == before->outputs()->Get(i < 2 ? i : i + 1));
  }
  flatbuffers::FlatBufferBuilder second;
  assert(!mediapipe::api2::BuildPoseOnlyGpuModel(*result, second));
  // Reject side effects and an unexpected output layout without changing the
  // original model, which remains usable by the five-output fallback.
  std::unique_ptr<tflite::ModelT> alternate(source->UnPack());
  auto& graph = *alternate->subgraphs.front();
  auto rejects = [&]() {
    flatbuffers::FlatBufferBuilder incoming, ignored;
    tflite::FinishModelBuffer(incoming, tflite::Model::Pack(incoming, alternate.get()));
    assert(!mediapipe::api2::BuildPoseOnlyGpuModel(
        *tflite::GetModel(incoming.GetBufferPointer()), ignored));
  };
  graph.tensors[graph.inputs.front()]->is_variable = true;
  rejects();
  graph.tensors[graph.inputs.front()]->is_variable = false;
  std::swap(graph.outputs[2], graph.outputs[3]);
  rejects();
  std::cout << argv[1] << " " << before->operators()->size() << " -> "
            << after->operators()->size() << "\n";
  std::ofstream out(argv[2], std::ios::binary);
  out.write(reinterpret_cast<const char*>(builder.GetBufferPointer()), builder.GetSize());
  out.close();
  assert(out.good());
}
