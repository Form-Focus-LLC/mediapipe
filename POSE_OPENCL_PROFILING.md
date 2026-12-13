# Archived OpenCL pose experiments

These instructions apply only to revision dc13c83a6. The current Android
AARs have no experimental tracing or input controls. See README.md for
the pose-only model and its parity test.

This branch is an Android arm64 experiment based on perf/gpu-npu-native-fence
(cd6984a01). Build the paired AARs with the Android project's
infra/tools/mediapipe/build_external_roi_aar.sh, with MEDIAPIPE_DIR set to
this checkout. Use --output-dir outside the app's shipping dependencies.

## Inputs and controls

Use the pose-only profiling harness, a fresh process per playback and
the explicit OpenCL delegate. Select the input before graph creation.
Each worker has its own GL context, prepared session and inference runner.
Direct RGBA is selected in the Android app. The texture control and both
hardware-buffer experiments use the same Android texture input.

| FF_POSE_OPENCL_INPUT | Prepared GPU slot | Before the CL layout conversion |
| --- | --- | --- |
| unset or mapped | Existing SSBO | LiteRT GL map and CL write |
| import | External hardware buffer | Poll the native fence with a 100 ms timeout |
| semaphore | External hardware buffer | Import the sync fd and enqueue a CL semaphore wait |

Set FF_POSE_OPENCL_REPLAY to 1 to try recording the landmark model kernels
once per inference context. Inputs and outputs change between calls and
remain outside the recording. Set FF_POSE_OPENCL_OUTPUTS to 1 to bind the materialized
CPU output views and drain the reads together. Unset these variables for
the ordinary enqueue and read paths. Each switch is for the isolated Heavy
pose model run. Keep them unset for acquisition-only and unrelated graphs.

## Implementation

* mediapipe/framework/port/pose_import.h holds per-slot storage, fence
  ownership and the scoped binding on the inference thread.
* mediapipe/java/com/google/mediapipe/framework/jni/packet_creator_jni.cc
  creates the GL allocation in the graph share group and exports the
  producer fence after the app's compute shader and memory barrier.
* mediapipe/calculators/tensor/inference_calculator_gl_advanced.cc scopes
  the binding to the exact input tensor during Invoke. A GL name alone
  cannot identify a slot across independent contexts.
* third_party/litert_pose_opencl.diff patches the LiteRT dependency via
  WORKSPACE. TwoStepTensorTie imports each slot once per converter and
  sends it directly into the existing BHWC converter. CL retains its own
  reference to the buffer. Plain RGBA and acquisition keep their converters.
* mediapipe/util/tflite/tflite_gpu_runner.{h,cc} selects CPU output views
  for the optional grouped read experiment. A completed read or queue
  drain must precede release of those views.

Compare MP.clMapIn and MP.clWrite with MP.clReady or MP.clAsync. The
semaphore scope includes create, enqueue and release child slices. Match
MP.submit and MP.runner using their tensor counters within one synchronous
graph call. Record CPU running, runnable and sleeping time on the actual
runner thread. Check the sampled frame through ordered post-processing.
Faster submission can simply leave a longer wait for outputs.

## Limits

Keep this out of shipping builds. Selection is explicit for profiling.
The experimental routes assume supported extensions and a single caller
per leased session. The foreign packet holds the input through synchronous
inference. Never recycle it while CL can still read it. An invalid fence,
an interrupted graph or a failed drain invalidates that run. Tear down the
test process before starting another trial. Production recovery, device
qualification and cross-model validation are outside this experiment.


## Queue timing control

Set FF_POSE_OPENCL_EVENTS=1 before creating any graph in a fresh test
process. The regular in-order CL queue then enables profiling. Every
synchronous buffer read requests a completion event. After that same
blocking call returns, MP.queueNs, MP.pendingNs and MP.transferNs give
the queued-to-submit, submit-to-start and execution intervals on the
device clock. MP.outputBytes identifies the read size. Reject missing
events and MP.invalidClock. No additional model execution or GPU wait
is issued. Keep the switch identical for both sides of a comparison.
The events do not identify which earlier graph or kernel delayed a read.

## Live kernel timing

Run one mode per fresh instrumentation process. Set
`FF_POSE_OPENCL_EVENTS=1` in all runs for comparable blocking read clocks.
Set `FF_POSE_OPENCL_KERNELS` to `full` for all model dispatches or `edges`
for just the first and last. Leave it unset or use `off` for read clocks
only. Both sampling modes include input and output layout kernels. Use
the ordinary CL execution loop with synchronous reads and disable
the TFLite profiler, command replay and grouped output experiments.

The Android calculator calls `TFLiteGPURunner::Invoke`, which delegates to
`runner_->Run()`. The profiling changes are applied to the LiteRT sources
by `third_party/litert_pose_opencl.diff`. Paths below are relative to
`tflite/delegates/gpu/cl` in the external LiteRT repository.

* `api.cc` arms the recorder for one out of eight calls on each eligible
  runner. The scope also covers input and output conversions.
