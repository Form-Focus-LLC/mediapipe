#!/usr/bin/env python3
"""Extract unmodified app models and prepare the recorded smoke inputs locally."""
import argparse
import hashlib
import json
from pathlib import Path
import zipfile

import numpy as np
from PIL import Image, __version__ as pillow_version


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("assets", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    for variant in ["lite", "full", "heavy"]:
        with zipfile.ZipFile(args.assets / f"pose_landmarker_{variant}.task") as bundle:
            (args.output / f"landmarks_{variant}.tflite").write_bytes(
                bundle.read("pose_landmarks_detector.tflite"))
            if variant == "full":
                (args.output / "detector.tflite").write_bytes(bundle.read("pose_detector.tflite"))
    fixture = args.assets / "benchmark_fixtures/object_detection/kettlebell/01138_PXL_20251006_171537184_frame_00914.jpg"
    with Image.open(fixture) as image:
        rgb = image.convert("RGB")
        for name, size, mean, std in [("landmarks", 256, 0.0, 255.0), ("detector", 224, 127.5, 127.5)]:
            a = (np.asarray(rgb.resize((size, size), Image.Resampling.BILINEAR), dtype=np.float32) - mean) / std
            a.astype("<f4").tofile(args.output / f"{name}_image.raw")
            np.zeros((1, size, size, 3), dtype="<f4").tofile(args.output / f"{name}_zero.raw")
    files = {p.name: {"bytes": p.stat().st_size, "sha256": hashlib.sha256(p.read_bytes()).hexdigest()}
             for p in sorted(args.output.iterdir()) if p.suffix in [".raw", ".tflite"]}
    manifest = {"pillow_version": pillow_version, "numpy_version": np.__version__,
                "fixture": str(fixture), "fixture_sha256": hashlib.sha256(fixture.read_bytes()).hexdigest(),
                "note": "Landmark input uses full-image resize, not a MediaPipe detector ROI.", "files": files}
    (args.output / "inputs_manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(json.dumps(manifest, indent=2))


if __name__ == "__main__":
    main()
