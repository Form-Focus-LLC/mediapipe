---
layout: forward
target: https://developers.google.com/mediapipe
title: Home
nav_order: 1
---

----

## Form Focus Android binary fork

This repository contains the committed source used to build the Form Focus
custom Android MediaPipe core and vision binaries. The maintained implementation
is on the `FORM-FOCUS-MASTER` branch. This summary is limited to source, tests,
build targets, and technical notes visible in this repository.

### Android shared pose input

ARM64 tracked NNAPI crops use two hardware buffer registrations per
prepared session. Each submission claims one slot, consumes its native
fence or uses a completed producer wait, and restores the interpreter
binding before acknowledgement. Only a successful invocation can move
a slot back to idle. Keep the registrations through graph drain and GL
cleanup. Acquisition and CPU-packed frames use ordinary interpreter input.
The profiling build at 0be56c9e6 retains the experimental timing markers.

Interpreter runners cache model input and output positions at construction
after feedback setup. Tensor views, handles and allocations remain scoped
to the invocation. Never persist a borrowed tensor pointer in those lists.

### Pose GPU runner policy

Before JNI, `PoseLandmarkerOptions` writes the GPU policy into the graph
protobuf. For both pose models, `PoseSubtaskAcceleration` also supplies
missing fields for native callers. The policy uses `SUSTAINED_SPEED` and
`allow_precision_loss=true`. The advanced runner maps the latter to
`MIN_LATENCY`. These match the existing proto defaults.
Explicit caller settings take precedence. Both values participate
in cache identity for AUTO, OpenCL and OpenGL. This policy is independent
of texture import and does not guarantee a particular arithmetic precision.

### Mask-free pose inference on Android

With mask output disabled, the pose graph keeps landmarks, presence, the
refinement heatmap and world landmarks. It removes operators that feed only
the mask. Every backend uses the same dependency walk. The person detector
is unchanged.

* The advanced OpenGL and OpenCL calculator prunes during GPU compilation
  with temporary storage. Its existing unsupported-layout fallback keeps
  the mask internal.
* CPU, XNNPACK, NNAPI, LiteRT and the remaining runners get a four-output
  model before interpreter creation. A graph-owned resource keeps the
  weights valid across invocations. This retains an additional model buffer
  per graph. The heatmap is now output 2 and must never be skipped.
  Unsupported layouts fail at initialization to avoid running an unpruned
  model or silently binding the wrong tensors.
* The original model remains available for explicit segmentation requests
  and the NNAPI diagnostic control with output pruning disabled. The app
  enables pruning on both cached and uncached attempts.
* Compiled landmark caches have a separate `_pose4_v1` identity. The
  accelerator, strict delegation checks and zero-copy input policy survive
  the change. No pruning or cache-key computation runs per frame.

The Android AARs use the owner's current EGL pair when available.
The driver can decline sharing. No OpenCL benchmark switches, custom timing
probes or Android LiteRT ATrace profiler remain in this build. The experiments
are archived in `POSE_OPENCL_PROFILING.md` at revision dc13c83a6.

After an Android Bazel build in a checkout named mediapipe, run the host
parity test with g++, ffmpeg, numpy and ai-edge-litert (tested with 2.4.1).
Use a video at least six seconds long.

```sh
python3 mediapipe/calculators/tensor/pose_only_model_test.py \
  ../PoseDetectionApp/app/src/main/assets /path/to/clip.mp4
```

The test checks shapes, operator removal, output order and exact CPU and XNNPACK values
for the three Android assets. GPU playback validation is separate.

### Binary-facing changes

* `PoseLandmarker` accepts app-prepared CPU tensors and OpenGL shader-storage
  buffers in video mode, alongside image and texture inputs.
* `PreparedPoseSession` provides two reusable CPU or GPU input slots with
  explicit acquire, submit, abandon, poison, and teardown lifetimes across the
  Java and JNI boundary.
* Single-pose video results can be written into a caller-provided flat float
  array containing pose state, detector telemetry, normalized landmarks, world
  landmarks, auxiliary landmarks, and an optional native rectangle.
* Pose graph options expose app tensor input, app-owned projection, external
  crop handling, reset control, and a stateless tracked-landmark path while
  retaining the full-frame acquisition path.
* GPU texture packet creation supports explicit producer synchronization and
  release callbacks. The graph-side GL support includes synchronization tests.
* Tensor storage can be reused through the added tensor buffer pool. The
  XNNPACK and interpreter-delegate paths include thread-count propagation,
  allocation reuse, and cache-handling changes.
* The OpenCV image-to-tensor converter and pose tensor calculators include
  source-visible crop, warp, tensor, and detection-path changes with focused
  tests.