* `inference_context.cc` sets the index and name from each CL node in
  `InferenceContext::AddToQueue`. These are compiled operations and may
  include multiple fused model layers.
* `cl_command_queue.h` and `cl_command_queue.cc` capture events on the actual
  clEnqueueNDRangeKernel calls. A runner preallocates 512 slots once.
  Only the active thread and its own CL queue can supply samples. Return
  paths release event references even when the graph fails. The normal
  blocking reads provide completion. There is no second model execution,
  additional clFinish or per-dispatch wait.

`K/phase/index/queued/submitted/start/end/name` is metadata in an Android
trace section. Phase I or O denotes a layout conversion, M a model node,
and R a blocking read. Index is the zero-based model position for M and
the associated read index for O or R. Labels are truncated to 32 bytes.
The four timestamps are device nanoseconds. The host timestamp identifies
the containing Invoke. The host section duration does not measure GPU work.
Do not subtract host and device clock values. Collect the intervals on the
same device clock and intersect kernel start-to-end with read queued-to-submit.
Use unions to avoid double counting. Gaps cannot establish device idleness.

Reject missing read clocks, MP.invalidClock, MP.invalidKernelTrace,
incomplete model indices, trace loss or a mismatch with MP.expectedKernels.
MP.kernelExport times the post-read query and release loop. Event collection
can change scheduling and driver behavior. Compare sampled and unsampled
calls with the same binary before interpreting short intervals.

## Mali flush interval control

For the 214-dispatch Heavy landmark model only, set
`FF_POSE_OPENCL_FLUSH` before graph initialization. The default keeps
LiteRT's Mali policy. The test runner uses `24` for that control, `48`
for a longer interval and `end` to omit the intermediate flushes. All
variants keep LiteRT's final flush, original queue and output dependencies.
They apply only when the device originally requested a periodic flush
every 24 operations. The init markers are MP.flush24, MP.flush48 and
MP.flushEnd. Confirm the model's actual device submission groups using
the event timestamps. The driver may also submit commands on its own.

Use one signed build for all interval comparisons. Compare device-clock
gaps on sampled calls and host latency on other calls. Check ordered
post entry. A shorter kernel span can move time ahead of the first kernel
or into the output conversion. Keep the override confined to the isolated profiling process.

## Explicit GPU policy and unused segmentation

The Android pose task writes allow_precision_loss=true and
usage=SUSTAINED_SPEED into the GPU proto before graph serialization. The
native pose graph supplies the same policy for missing fields, then derives
the per-model cache token. MP.explicitSustainedLatency covers runner setup
when both fields are present and map to MIN_LATENCY and SUSTAINED_SPEED.
It describes the requested policy, not a measurement of FP16 execution.

For pose landmarks without an output mask, the Android advanced GPU
calculator keeps output 2 in the delegate. OpenCL keeps its original
definition so the internal tensor needs no conversion or readback.
OpenGL owns a buffer in the backend's native layout. Both keep all five
model outputs and bind only slots 0, 1, 3 and 4 externally. The compact
MediaPipe vector contains landmarks, presence, heatmap and world landmarks.
It uses the same split as the existing interpreter path. Never compact the
indices used to bind the original model. Segmentation computation remains
in the model, so the serialized model and its cache identity are unchanged.

MP.internalOutput marks a runner with internal-only outputs. To compare
against five external outputs, set FF_POSE_GPU_KEEP_MASK=1 before graph
construction in a fresh profiling process. When a mask is requested all
five outputs remain external regardless of that switch. Acquisition's
detector model is unaffected. Do not toggle environment settings while
other graphs are being constructed.

For ungrouped Heavy landmark inference on the Pixel without GL sharing,
expect four reads of 780, 4, 638976 and 468 bytes in compact order. The
control also reads 262144 bytes at position 2. The four-read path has
five layout conversions including the input. The read and output labels
use compact indices. The full kernel count still includes the mask branch.

To verify the policy, serialize TaskInfo.generateGraphConfig and reparse it
with the pose extension registered. Check both hasUsage and
hasAllowPrecisionLoss, as well as the two values, across all three backend
choices with and without cache paths. Getter values alone cannot distinguish
an omitted field. On the device, check MP.explicitSustainedLatency for each
model on each owner. Check MP.internalOutput only for landmark runners
when mask export is omitted.

## Standard OpenCL setup on Android

During runner initialization, pass the current owner's EGL display and
context together when both are valid. Keep the explicit import and semaphore
landmark paths on the AHardwareBuffer converter so it can consume the fence.
If a driver advertises sharing and setup fails, retry once without EGL
before propagating the failure to the existing backend policy.

On the Pixel 6 Pro, an OpenCL LIVE_STREAM still with the standard input
path recorded MP.eglSet, MP.sharingUnavailable and MP.explicitSustainedLatency
for both models. Passing valid handles does not enable sharing on this
driver. Test on hardware advertising sharing before drawing conclusions
about interoperability or latency. When building the matching Android core,
include AndroidPacketGetter.getBitmap(Packet) for the returned image.
