# Pose acceleration investigation and minimal NNAPI implementation plan

Date: 2026-12-09. Prepared for Form Focus.

**Proceed with an isolated image demo using NNAPI for both pose detection and landmark inference, preserving the MediaPipe graph.** The attached Pixel 9 Pro passed the raw-model accelerator gate for Lite, Full, Heavy, and the Full/Heavy detector with relaxed FP16. Start the visible demo with Heavy. A small LiteRT tensor-pointer fix is required, and numerical accuracy remains an open gate.

The source investigation and Pixel 9 Pro raw-model smoke tests are complete. All four tested models ran through the selected `google-edgetpu` accelerator as one complete delegate partition with finite outputs. Measurements and one-image raw-output comparisons are recorded below. No end-to-end MediaPipe demo, sustained thermal test, energy measurement, or biomechanical validation has been performed. Production runtime code, application dependencies, and installed apps were not changed; the runtime fix was tested in a temporary build copy and retained as a proposed patch.

## What is viable

| Route | Finding | Decision for the first experiment |
| --- | --- | --- |
| Current custom MediaPipe plus NNAPI | Native delegate creation, acceleration protobuf, model graph forwarding, and Android build dependency already exist. The Java selector is missing. | Recommended for the Pixel 6 and Pixel 9 in the brief, subject to the device gate below. |
| Current custom MediaPipe plus LiteRT NPU | Java options and runner source exist, but the local model graph drops the LiteRT option and the packaged JNI lacks the LiteRT calculator. | Requires additional integration and compatible vendor runtime/model compilation. |
| Released MediaPipe NPU | Google's current Maven release is 1.3.0. Its core AAR exposes `Delegate.NPU` and contains the LiteRT calculator implementation. | A real released capability, but model/device execution is still unverified. It cannot replace the custom AAR pair without porting the app's custom APIs. |
| Direct LiteRT CompiledModel | Appropriate for an isolated NPU compatibility/inference benchmark on supported hardware. | Preferred next route if a supported newer phone is available; do not reconstruct BlazePose postprocessing first. |
| New custom delegate or proprietary driver work | Existing open-source delegate infrastructure is sufficient to test feasibility. | Outside this proof of concept. |

