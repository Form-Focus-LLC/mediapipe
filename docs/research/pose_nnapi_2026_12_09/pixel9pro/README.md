# Pixel 9 Pro NNAPI smoke experiment

Date: 2026-12-09. **Proceed to an isolated image demo.** All three unmodified landmark models and the Full/Heavy detector executed as complete NNAPI delegate partitions on the phone's `google-edgetpu` device with relaxed precision, after a small runtime pointer correction. This is raw-model compatibility evidence, not completed MediaPipe integration or accuracy acceptance.

## Device and scope

[Device inventory](device_inventory.json): Pixel 9 Pro, Tensor G4, Android 17/API 37, fingerprint `google/caiman/caiman:17/CP3A.261005.005/16271449:user/release-keys`. NNAPI lists `google-edgetpu`, type ACCELERATOR, version 2.0, feature level 1000008, and the reference CPU device. Battery temperature was 26.0°C initially and 26.7°C at the end, USB powered throughout. These two readings are not a thermal or power study.

Tests used LiteRT 2.1.6 from this MediaPipe workspace, ARM64, two warm-ups and twenty measured invocations per comparison. Each model repeatedly received the same image-derived tensor. CPU used XNNPACK with one thread. NNAPI explicitly selected `google-edgetpu`, disabled its reference CPU device, disabled XNNPACK/GPU, and required one delegate partition covering the complete execution plan. No app-level compilation cache or burst mode was enabled. Profiling was enabled for both backends.

## Results

| Model | CPU mean | NNAPI relaxed mean | NNAPI median / P95 | Replaced nodes | NNAPI initialization |
| --- | ---: | ---: | ---: | ---: | ---: |
| Lite landmarks | 10.8275 ms | 1.4677 ms | 1.407 / 3.496 ms | 305/305 | 1.427 s |
| Full landmarks | 16.5614 ms | 1.29945 ms | 1.215 / 2.654 ms | 332/332 | 2.049 s |
| Heavy landmarks | 65.4249 ms | 3.1184 ms | 2.998 / 5.390 ms | 689/689 | 3.364 s |
| Full/Heavy detector | 10.7173 ms | 1.37525 ms | 1.215 / 2.837 ms | 291/291 | 1.685 s |

Each successful model had one NNAPI partition, finite outputs, and the expected output length. The detector in Lite's bundle has a different hash and was not separately run. P95 is the benchmark's statistic over only twenty invocations; it is not a reliable tail-latency estimate. Initialization includes model setup, compilation, and allocation. These measurements exclude MediaPipe preprocessing/postprocessing, video decoding, application concurrency, and the production CPU configuration.

All three non-relaxed landmark runs rejected CPU fallback. The Full diagnostic run with fallback permitted reported zero NNAPI delegation; its output was CPU execution, not acceleration. `nnapi_fp16` in filenames means `nnapi_allow_fp16=true`: permission for relaxed precision, not measured internal arithmetic type.

Numerical comparisons used the same tensor on both backends. [Input provenance](image_input.json) records the exercise fixture. Landmark input was RGB resized from 320×320 to 256×256 and divided by 255, as verified against model metadata. It was not cropped/rotated by the detector. Detector input was resized to 224×224 and normalized with `(RGB - 127.5) / 127.5`.

| Model | First 33 XY displacement, median / max in input pixels | First 33 world displacement, median / max |
| --- | ---: | ---: |
| Lite | 0.299 / 1.996 | 6.16 / 7.64 cm |
| Full | 0.512 / 1.712 | 4.92 / 13.03 cm |
| Heavy | 0.279 / 1.488 | 0.87 / 1.67 cm |

These Euclidean differences are against CPU, not ground truth. All 33 points are included without visibility filtering. Raw landmark Z also differs; the maximum absolute differences were 39.92, 47.76, and 8.81 input-coordinate units for Lite, Full, and Heavy respectively. No heatmap refinement, world rotation, temporal filtering, or biomechanical analysis was applied. One full-image tensor cannot establish real-ROI or video accuracy. Heavy is a promising first demo; Full/Lite world/depth differences require particular attention before production use.