* Java, JNI, calculator, graph, tensor-pool, GPU synchronization, and pose-video
  tests cover the custom interfaces and their ownership rules.

The exact maintained delta can be reviewed with
`git diff master...FORM-FOCUS-MASTER`. Design and evidence notes are in
[`docs/gpu_texture_producer_sync_2026_09_15.md`](docs/gpu_texture_producer_sync_2026_09_15.md),
[`docs/adaptive_family_state_handoff_2026_09_26.md`](docs/adaptive_family_state_handoff_2026_09_26.md),
and
[`docs/mediapipe_android_boundary_optimization_opportunities_2026_11_22.md`](docs/mediapipe_android_boundary_optimization_opportunities_2026_11_22.md).

**Attention:** *We have moved to
[https://developers.google.com/mediapipe](https://developers.google.com/mediapipe)
as the primary developer documentation site for MediaPipe as of April 3, 2023.*

![MediaPipe](https://developers.google.com/static/mediapipe/images/home/hero_01_1920.png)

**Attention**: MediaPipe Solutions Preview is an early release. [Learn
more](https://developers.google.com/mediapipe/solutions/about#notice).

**On-device machine learning for everyone**

Delight your customers with innovative machine learning features. MediaPipe
contains everything that you need to customize and deploy to mobile (Android,
iOS), web, desktop, edge devices, and IoT, effortlessly.

*   [See demos](https://goo.gle/mediapipe-studio)
*   [Learn more](https://developers.google.com/mediapipe/solutions)

## Get started

You can get started with MediaPipe Solutions by by checking out any of the
developer guides for
[vision](https://developers.google.com/mediapipe/solutions/vision/object_detector),
[text](https://developers.google.com/mediapipe/solutions/text/text_classifier),
and
[audio](https://developers.google.com/mediapipe/solutions/audio/audio_classifier)
tasks. If you need help setting up a development environment for use with
MediaPipe Tasks, check out the setup guides for
[Android](https://developers.google.com/mediapipe/solutions/setup_android), [web
apps](https://developers.google.com/mediapipe/solutions/setup_web), and
[Python](https://developers.google.com/mediapipe/solutions/setup_python).

## Solutions

MediaPipe Solutions provides a suite of libraries and tools for you to quickly
apply artificial intelligence (AI) and machine learning (ML) techniques in your
applications. You can plug these solutions into your applications immediately,
customize them to your needs, and use them across multiple development
platforms. MediaPipe Solutions is part of the MediaPipe [open source
project](https://github.com/google/mediapipe), so you can further customize the
solutions code to meet your application needs.

These libraries and resources provide the core functionality for each MediaPipe
Solution:

*   **MediaPipe Tasks**: Cross-platform APIs and libraries for deploying
    solutions. [Learn
    more](https://developers.google.com/mediapipe/solutions/tasks).
*   **MediaPipe models**: Pre-trained, ready-to-run models for use with each
    solution.

These tools let you customize and evaluate solutions:

*   **MediaPipe Model Maker**: Customize models for solutions with your data.
    [Learn more](https://developers.google.com/mediapipe/solutions/model_maker).
*   **MediaPipe Studio**: Visualize, evaluate, and benchmark solutions in your
    browser. [Learn
    more](https://developers.google.com/mediapipe/solutions/studio).

### Legacy solutions

We have ended support for [these MediaPipe Legacy Solutions](https://developers.google.com/mediapipe/solutions/guide#legacy)
as of March 1, 2023. All other MediaPipe Legacy Solutions will be upgraded to
a new MediaPipe Solution. See the [Solutions guide](https://developers.google.com/mediapipe/solutions/guide#legacy)
for details. The [code repository](https://github.com/google/mediapipe/tree/master/mediapipe)
and prebuilt binaries for all MediaPipe Legacy Solutions will continue to be
provided on an as-is basis.

For more on the legacy solutions, see the [documentation](https://github.com/google/mediapipe/tree/master/docs/solutions).

## Framework

To start using MediaPipe Framework, [install MediaPipe
Framework](https://developers.google.com/mediapipe/framework/getting_started/install)
and start building example applications in C++, Android, and iOS.

[MediaPipe Framework](https://developers.google.com/mediapipe/framework) is the
low-level component used to build efficient on-device machine learning
pipelines, similar to the premade MediaPipe Solutions.

Before using MediaPipe Framework, familiarize yourself with the following key
[Framework
concepts](https://developers.google.com/mediapipe/framework/framework_concepts/overview.md):

*   [Packets](https://developers.google.com/mediapipe/framework/framework_concepts/packets.md)
*   [Graphs](https://developers.google.com/mediapipe/framework/framework_concepts/graphs.md)
*   [Calculators](https://developers.google.com/mediapipe/framework/framework_concepts/calculators.md)

## Community

*   [Slack community](https://mediapipe.page.link/joinslack) for MediaPipe
    users.
*   [Discuss](https://groups.google.com/forum/#!forum/mediapipe) - General
    community discussion around MediaPipe.
*   [Awesome MediaPipe](https://mediapipe.page.link/awesome-mediapipe) - A
    curated list of awesome MediaPipe related frameworks, libraries and
    software.

## Contributing

We welcome contributions. Please follow these
[guidelines](https://github.com/google/mediapipe/blob/master/CONTRIBUTING.md).

We use GitHub issues for tracking requests and bugs. Please post questions to
the MediaPipe Stack Overflow with a `mediapipe` tag.

## Privacy Notice

Last modified: June 5, 2026

When you use MediaPipe Tasks, processing of the input data (e.g. images, video,
text) takes place on device, and MediaPipe does not send that input data to
Google servers. As a result, you can use our MediaPipe Tasks APIs for
processing data that should not leave the device.

MediaPipe Tasks APIs send metrics about the performance and utilization of the
APIs in your app to Google. Google uses this metrics data to measure
performance, usage, debug, maintain and improve the MediaPipe Tasks, as further
described in our [Privacy Policy](https://policies.google.com/privacy).

**You are responsible for obtaining informed consent from your app users about
Google's processing of MediaPipe metrics data as required by applicable law.**

## Resources

### Publications

*   [Bringing artworks to life with AR](https://developers.googleblog.com/2021/07/bringing-artworks-to-life-with-ar.html)
    in Google Developers Blog
*   [Prosthesis control via Mirru App using MediaPipe hand tracking](https://developers.googleblog.com/2021/05/control-your-mirru-prosthesis-with-mediapipe-hand-tracking.html)
    in Google Developers Blog
*   [SignAll SDK: Sign language interface using MediaPipe is now available for
    developers](https://developers.googleblog.com/2021/04/signall-sdk-sign-language-interface-using-mediapipe-now-available.html)
    in Google Developers Blog
*   [MediaPipe Holistic - Simultaneous Face, Hand and Pose Prediction, on
    Device](https://ai.googleblog.com/2020/12/mediapipe-holistic-simultaneous-face.html)
    in Google AI Blog
*   [Background Features in Google Meet, Powered by Web ML](https://ai.googleblog.com/2020/10/background-features-in-google-meet.html)
    in Google AI Blog
*   [MediaPipe 3D Face Transform](https://developers.googleblog.com/2020/09/mediapipe-3d-face-transform.html)
    in Google Developers Blog
*   [Instant Motion Tracking With MediaPipe](https://developers.googleblog.com/2020/08/instant-motion-tracking-with-mediapipe.html)
    in Google Developers Blog
*   [BlazePose - On-device Real-time Body Pose Tracking](https://ai.googleblog.com/2020/08/on-device-real-time-body-pose-tracking.html)
    in Google AI Blog
*   [MediaPipe Iris: Real-time Eye Tracking and Depth Estimation](https://ai.googleblog.com/2020/08/mediapipe-iris-real-time-iris-tracking.html)
    in Google AI Blog
*   [MediaPipe KNIFT: Template-based feature matching](https://developers.googleblog.com/2020/04/mediapipe-knift-template-based-feature-matching.html)
    in Google Developers Blog
*   [Alfred Camera: Smart camera features using MediaPipe](https://developers.googleblog.com/2020/03/alfred-camera-smart-camera-features-using-mediapipe.html)
    in Google Developers Blog
*   [Real-Time 3D Object Detection on Mobile Devices with MediaPipe](https://ai.googleblog.com/2020/03/real-time-3d-object-detection-on-mobile.html)
    in Google AI Blog
*   [AutoFlip: An Open Source Framework for Intelligent Video Reframing](https://ai.googleblog.com/2020/02/autoflip-open-source-framework-for.html)
    in Google AI Blog
*   [MediaPipe on the Web](https://developers.googleblog.com/2020/01/mediapipe-on-web.html)
    in Google Developers Blog
*   [Object Detection and Tracking using MediaPipe](https://developers.googleblog.com/2019/12/object-detection-and-tracking-using-mediapipe.html)
    in Google Developers Blog
*   [On-Device, Real-Time Hand Tracking with MediaPipe](https://ai.googleblog.com/2019/08/on-device-real-time-hand-tracking-with.html)
    in Google AI Blog
*   [MediaPipe: A Framework for Building Perception Pipelines](https://arxiv.org/abs/1906.08172)

### Videos

*   [YouTube Channel](https://www.youtube.com/c/MediaPipe)