NNAPI was deprecated in Android 15; it remains callable, but Android explicitly warns that future devices may provide only CPU execution. Treat this as a bounded experiment for existing devices, not a universal production backend. [Android NNAPI documentation](https://developer.android.com/ndk/guides/neuralnetworks).

The released API now documents NPU. Inspection of Google's 1.3.0 binaries also found `InferenceCalculatorLiteRt` in the ARM64 native library, which now ships in tasks-core. The release does not expose a Java `NNAPI` enum. These packaging observations establish availability of the API and implementation, not successful BlazePose acceleration. [Delegate API](https://developers.google.com/edge/api/mediapipe/java/com/google/mediapipe/tasks/core/Delegate), [Maven release metadata](https://dl.google.com/dl/android/maven2/com/google/mediapipe/tasks-core/maven-metadata.xml), [recorded artifact hashes and observations](research/pose_nnapi_2026_12_09/release_evidence.json).

## Hardware compatibility

| Hardware in the brief | NNAPI experiment | Native LiteRT NPU route |
| --- | --- | --- |
| Pixel 6 Pro, Tensor G1 | Discover drivers and test model coverage on the installed OS. | Not listed by the current public Google Tensor SDK. |
| Pixel 7 Pro, Tensor G2 | Same device-dependent check. | Not listed. |
| Pixel 8 Pro, Tensor G3 | Same device-dependent check. | Not listed. |
| Pixel 9 Pro, Tensor G4 | Tested Android 17/API 37: all three landmark models and the Full/Heavy detector fully delegate with relaxed FP16, using the small runtime fix below. | Not listed. |
| Galaxy S21 | Record exact model and SoC first; Qualcomm and Exynos variants differ. | Cannot assume support from the device name. Compare exact SoC with the supported list. |
| Galaxy S10e | Same; older driver and floating-point coverage may limit usefulness. | No verified supported configuration in this investigation. |
| Galaxy A16 and Moto G | Product families are insufficient to identify the accelerator. | Unknown until exact model, SoC, OS, and runtime are recorded. |
| A G5/G6 Pixel, if available outside the brief | NNAPI is not the preferred new integration. | Public Tensor SDK lists G5/G6; test direct LiteRT AOT compilation first. |

Google currently lists only Tensor G5 and G6 for its public SDK. Tensor uses ahead-of-time compilation; the NPU guide does not currently support Tensor on-device JIT compilation. The `Darwinn` protobuf comment in this fork mentioning Pixel 6 and later does not establish public SDK support for G1-G4. Its runner's Darwinn-specific option branch is also empty. [Tensor supported SoCs](https://developers.google.com/edge/litert/next/tensor-sdk), [NPU execution modes](https://developers.google.com/edge/litert/next/npu).

Qualcomm's current documented list starts at Snapdragon 8 Gen 1 and includes newer flagship generations. MediaTek lists specific Dimensity devices, including 7300, 8300, and 9000-series parts. Neither list establishes support for every Qualcomm or MediaTek phone. Samsung Exynos has source infrastructure but no prebuilt runtime package in the unified NPU guide. [Qualcomm](https://developers.google.com/edge/litert/next/qualcomm), [MediaTek](https://developers.google.com/edge/litert/next/mediatek), [runtime packaging](https://developers.google.com/edge/litert/next/npu).

Record manufacturer/model, SoC, ABI, Android version/build fingerprint, NNAPI driver name/type/version/feature level, model SHA-256, AAR hashes, and requested/effective backend for each run. Device temperature and OS changes can affect later comparisons. The source tree mentions Pixel 11 Pro elsewhere, but that is not confirmation that one is available for this experiment.

## Pixel 9 Pro experiment result

The attached phone reports Tensor G4, Android 17/API 37, build `CP3A.261005.005/16271449`. NNAPI exposes `google-edgetpu` (ACCELERATOR, driver 2.0, feature level 1000008) and `nnapi-reference` (CPU). The experiment selected the former by name, disabled the NNAPI CPU device and XNNPACK, and required the execution plan to contain exactly one NNAPI delegate node. Successful model invocations therefore establish selected vendor-driver execution, not merely delegate construction.

The following are **20 measured invocations after 2 warm-ups**, one repeated image-derived tensor, profiling enabled, one CPU thread, USB powered. They are short raw-model measurements, excluding MediaPipe image preparation/postprocessing, decoding, and app concurrency.

| Model | CPU XNNPACK mean | NNAPI relaxed mean | NNAPI nodes replaced | NNAPI initialization |
| --- | ---: | ---: | ---: | ---: |
| Lite landmarks | 10.83 ms | 1.47 ms | 305/305, 1 partition | 1.43 s |
| Full landmarks | 16.56 ms | 1.30 ms | 332/332, 1 partition | 2.05 s |
| Heavy landmarks | 65.42 ms | 3.12 ms | 689/689, 1 partition | 3.36 s |
| Full/Heavy detector | 10.72 ms | 1.38 ms | 291/291, 1 partition | 1.69 s |

All successful outputs were finite and had the expected lengths. The detector bundled with Lite is a different file and was not separately executed. The large raw-model latency improvement justifies an image demo; this is not an end-to-end FPS, power, or sustained-performance claim. Initialization includes model setup/compilation and allocation, with no application compilation cache configured.

**Relaxed precision is required by the tested configuration.** Non-relaxed runs for all three landmark variants failed the full-delegation gate. A diagnostic Full run allowing partial execution showed zero NNAPI delegation and completed on CPU. That is the silent-fallback case the demo must reject. The benchmark's `nnapi_fp16` label means `allow_fp16=true`; it is permission to relax FP32 operations, not a measurement of every internal arithmetic format.

Raw numerical comparisons used the same 256×256 RGB tensor on both backends, derived from one existing exercise fixture, with metadata-verified division by 255. It was a full-image resize, **not a detector-generated, rotated MediaPipe ROI**. These values compare the first 33 raw landmark/world outputs before heatmap refinement, projection, filtering, or biomechanical analysis:

| Model | XY displacement median / max, input pixels | World displacement median / max |
| --- | ---: | ---: |
| Lite | 0.30 / 2.00 px | 6.16 / 7.64 cm |
| Full | 0.51 / 1.71 px | 4.92 / 13.03 cm |
| Heavy | 0.28 / 1.49 px | 0.87 / 1.67 cm |

These are Euclidean differences from CPU, not ground-truth errors. They cannot establish acceptable biomechanical accuracy. The larger depth/world differences in Full and Lite make identical-ROI comparisons and real video validation important before any production use. Heavy is the most promising first demo from this single fixture, not a proven universally superior accelerator model.

The unmodified NNAPI implementation crashed during Full setup in both precision modes. A four-line defensive change reacquires the source tensor after tensor-array growth; the isolated patched build then passed all four relaxed model tests. Keep that patch in the implementation plan. No production source or installed app was modified. Detailed reproduction, patches, exact commands, hashes, logs, profiles, and raw outputs are in [Pixel experiment evidence](research/pose_nnapi_2026_12_09/pixel9pro/README.md).

## Findings in the current code

The inspected MediaPipe revision is `a3fd14f1d3e7aa15b40e45dbd0eefbe1d5c084d4`; the app revision is `7d63134891a3e48e290f9994e6be8e430163f0dc`. The app uses custom r27 core/vision AARs based on the 0.10.29 artifact names. The native MediaPipe workspace pins LiteRT **2.1.6**. Separate object-detection Gradle configuration includes both legacy LiteRT 1.4.2 dependencies and a 2.3.0 runtime packaging path; those versions do not select the pose JNI's delegate implementation.

| Component | Verified behavior and implementation consequence |
| --- | --- |
| `Delegate.java`, `BaseOptions.java`, `BaseOptionsUtils.java` | Local Java supports CPU/GPU/NPU/LITERT, but not NNAPI. Add one explicit NNAPI path and matching options/validation/serialization. |
| `tasks/cc/core/proto/acceleration.proto` | Already has `nnapi`. No new acceleration union member is required. |
| `ModelTaskGraph::DecideInferenceSettings` | Already forwards NNAPI. Local code lacks `Acceleration::kLitert`; current upstream forwards it. Merely selecting NPU in this fork loses the intended backend. |
| `InferenceCalculator` selection | NNAPI intentionally uses `InferenceCalculatorCpu`, which constructs the NNAPI delegate. The calculator's name is not evidence of CPU-only execution. |
| `inference_calculator_cpu.cc` | Builds `StatefulNnApiDelegate`; currently forces relaxed FP16 and gives the allocated delegate a no-op deleter. Precision and ownership need small fixes before the demo. |
| `inference_interpreter_delegate_runner.cc` | Owns the interpreter and delegate; the interpreter is built and allocated here. Inspect actual delegate partitions here, then verify a real invocation succeeds. |
| `PoseLandmarkerGraph` | Copies parent acceleration into both models, overwriting independently supplied child acceleration. This already supports the proposed two-model NNAPI demo. Independent backend selection would require a later graph change. |
| `PoseSubtaskAcceleration` | Copies non-GPU acceleration unchanged. Cache token separation currently applies only to GPU; keep NNAPI disk caching off initially. |
| Pose detector and landmark graphs | Both use the common inference graph. ROI, heatmap refinement, landmark decoding/projection, presence gating, and tracking remain available around the replacement backend. |
| Native packaging | The custom vision JNI has CPU/NNAPI strings and no LiteRT-calculator string. Its default inference BUILD dependencies include CPU/XNNPACK/GPU, not LiteRT. The source file existing does not link it into the AAR. |
| Form Focus integration | r27 uses prepared tensors, app-owned ROI/projection, stateless tracking, and flat results. Stock 1.3.0 does not contain `PreparedPoseSession`, `CpuPoseTensor`, or `FlatPoseResult`. Avoid replacing the application's pair for the experiment. |

Source entry points: [Java delegate](../mediapipe/tasks/java/com/google/mediapipe/tasks/core/Delegate.java), [Java serialization](../mediapipe/tasks/java/com/google/mediapipe/tasks/core/BaseOptionsUtils.java), [model graph](../mediapipe/tasks/cc/core/model_task_graph.cc), [NNAPI wrapper](../mediapipe/calculators/tensor/inference_calculator_cpu.cc), [interpreter runner](../mediapipe/calculators/tensor/inference_interpreter_delegate_runner.cc), [pose model propagation](../mediapipe/tasks/cc/vision/pose_landmarker/pose_landmarker_graph.cc), [cache propagation helper](../mediapipe/tasks/cc/vision/pose_landmarker/pose_gpu_options.h), [calculator BUILD](../mediapipe/calculators/tensor/BUILD), [current upstream forwarding](https://github.com/google-ai-edge/mediapipe/blob/master/mediapipe/tasks/cc/core/model_task_graph.cc).

The NNAPI route uses the CPU tensor path around inference. The current CPU runner copies input into interpreter storage and output back to MediaPipe tensors. NNAPI may perform additional driver/shared-memory transfers. Offloading model arithmetic does not offload video decoding, image preparation, ROI handling, filters, or biomechanical analysis, and does not imply zero-copy operation.

## Actual bundled model inventory

All six embedded models were parsed directly from the application's three `.task` assets using the pinned LiteRT schema and generated FlatBuffers Python bindings. The report retains full hashes, tensor indices/shapes/types, operator versions, and graph topology in [model_inventory.json](research/pose_nnapi_2026_12_09/model_inventory.json).

All model inputs and outputs are **FLOAT32**. Weights include **FLOAT16** storage and DEQUANTIZE operations; these are not INT8 models. No tensor has integer quantization scales. Shapes are static in these bundles. Full and Heavy contain byte-identical pose detector files. Lite's detector has the same shapes/operator counts but a different hash and is 32 bytes larger; do not treat the assets as identical.

| Embedded model | Bytes | Input | Outputs | Operators |
| --- | ---: | --- | --- | ---: |
| Detector in Lite | 2,959,078 | `[1,224,224,3]` | `[1,2254,12]`, `[1,2254,1]` | 291 |
| Detector in Full/Heavy | 2,959,046 | Same | Same | 291 |
| Lite landmarks | 2,818,390 | `[1,256,256,3]` | Shared landmark outputs below | 305 |
| Full landmarks | 6,438,874 | Same | Same | 332 |
| Heavy landmarks | 27,704,918 | Same | Same | 689 |

Landmark outputs, in model order: `[1,195]` landmark data, `[1,1]` pose presence, `[1,256,256,1]` segmentation, `[1,64,64,39]` heatmap, and `[1,117]` world landmarks. The graph converts the 39-point internal representation to the public 33-point pose. Disabling the public segmentation result does not itself remove the model's segmentation computation or output tensor.

| Operator | Detector | Lite landmarks | Full landmarks | Heavy landmarks |
| --- | ---: | ---: | ---: | ---: |
| CONV_2D | 45 | 54 | 58 | 116 |
| DEPTHWISE_CONV_2D | 28 | 34 | 38 | 82 |
| ADD | 15 | 25 | 28 | 73 |
| DEQUANTIZE | 144 | 176 | 192 | 396 |
| DENSIFY | 38 | 0 | 0 | 0 |
| PAD | 8 | 5 | 5 | 8 |
| RESHAPE | 6 | 3 | 3 | 3 |
| RESIZE_BILINEAR | 2 | 5 | 5 | 5 |
| DEPTH_TO_SPACE | 3 | 0 | 0 | 0 |
| CONCATENATION | 2 | 0 | 0 | 0 |
| MAX_POOL_2D | 0 | 2 | 2 | 5 |
| LOGISTIC | 0 | 1 | 1 | 1 |

NNAPI's source contains handling for these operator families; that does not establish support for their exact tensor types, options, or versions on a vendor driver. In particular, detector DEQUANTIZE is v3, landmark DEQUANTIZE is v2, and RESIZE_BILINEAR is v3. The detector has 38 sparse tensors. NNAPI includes constant densification handling, so DENSIFY must not automatically be classified as unsupported.

Two concrete restrictions in the pinned delegate make hardware testing essential:

1. The FP16 remapping path restores the graph and can return success with no delegation when driver-supported nodes differ from its proposed set. A successful delegate constructor or model invocation can therefore conceal CPU execution.
2. The sparse-weight support path has a whole-model restriction when a driver rejects operations. This requires separate detector verification. The attached Pixel passed that check with relaxed FP16; the minimal demo can use NNAPI for both models.

See the pinned [NNAPI delegate implementation](https://github.com/google-ai-edge/LiteRT/blob/v2.1.6/tflite/delegates/nnapi/nnapi_delegate.cc) around `GetOperationsSupportedByTargetNnApiDevices`, FP16 graph restoration, and `GetSupportedOpsWithFp16WeightRemapping`. The local cached implementation was inspected directly, including the sparse restriction near line 4857 and FP16 restoration near line 7039.

The Pixel experiment established complete single-partition NNAPI execution in the relaxed mode. Strict non-relaxed landmark runs rejected CPU fallback; Full diagnostics confirmed zero NNAPI delegation in that mode. Exact per-operation vendor rejection reasons and arena/driver allocations were not measured. The inventory records logical tensor sizes only. For example, Heavy's largest nonconstant intermediate is 6,489,600 bytes, while the sum of all nonconstant logical tensor sizes is 193,760,128 bytes. **That sum is not peak memory:** buffers have different lifetimes and can be reused, folded, or moved by the delegate.

The files contain no serialized signature definitions, but the pinned LiteRT loader synthesizes a default signature. Absence of a signature entry is not by itself a blocker for CompiledModel.

## Minimum implementation

The first deliverable should be an opt-in **Pose NNAPI Demo** APK with a separate application ID, one screen, one inference worker, one bundled exercise image, the existing Heavy asset, and experimental copies of the custom AAR pair. Run CPU and NNAPI sequentially on that same image and draw both poses. This is the minimum end-to-end manual proof; an image picker, video, Full/Lite selectors, production integration, and optimization can follow after this image works. Full should be the next accuracy comparison because its raw world-coordinate differences were larger.

```mermaid
flowchart LR
    A[Bundled exercise image] --> B[Existing MediaPipe preprocessing]
    B --> C[NNAPI pose detector and existing ROI processing]
    C --> D[NNAPI landmark model on selected driver]
    D --> E[Existing heatmap refinement and landmark projection]
    E --> F[33 point overlay and execution status]
```

The first screen should offer `Run CPU`, `Run NNAPI`, the image with two colored overlays, and the effective accelerator/precision status. Show initialization failure as an explicit failed experiment. Keep CPU as a separately selected reference. Do not silently change a requested NNAPI run into CPU and display it as successful acceleration.

### Step 1 Carry the completed hardware gate into the build

The command-line probe is implemented using the workspace-pinned **LiteRT 2.1.6 benchmark**, with scripts, model/input hashes, logs, profiles, and raw outputs in [the device experiment directory](research/pose_nnapi_2026_12_09/pixel9pro/README.md). No model conversion was needed. Apply the recorded `nnapi_refresh_tensor_after_growth.patch` through a new workspace third-party patch before rebuilding the demo AARs. It refreshes a source tensor pointer after `AddTensors`, which can reallocate the tensor array. Both non-relaxed and relaxed Full failed without it; the patched relaxed run passed. The separate benchmark-only YNNPACK-provider omission is not a production inference patch.

Enumerate NNAPI devices through `ANeuralNetworks_getDeviceCount`, `getDevice`, and the device name/type/version/feature-level APIs. Select a specific non-CPU driver by its returned name. Record GPU, accelerator, CPU, and unknown device types distinctly. Do not hard-code `google-edgetpu` or assume every non-CPU driver is an NPU.

For each model, capture the original execution plan, apply a fresh `StatefulNnApiDelegate`, allocate tensors, and run warm-up plus measured invocations. Use `disallow_nnapi_cpu=true`, explicit accelerator selection, `allow_fp16=false` initially, and no disk cache. Record NNAPI errors, delegated partitions, original nodes inside each partition, residual CPU nodes, and delegated convolution/depthwise-convolution counts. Count delegate nodes belonging to this specific delegate, not arbitrary `kTfLiteBuiltinDelegate` nodes; default XNNPACK is not evidence of NNAPI execution.

These four raw-model gates have been run on Pixel 9 Pro. Begin the app-process gate with Heavy and its detector. Synthetic inputs are acceptable for this initial compilation/coverage gate, not for accuracy or visual validation. Repeat the successful gate in the demo's app process because a shell probe alone does not validate application packaging and permissions.

**Advance only if the selected accelerator runs real landmark compute and returns finite outputs.** If only an NNAPI GPU accepts the model, label it as such; it does not demonstrate the requested NPU offload. If no usable accelerator is exposed, or the landmark graph delegates zero compute nodes, stop that device's NNAPI path. If a strict FP32 run fails, allow one explicitly labeled relaxed-FP16 trial and carry that precision into the comparisons. Keep the runtime change limited to the demonstrated pointer correction; do not begin quantization, retraining, or a delegate rewrite as part of this MVP.

### Step 2 Expose the existing delegate through Java

Modify these existing MediaPipe files:

- `tasks/java/com/google/mediapipe/tasks/core/Delegate.java`: append `NNAPI`, preserving existing entries.
- `BaseOptions.java`: add `NnapiOptions` with an accelerator name and explicit precision setting; validate that it matches `Delegate.NNAPI`.
- `BaseOptionsUtils.java`: serialize the choice to `Acceleration.nnapi`, not `litert.npu`.
- `calculators/tensor/inference_calculator.proto`: add the minimal precision/strict-diagnostics fields needed by the wrapper, using unused field numbers. Existing accelerator-name and cache fields already exist.

There is no need for a second TensorFlow Lite Java interpreter dependency in the demo. Inference stays inside the MediaPipe native graph. NNAPI uses the Android system runtime and installed vendor drivers; this route does not require bundling QNN or Google Tensor SDK libraries.

### Step 3 Preserve existing propagation and verify both model instances

Use the existing parent-to-detector-and-landmarks NNAPI propagation. Both models passed the device gate, so no hybrid-policy graph override is needed for the first APK. Independent backend selectors can wait. Use explicit XNNPACK with one thread for the separate CPU reference graph.

In `inference_calculator_cpu.cc`, make the relaxed precision choice explicit and set it to `true` for this Pixel experiment. The UI must identify relaxed FP16; non-relaxed landmark tests did not pass. Keep the exact accelerator name, disable NNAPI's reference CPU device, and start with sustained-speed preference. Burst mode and compilation caching can wait. Replace the no-op deleter with destruction of the actual `StatefulNnApiDelegate`; preserve interpreter-before-delegate teardown in the runner.

In `inference_interpreter_delegate_runner.cc`, collect the same partition evidence as the probe after delegate application/allocation. Require complete NNAPI compute coverage for both model instances in this first demo and propagate invocation errors. Expose a small per-instance diagnostic record to the demo through JNI: requested backend, selected driver/type, model role/hash, precision, NNAPI partition count, delegated compute count, residual CPU count, and successful invocation status. Do not use a process-global "last backend" value; detector and landmark runners are distinct instances.

A fully accelerated result must account for every executable compute operation after legitimate constant folding. Raw counts need not equal the serialized 332 or 689 nodes because DEQUANTIZE and other constant work can be folded. If partial execution is encountered, fail the first demo's strict gate and show the counts; support for mixed execution can wait. Driver selection plus partition evidence plus successful execution establishes vendor-driver offload; it does not measure physical NPU utilization or energy.

### Step 4 Package an isolated demo

Use the app repository's existing opt-in module pattern: include a proposed `:pose-nnapi-demo` only with `-PposeNnapiDemo=true`. Give it application ID `com.formfocus.pose.nnapidemo`, minSdk 31, ARM64 only, and its own `libs` directory. It should not depend on `:app`, use its database, initialize production services, or reuse its inference resource pools.

Extend `infra/tools/mediapipe/build_external_roi_aar.sh` with an explicit output-directory override for experimental builds. Its current fixed outputs overwrite `app/libs`; do not use those defaults for the demo. Rebuild **both** Java/core and vision/native artifacts because the change spans Java, protobuf, and JNI. Use the existing protobuf 3.25.5 overlay workflow. Record an experiment manifest with source revisions, artifact hashes, and model hashes; keep the production approval digest unchanged.

The existing build targets are `core:core_java`, `vision:poselandmarker_external_roi_java`, and `vision:libmediapipe_tasks_jni.so_copy` under `mediapipe/tasks/java/com/google/mediapipe/tasks`. Verify the final pair contains the new enum/options/generated proto classes and the modified native library. Retain the custom pair's protobuf and native-library compatibility instead of mixing stock 1.3.0 with r27.

### Step 5 Make the pose visible

One activity is sufficient. Bundle the exercise fixture used in this investigation, load its bitmap, create a normal `BitmapImageBuilder` MPImage, and call the standard synchronous PoseLandmarker image API with one pose. Use Heavy first, normal CPU image preprocessing, and let the MediaPipe graph perform detection, crop/rotation, heatmap refinement, and projection. Draw the resulting 33 landmarks over the image and show the driver/partition status beside it. Run CPU and NNAPI sequentially on the exact same bitmap; report normalized screen displacement, world-coordinate displacement in meters, and presence/visibility differences. Missing poses and nonfinite outputs are failures, not samples to discard.

**After the still-image APK is manually accepted**, add a local video picker using `MediaMetadataRetriever`, fixed increasing timestamps, and a single worker. Decode each sampled frame once and feed that same frame to CPU and NNAPI reference graphs sequentially. Display the overlays as frames complete. Use standard VIDEO mode with internal tracking for this demo; leave app tensor input, borrowed inputs, flat results, and stateless tracking off. Disable smoothing for the initial numerical comparison. Handle rotation consistently and keep segmentation output disabled.

This sampled-frame reader demonstrates end-to-end behavior but is not a real-time decoder or a Form Focus throughput benchmark. Record decoding time separately from the blocking pose call and output readback. Two reference graphs have separate tracking state, so end-to-end output drift can include different ROI trajectories; raw-model parity must use identical preprocessed tensors and ROI if investigated further.

Own creation, inference, and close on one worker. Release MPImages, bitmaps, retriever, graphs, and executor on completion/cancellation; close partially initialized resources on error. Display contextual failures and provide retry/CPU selection. The demo needs clear teardown and honest failures immediately; production recovery policies and optimization come after the experiment works.

### Step 6 Run the manual acceptance sequence

After implementing the proposed opt-in module, the launch command will be:

```bash
./gradlew -PposeNnapiDemo=true :pose-nnapi-demo:installDebug
adb shell am start -n com.formfocus.pose.nnapidemo/.MainActivity
```

These are proposed commands, not commands supported by the current checkout.

1. Connect the tested Pixel 9 Pro and verify its OS/driver still matches the recorded inventory.
2. Run CPU and NNAPI Heavy on the bundled image. Require finite, plausible 33-point overlays and successful complete NNAPI delegation in both model instances.
3. Inspect screen-space and world-coordinate differences; retain failures and missing poses. Do not infer accuracy from an attractive overlay.
4. Close and reopen the activity, and exercise an unavailable driver. It must report a clear error and permit a separately requested CPU run.
5. After that first manual acceptance, add Full/Lite and an image picker, then a short video. Repeat successful cases on Pixel 6 Pro when available.

For the first image demo, retain initialization time, each inference duration, success, coverage, and maximum/median numerical differences. When video is added, use a declared small warm-up and frame count, such as 5 warm-ups and 100 measured frames, and report median/P95. These are smoke measurements; matched sequential runs and a sampled decoder do not establish concurrent throughput, sustained thermal performance, or energy savings.

Completion of the first implementation means: a separate installable APK, Heavy visibly producing a plausible pose on the bundled image through verified NNAPI detector and landmark instances, a small copyable diagnostic record, a CPU comparison, and clear failure behavior. Video is the next increment. A visual overlay alone is not completion. Passing this stage authorizes a decision about further work, not a claim that biomechanical measurements are validated. No arbitrary landmark-error tolerance is substituted for the empirical tolerances requested in the brief.

## Native LiteRT NPU follow-up

If G5/G6 or a documented supported Qualcomm/MediaTek phone is available, use a separate CompiledModel probe on the extracted landmark model. Match compiler, vendor dispatch/runtime, OS, and LiteRT versions; the current Tensor SDK release notes list their compatibility. Tensor requires AOT compilation. Qualcomm and MediaTek support AOT and on-device compilation. [Tensor version matrix](https://developers.google.com/edge/tensor-sdk/release-notes).

CompiledModel handles model compilation/partitioning and execution; vendor compiler plugins prepare supported regions and dispatch libraries invoke the vendor runtime. Reuse TensorBuffers, record actual hardware coverage, and include output synchronization/readback in timing. The local runner already has host/AHardwareBuffer and other buffer handling plus asynchronous fence integration, but supported buffers can still require copies. Do not infer zero-copy interoperability from the API alone. Keep the first probe synchronous and use explicit CPU comparison rather than silent fallback.

For graph integration after that probe passes: restore `kLitert` forwarding, link the LiteRT calculator explicitly, reconcile the current runner with the pinned LiteRT headers, package the matching dispatch/runtime libraries, and provide the appropriate compiled landmark artifact. Start with CPU detection again. Preserve task metadata and tensor order when repackaging compiled models. Vendor redistribution terms and ABI/version compatibility need review before bundling their libraries; they are not required by the NNAPI demo.

Do not add LiteRT 2.4.x Java dependencies to the existing app and expect pose JNI to use them. Native MediaPipe currently compiles against 2.1.6; compatibility of the dormant LiteRT runner and its dependencies must be confirmed by building that target. A separate probe avoids forcing a runtime migration before demonstrating model compatibility.

## Work after the demonstration

Only after the manual result is convincing, connect the selected backend to `PoseDetectorOptionsCache`, `MediaPipeLandmarkerFactory`, the adapter/runtime, and the manager's drained reload/lifecycle path. Audit CPU/GPU-only branches before introducing NNAPI into prepared tensor inputs. Retain app-owned ROI, source projection, smoothing, and analysis. Measure the existing 30 FPS and 60 FPS Form Focus paths before calling that integration stable.

The remaining R&D phases then cover matched raw tensor and ROI comparisons; landmark/world/joint-angle/rep metrics; concurrent EfficientDet and pose throughput; CPU time; native/Java memory; and 5/15/30-minute thermal and energy runs. Energy per completed frame/video requires actual power evidence; instantaneous battery readings or lower CPU load are not substitutes. Caching, burst execution, relaxed FP16, per-model backend selection, and AUTO policies should each be evaluated against the verified baseline.

The supplied targets of 25% lower CPU utilization, 20% lower energy per frame, and 20% better concurrency remain research targets. None has been established by this investigation.

## Reproducing the static inspection

[inspect_pose_models.py](research/pose_nnapi_2026_12_09/inspect_pose_models.py) only reads task assets and writes an inventory. Generate its `schema_generated.py` from the pinned LiteRT schema using the existing FlatBuffers compiler:

```bash
flatc --python --gen-onefile -o /tmp/pose-nnapi-schema \
  /path/to/pinned/litert/tflite/converter/schema/schema.fbs
PYTHONPATH=/tmp/pose-nnapi-schema:/path/to/flatbuffers/python \
  python3 docs/research/pose_nnapi_2026_12_09/inspect_pose_models.py \
  /home/michaeljohnson/StudioProjects/PoseDetectionApp/app/src/main/assets \
  /tmp/model_inventory.json
```

The `/path/to` entries denote the existing Bazel external repositories. The actual run used cached LiteRT 2.1.6 and FlatBuffers 25.9.23, with no installed TensorFlow runtime and no model execution.