## Required runtime correction

The initial benchmark crashed in Full NNAPI setup, with both non-relaxed and relaxed precision. The non-relaxed stack resolves through `NNAPIOpBuilder::AddTensor` to `Subgraph::ResizeTensorImpl`; source inspection found a tensor pointer retained across `AddTensors`, which can reallocate its vector. [The small corrective patch](nnapi_refresh_tensor_after_growth.patch) reacquires the source tensor after growth in the two conversion branches. With that patch, Full setup succeeds and all four relaxed models run. A return to the unpatched binary reproduced the Full relaxed crash; the detector happened to run without the patch. This is a targeted fix supported by these tests, not a broader NNAPI lifetime audit.

The benchmark's unused YNNPACK provider also failed to build against this workspace's Slinky dependency. [A benchmark-only build patch](benchmark_only_omit_ynnpack.patch) omits that provider. The normal XNNPACK CPU delegate remains linked. The patches were applied only to a temporary copy of the workspace-patched LiteRT source. No model, production AAR, application source, or installed app was changed.

## Evidence and reproduction

- [Results summary](results_summary.json) contains exact run commands, return codes, binary/model/input hashes, coverage, timing, and numerical comparisons. Each record links its log and raw output.
- [Build manifest](build_manifest.json) records source revision, toolchain, both executable hashes, patches, and the successful build command.
- [Input manifest](inputs_manifest.json) records all four models and four prepared tensors. Recreating them with the helper below reproduced every original hash.
- [Initial crash trace](full_nnapi_initial_crash.log) records only the benchmark crash process. The absent NNAPI diagnostics callback warning alone did not cause failure: successful runs emitted it too.
- `.profile` files are CSV operator profiles; `.raw` files concatenate output tensors in model order, little-endian float32. Landmark output lengths are 195, 1, 65536, 159744, and 117. Detector output lengths are 27048 and 2254.

To rebuild, first fetch the workspace's normal `@litert` repository, copy its resolved directory into a new temporary directory, apply both saved patches there, and use that directory for `--override_repository=litert=...`. Use a real independent copy: symlinking files back into Bazel's external repository is invalid because the override replaces that repository path. The exact compiler flags are in the build manifest. The normal production AAR build needs only the tensor-pointer correction, not the benchmark-provider omission.

From the MediaPipe root, prepare inputs:

```bash
python3 docs/research/pose_nnapi_2026_12_09/prepare_probe_inputs.py \
  /home/michaeljohnson/StudioProjects/PoseDetectionApp/app/src/main/assets \
  /tmp/pose-nnapi-inputs
```

Copy the built benchmark and prepared `models` directory to `/data/local/tmp/formfocus_pose_nnapi/` on the selected device. The executable should be named `benchmark_model`. This experiment's fixed executable and inputs were left in that temporary directory for follow-up; no APK was installed. Then run:

```bash
python3 docs/research/pose_nnapi_2026_12_09/run_model_probe.py \
  --adb /home/michaeljohnson/Android/Sdk/platform-tools/adb \
  --serial 49261FDAP000BH --model landmarks_heavy \
  --backend nnapi_fp16 --input-file landmarks_image.raw \
  --output-dir /tmp/pose-nnapi-recheck
```

Use `--backend cpu` for the explicit XNNPACK control. Each command prints and saves its exit code; a script exit of zero alone does not mean model execution succeeded. The wrapper currently selects `google-edgetpu` specifically for this experiment. On a different phone, enumerate its devices first and adapt the selection. `--allow-partial` is diagnostic only and must never be counted as an accelerator pass without examining the recorded coverage.

Recompute the saved comparison with:

```bash
python3 docs/research/pose_nnapi_2026_12_09/summarize_probe.py \
  docs/research/pose_nnapi_2026_12_09/pixel9pro
```

The next deliverable is the one-image APK described in the [implementation plan](../../../pose_nnapi_feasibility_and_minimal_demo_plan_2026_12_09.md). Repeat coverage verification inside its app process and retain the existing MediaPipe detector/ROI/refinement/projection pipeline. Video, energy, sustained load, and production integration remain subsequent work.
