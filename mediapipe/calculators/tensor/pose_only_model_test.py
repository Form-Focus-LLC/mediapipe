"""Run with the Android assets directory and a local test video after Bazel setup."""

import argparse
from pathlib import Path
import subprocess
import tempfile
import zipfile


def check_models(assets, video):
    from ai_edge_litert.interpreter import Interpreter, OpResolverType
    import numpy as np

    def interpreter(path, count, resolver):
        instance = Interpreter(
            model_path=str(path), num_threads=1,
            experimental_op_resolver_type=resolver,
        )
        assert len(instance._get_ops_details()) == count
        instance.allocate_tensors()
        delegated = any(op["op_name"] == "DELEGATE" for op in instance._get_ops_details())
        assert delegated == (resolver == OpResolverType.AUTO)
        return instance

    here = Path(__file__).resolve().parent
    deps = (here.parents[2] / "bazel-mediapipe").resolve().parents[1] / "external"
    data = subprocess.check_output([
        "ffmpeg", "-v", "error", "-i", video, "-vf", "fps=2,scale=256:256",
        "-frames:v", "12", "-pix_fmt", "rgb24", "-f", "rawvideo", "-",
    ])
    frames = np.frombuffer(data, dtype=np.uint8).reshape((-1, 1, 256, 256, 3))
    assert len(frames) == 12, "Supply at least six seconds of video"
    with tempfile.TemporaryDirectory() as directory:
        output = Path(directory)
        probe = output / "check-model"
        subprocess.run([
            "g++", "-std=c++17", "-I", deps / "litert", "-I",
            deps / "flatbuffers/include", here / "pose_only_model_test.cc", "-o", probe,
        ], check=True)
        for family, total, retained in [
            ("lite", 305, 258), ("full", 332, 286), ("heavy", 689, 643)
        ]:
            original = output / f"{family}.tflite"
            compact = output / f"{family}-pose.tflite"
            with zipfile.ZipFile(assets / f"pose_landmarker_{family}.task") as task:
                original.write_bytes(task.read("pose_landmarks_detector.tflite"))
            subprocess.run([probe, original, compact], check=True)
            for backend, resolver in [
                ("CPU", OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES),
                ("XNNPACK", OpResolverType.AUTO),
            ]:
                before = interpreter(original, total, resolver)
                after = interpreter(compact, retained, resolver)
                ids = [e["index"] for e in before.get_output_details()]
                mask = ids.pop(2)
                assert ids == [e["index"] for e in after.get_output_details()]
                assert all(mask not in op["outputs"] for op in after._get_ops_details())
                count = 0
                for frame in frames.astype(np.float32) / 255:
                    for instance in (before, after):
                        instance.set_tensor(instance.get_input_details()[0]["index"], frame)
                        instance.invoke()
                    for index in ids:
                        a, b = before.get_tensor(index), after.get_tensor(index)
                        assert np.isfinite(a).all() and np.array_equal(a, b), (family, index)
                        count += a.size
                print(f"{backend} {family} matched {count} values over {len(frames)} frames")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled for parity checks")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("assets", type=Path)
    parser.add_argument("video", type=Path)
    args = parser.parse_args()
    check_models(args.assets, args.video)
