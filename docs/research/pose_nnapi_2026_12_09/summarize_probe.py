#!/usr/bin/env python3
"""Summarize saved Pixel smoke logs and compare identical raw-model inputs."""
import argparse
import hashlib
import json
from pathlib import Path
import re

import numpy as np


def difference(a, b):
    d = np.abs(a.astype(np.float64) - b.astype(np.float64))
    return {"mean_abs": float(d.mean()), "median_abs": float(np.median(d)),
            "max_abs": float(d.max())}


def distances(a, b):
    d = np.linalg.norm(a.astype(np.float64) - b.astype(np.float64), axis=1)
    return {"median": float(np.median(d)), "max": float(d.max())}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    args = parser.parse_args()
    root = args.directory
    records = []
    for path in sorted(root.glob("*.json")):
        r = json.loads(path.read_text())
        if "remote_command" not in r:
            continue
        log = path.with_suffix(".log").read_text()
        r = dict(r)
        r["record_file"] = path.name
        r["log_file"] = path.with_suffix(".log").name
        values = re.findall(r"INFO: count=.*", log)
        if values:
            r["measured_summary_us"] = {
                k: float(v) for k, v in re.findall(r"(\w+)=([\d.]+)", values[-1])
            }
        init = re.search(r"Inference timings in us: Init: ([\d.]+)", log)
        if init:
            r["initialization_us"] = float(init.group(1))
        partition = re.search(r"Replacing (\d+) out of (\d+) node\(s\).*yielding (\d+) partitions", log)
        if partition:
            r["partition_summary"] = dict(zip(
                ["replaced_nodes", "original_nodes", "partitions"],
                map(int, partition.groups())))
        raw = path.with_suffix(".raw")
        if raw.exists():
            a = np.fromfile(raw, dtype="<f4")
            expected = 29302 if r["model"] == "detector" else 225593
            assert a.size == expected, (path, a.size, expected)
            r["output"] = {"file": raw.name, "elements": int(a.size),
                           "finite": bool(np.isfinite(a).all()),
                           "sha256": hashlib.sha256(raw.read_bytes()).hexdigest()}
        records.append(r)

    fixed_hash = json.loads((root / "build_manifest.json").read_text())["fixed_binary_sha256"]
    comparisons = []
    for model in ["landmarks_lite", "landmarks_full", "landmarks_heavy", "detector"]:
        pair = []
        for backend in ["cpu", "nnapi_fp16"]:
            candidates = [r for r in records if r["model"] == model
                          and r["backend_requested"] == backend
                          and r["exit_code"] == 0
                          and r["input_file"].endswith("_image.raw")
                          and r["benchmark_sha256"] == fixed_hash
                          and r.get("measured_summary_us", {}).get("count") == 20]
            assert candidates, (model, backend)
            pair.append(candidates[-1])
        cpu, nnapi = pair
        assert cpu["input_sha256"] == nnapi["input_sha256"]
        assert cpu["model_sha256"] == nnapi["model_sha256"]
        assert nnapi["nnapi_full_delegation_reported"]
        assert cpu["output"]["finite"] and nnapi["output"]["finite"]
        a, b = [np.fromfile(root / r["output"]["file"], dtype="<f4") for r in pair]
        result = {"model": model, "cpu_record": cpu["record_file"],
                  "nnapi_record": nnapi["record_file"],
                  "cpu_mean_ms": cpu["measured_summary_us"]["avg"] / 1000,
                  "nnapi_mean_ms": nnapi["measured_summary_us"]["avg"] / 1000,
                  "raw_output_differences": {}}
        layouts = [("boxes", 27048), ("scores", 2254)] if model == "detector" else [
            ("landmarks", 195), ("presence", 1), ("segmentation_logits", 65536),
            ("heatmap_logits", 159744), ("world", 117)]
        offset = 0
        for name, length in layouts:
            result["raw_output_differences"][name] = difference(a[offset:offset+length], b[offset:offset+length])
            offset += length
        assert offset == a.size
        if model != "detector":
            la, lb = a[:195].reshape(39, 5)[:33], b[:195].reshape(39, 5)[:33]
            result["first_33_xy_euclidean_input_pixels"] = distances(la[:, :2], lb[:, :2])
            result["first_33_z_abs_input_pixels"] = difference(la[:, 2], lb[:, 2])
            result["first_33_world_euclidean_meters"] = distances(
                a[-117:].reshape(39, 3)[:33], b[-117:].reshape(39, 3)[:33])
            result["pose_presence"] = {"cpu": float(a[195]), "nnapi": float(b[195])}
        comparisons.append(result)
    summary = {"scope": "Short raw-model compatibility and parity smoke test; one image, no detector ROI for landmark input, no biomechanical accuracy or end-to-end speed claim.",
               "runs": records, "comparisons": comparisons}
    (root / "results_summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(comparisons, indent=2))


if __name__ == "__main__":
    main()
