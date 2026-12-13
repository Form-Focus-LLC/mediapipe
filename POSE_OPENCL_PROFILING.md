# Profiling the OpenCL pose delegate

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
remain outside the recording. Set FF_POSE_OPENCL_OUTPUTS to 1 to bind five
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
the ordinary CL execution loop with five synchronous reads and disable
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
