#!/usr/bin/env python3
"""Run an already-built LiteRT benchmark in the phone's experiment directory.

The binary and unmodified models must have been pushed first. This never installs
an app or changes device settings. Results are raw-model smoke measurements,
not a MediaPipe end-to-end pose benchmark. Device timeout bounds every run.
"""

import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import shlex
import subprocess
import time


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adb", required=True)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--model", choices=["landmarks_lite", "landmarks_full", "landmarks_heavy", "detector"], required=True)
    parser.add_argument("--backend", choices=["cpu", "nnapi_fp32", "nnapi_fp16"], required=True)
    parser.add_argument("--allow-partial", action="store_true")
    parser.add_argument("--print-state", action="store_true")
    parser.add_argument("--input-file", help="Prepared float32 input basename already in remote models directory")
    parser.add_argument("--runs", type=int, default=20)
    parser.add_argument("--output-dir", type=Path, required=True)
    args = parser.parse_args()
    if args.runs < 1 or args.runs > 100:
        parser.error("Smoke runs must be between 1 and 100")
    args.output_dir.mkdir(parents=True, exist_ok=True)
    root = "/data/local/tmp/formfocus_pose_nnapi"
    label = f"{args.model}_{args.backend}_{'partial_allowed' if args.allow_partial else 'strict'}_{time.strftime('%H%M%S')}"
    size = 224 if args.model == "detector" else 256
    input_file = args.input_file or ("detector_zero.raw" if size == 224 else "landmarks_zero.raw")
    if Path(input_file).name != input_file:
        parser.error("Input file must be a basename")
    flags = [
        f"--graph={root}/models/{args.model}.tflite",
        "--input_layer=input_1", f"--input_layer_shape=1,{size},{size},3",
        f"--input_layer_value_files=input_1:{root}/models/{input_file}",
        "--num_threads=1", f"--num_runs={args.runs}", "--min_secs=0", "--max_secs=30",
        "--warmup_runs=2", "--warmup_min_secs=0", "--use_gpu=false",
        f"--output_filepath={root}/{label}.raw",
        "--enable_op_profiling=true", f"--op_profiling_output_file={root}/{label}.profile",
        "--op_profiling_output_mode=csv",
        f"--print_preinvoke_state={'true' if args.print_state else 'false'}",
    ]
    if args.backend == "cpu":
        flags += ["--use_nnapi=false", "--use_xnnpack=true", "--require_full_delegation=false"]
    else:
        flags += ["--use_nnapi=true", "--use_xnnpack=false",
                  "--nnapi_accelerator_name=google-edgetpu", "--disable_nnapi_cpu=true",
                  f"--nnapi_allow_fp16={'true' if args.backend == 'nnapi_fp16' else 'false'}",
                  "--nnapi_execution_preference=sustained_speed", "--nnapi_use_burst_mode=false",
                  f"--require_full_delegation={'false' if args.allow_partial else 'true'}"]
    remote_command = ["timeout", "120", f"{root}/benchmark_model", *flags]
    adb = [args.adb, "-s", args.serial]
    binary_hash = subprocess.run(
        [*adb, "shell", "sha256sum", f"{root}/benchmark_model"],
        check=True, text=True, stdout=subprocess.PIPE, timeout=15
    ).stdout.split()[0]
    started_utc = datetime.now(timezone.utc).isoformat()
    started = time.time()
    run = subprocess.run([*adb, "shell", shlex.join(remote_command)], text=True,
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=135)
    (args.output_dir / f"{label}.log").write_text(run.stdout)
    record = {"label": label, "model": args.model, "backend_requested": args.backend,
              "started_utc": started_utc, "benchmark_sha256": binary_hash,
              "input_file": input_file, "allow_partial": args.allow_partial,
              "remote_command": remote_command, "exit_code": run.returncode,
              "wall_seconds": time.time() - started,
              "nnapi_full_delegation_reported": "Explicitly applied NNAPI delegate, and the model graph will be completely" in run.stdout,
              "nnapi_zero_delegation_reported": "graph will not be executed by the delegate" in run.stdout,
              "cpu_fallback_rejected": "Disallowed CPU fallback detected" in run.stdout}
    if run.returncode == 0:
        for suffix in ["raw", "profile"]:
            pull = subprocess.run([*adb, "pull", f"{root}/{label}.{suffix}",
                                   str(args.output_dir / f"{label}.{suffix}")],
                                  text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=30)
            record[f"{suffix}_pull_exit_code"] = pull.returncode
            if pull.returncode:
                (args.output_dir / f"{label}.{suffix}.pull.log").write_text(pull.stdout)
    (args.output_dir / f"{label}.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps(record, indent=2), flush=True)
    for line in run.stdout.splitlines():
        if not line.startswith("Node ") and any(word in line.lower() for word in ["error", "fail", "delegate", "inference", "initializ", "latency", "count=", "nnapi"]):
            print(line)


if __name__ == "__main__":
    main()
