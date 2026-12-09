Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 163.454, 163.454, 97.994%, 97.994%, 14284, 1, ModifyGraphWithDelegate/0
AllocateTensors, 3.346, 3.346, 2.006%, 100%, 6588, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 163.454, 163.454, 97.994%, 97.994%, 14284, 1, ModifyGraphWithDelegate/0
AllocateTensors, 3.346, 3.346, 2.006%, 100%, 6588, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 163.454, 97.994%, 97.994%, 14284, 1
AllocateTensors, 1, 3.346, 2.006%, 100%, 6588, 1

Timings (microseconds): count=1 curr=166800
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NCHW, F32) Conv2D HWC2CHW, 0.401, 0.3692, 3.49963%, 3.49963%, 0, 1, Delegate/Convolution (NCHW	 F32) Conv2D HWC2CHW:0
Convolution (NCHW, F32) DWConv, 0.16, 0.15405, 1.46023%, 4.95986%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:1
Convolution (NCHW, F32) SPMM, 0.095, 0.0961, 0.910926%, 5.87078%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:2
Convolution (NCHW, F32) SPMM, 0.212, 0.20755, 1.96735%, 7.83814%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:3
Convolution (NCHW, F32) DWConv, 0.13, 0.12595, 1.19387%, 9.03201%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:4
Convolution (NCHW, F32) SPMM, 0.088, 0.08735, 0.827986%, 9.86%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:5
Convolution (NCHW, F32) SPMM, 0.159, 0.15355, 1.45549%, 11.3155%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:6
Convolution (NCHW, F32) DWConv, 0.239, 0.2371, 2.24746%, 13.5629%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:7
Convolution (NCHW, F32) SPMM, 0.206, 0.20325, 1.9266%, 15.4895%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:8
Add (ND), 0.01, 0.01135, 0.107586%, 15.5971%, 0, 1, Delegate/Add (ND):9
Convolution (NCHW, F32) SPMM, 0.163, 0.1579, 1.49673%, 17.0939%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:10
Convolution (NCHW, F32) DWConv, 0.218, 0.20755, 1.96735%, 19.0612%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:11
Convolution (NCHW, F32) SPMM, 0.074, 0.07965, 0.754998%, 19.8162%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:12
Convolution (NCHW, F32) SPMM, 0.109, 0.1028, 0.974435%, 20.7906%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:13
Convolution (NCHW, F32) DWConv, 0.228, 0.22035, 2.08868%, 22.8793%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:14
Convolution (NCHW, F32) SPMM, 0.138, 0.1377, 1.30525%, 24.1846%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:15
Add (ND), 0.003, 0.00325, 0.0308066%, 24.2154%, 0, 1, Delegate/Add (ND):16
Convolution (NCHW, F32) SPMM, 0.108, 0.1024, 0.970644%, 25.186%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:17
Convolution (NCHW, F32) DWConv, 0.04, 0.0206, 0.195266%, 25.3813%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:18
Convolution (NCHW, F32) SPMM, 0.044, 0.0426, 0.403803%, 25.7851%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:19
Convolution (NCHW, F32) DWConv, 0.036, 0.03505, 0.332237%, 26.1173%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:20
Convolution (NCHW, F32) SPMM, 0.058, 0.05665, 0.536982%, 26.6543%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:21
Convolution (NCHW, F32) SPMM, 0.114, 0.11155, 1.05738%, 27.7117%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:22
Convolution (NCHW, F32) DWConv, 0.062, 0.0613, 0.581059%, 28.2927%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:23
Convolution (NCHW, F32) SPMM, 0.143, 0.13655, 1.29435%, 29.5871%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:24
Add (ND), 0.004, 0.00315, 0.0298587%, 29.617%, 0, 1, Delegate/Add (ND):25
Convolution (NCHW, F32) SPMM, 0.113, 0.11005, 1.04316%, 30.6601%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:26
Convolution (NCHW, F32) DWConv, 0.062, 0.0596, 0.564945%, 31.2251%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:27
Convolution (NCHW, F32) SPMM, 0.144, 0.13675, 1.29625%, 32.5213%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:28
Add (ND), 0.006, 0.00335, 0.0317545%, 32.5531%, 0, 1, Delegate/Add (ND):29
Convolution (NCHW, F32) SPMM, 0.115, 0.10805, 1.0242%, 33.5773%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:30
Convolution (NCHW, F32) DWConv, 0.24, 0.1539, 1.45881%, 35.0361%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:31
Convolution (NCHW, F32) SPMM, 0.221, 0.19105, 1.81095%, 36.847%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:32
Convolution (NCHW, F32) SPMM, 0.218, 0.2178, 2.06451%, 38.9115%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:33
Convolution (NCHW, F32) DWConv, 0.213, 0.2195, 2.08063%, 40.9922%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:34
Convolution (NCHW, F32) SPMM, 0.31, 0.29965, 2.84037%, 43.8325%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:35
Add (ND), 0.002, 0.00665, 0.063035%, 43.8956%, 0, 1, Delegate/Add (ND):36
Convolution (NCHW, F32) SPMM, 0.221, 0.2152, 2.03987%, 45.9354%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:37
Convolution (NCHW, F32) DWConv, 0.238, 0.21625, 2.04982%, 47.9853%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:38
Convolution (NCHW, F32) SPMM, 0.306, 0.29555, 2.8015%, 50.7868%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:39
Add (ND), 0.005, 0.0053, 0.0502384%, 50.837%, 0, 1, Delegate/Add (ND):40
Convolution (NCHW, F32) SPMM, 0.241, 0.2207, 2.092%, 52.929%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:41
Convolution (NCHW, F32) DWConv, 0.035, 0.01785, 0.169199%, 53.0982%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:42
Convolution (NCHW, F32) SPMM, 0.065, 0.0635, 0.601913%, 53.7001%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:43
Convolution (NCHW, F32) DWConv, 0.084, 0.08015, 0.759737%, 54.4598%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:44
Convolution (NCHW, F32) SPMM, 0.185, 0.1783, 1.6901%, 56.1499%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:45
Convolution (NCHW, F32) SPMM, 0.245, 0.23745, 2.25077%, 58.4007%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:46
Convolution (NCHW, F32) DWConv, 0.119, 0.09695, 0.918983%, 59.3197%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:47
Convolution (NCHW, F32) SPMM, 0.365, 0.34965, 3.31431%, 62.634%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:48
Add (ND), 0.001, 0.00235, 0.0222755%, 62.6563%, 0, 1, Delegate/Add (ND):49
Convolution (NCHW, F32) SPMM, 0.244, 0.24665, 2.33798%, 64.9943%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:50
Convolution (NCHW, F32) DWConv, 0.096, 0.09345, 0.885807%, 65.8801%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:51
Convolution (NCHW, F32) SPMM, 0.361, 0.34555, 3.27545%, 69.1555%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:52
Add (ND), 0.008, 0.0085, 0.080571%, 69.2361%, 0, 1, Delegate/Add (ND):53
Convolution (NCHW, F32) SPMM, 0.251, 0.2412, 2.28632%, 71.5224%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:54
Convolution (NCHW, F32) DWConv, 0.097, 0.0925, 0.876802%, 72.3992%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:55
Convolution (NCHW, F32) SPMM, 0.445, 0.35325, 3.34844%, 75.7477%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:56
Add (ND), 0.002, 0.0025, 0.0236974%, 75.7713%, 0, 1, Delegate/Add (ND):57
Convolution (NCHW, F32) SPMM, 0.257, 0.25385, 2.40623%, 78.1776%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:58
Convolution (NCHW, F32) DWConv, 0.049, 0.046, 0.436031%, 78.6136%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:59
Depth To Space (NCHW2NHWC, X32) Transpose, 0.017, 0.0175, 0.165881%, 78.7795%, 0, 1, Delegate/Depth To Space (NCHW2NHWC	 X32) Transpose:60
Resize Bilinear (NCHW), 0.125, 0.12095, 1.14648%, 79.926%, 0, 1, Delegate/Resize Bilinear (NCHW):61
Convolution (NCHW, F32) SPMM, 1.003, 0.9899, 9.38321%, 89.3092%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:62
Add (ND), 0.029, 0.01595, 0.151189%, 89.4604%, 0, 1, Delegate/Add (ND):63
Convolution (NCHW, F32) DWConv, 0.024, 0.02475, 0.234604%, 89.695%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:64
Convolution (NCHW, F32) SPMM, 0.117, 0.1098, 1.04079%, 90.7358%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:65
Add (ND), 0.004, 0.0061, 0.0578215%, 90.7936%, 0, 1, Delegate/Add (ND):66
Clamp (NC), 0.004, 0.00345, 0.0327024%, 90.8263%, 0, 1, Delegate/Clamp (NC):67
Convolution (NCHW, F32) DWConv, 0.024, 0.0233, 0.220859%, 91.0471%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:68
Convolution (NCHW, F32) SPMM, 0.107, 0.1057, 1.00192%, 92.0491%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:69
Add (ND), 0.006, 0.0041, 0.0388637%, 92.0879%, 0, 1, Delegate/Add (ND):70
Clamp (NC), 0.002, 0.0022, 0.0208537%, 92.1088%, 0, 1, Delegate/Clamp (NC):71
Depth To Space (NCHW2NHWC, X32) Transpose, 0.006, 0.006, 0.0568737%, 92.1657%, 0, 1, Delegate/Depth To Space (NCHW2NHWC	 X32) Transpose:72
Resize Bilinear (NCHW), 0.078, 0.07905, 0.74931%, 92.915%, 0, 1, Delegate/Resize Bilinear (NCHW):73
Convolution (NCHW, F32) SPMM, 0.281, 0.2329, 2.20765%, 95.1226%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:74
Add (ND), 0.015, 0.0213, 0.201901%, 95.3245%, 0, 1, Delegate/Add (ND):75
Convolution (NCHW, F32) DWConv, 0.042, 0.0401, 0.380106%, 95.7046%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:76
Convolution (NCHW, F32) SPMM, 0.107, 0.10355, 0.981544%, 96.6862%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:77
Add (ND), 0.008, 0.00795, 0.0753576%, 96.7615%, 0, 1, Delegate/Add (ND):78
Clamp (NC), 0.004, 0.00435, 0.0412334%, 96.8027%, 0, 1, Delegate/Clamp (NC):79
Convolution (NCHW, F32) DWConv, 0.041, 0.03985, 0.377736%, 97.1805%, 0, 1, Delegate/Convolution (NCHW	 F32) DWConv:80
Convolution (NCHW, F32) SPMM, 0.103, 0.09915, 0.939837%, 98.1203%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:81
Add (ND), 0.008, 0.0075, 0.0710921%, 98.1914%, 0, 1, Delegate/Add (ND):82
Clamp (NC), 0.005, 0.0046, 0.0436031%, 98.235%, 0, 1, Delegate/Clamp (NC):83
Depth To Space (NCHW2NHWC, X32) Transpose, 0.012, 0.01065, 0.100951%, 98.336%, 0, 1, Delegate/Depth To Space (NCHW2NHWC	 X32) Transpose:84
Constant Pad (ND, X32), 0.024, 0.0214, 0.202849%, 98.5388%, 0, 1, Delegate/Constant Pad (ND	 X32):85
Convolution (NHWC, F32) DWConv, 0.016, 0.0158, 0.149767%, 98.6886%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:86
Fully Connected (NC, F32) GEMM, 0.005, 0.00365, 0.0345981%, 98.7232%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:87
Static Reshape (NC), 0, 0, 0%, 98.7232%, 0, 1, Delegate/Static Reshape (NC):88
Convolution (NHWC, F32) DWConv, 0.015, 0.0143, 0.135549%, 98.8587%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:89
Fully Connected (NC, F32) GEMM, 0.013, 0.01205, 0.114221%, 98.973%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:90
Static Reshape (NC), 0, 0, 0%, 98.973%, 0, 1, Delegate/Static Reshape (NC):91
Constant Pad (ND, X32), 0.009, 0.0091, 0.0862584%, 99.0592%, 0, 1, Delegate/Constant Pad (ND	 X32):92
Convolution (NHWC, F32) DWConv, 0.008, 0.00755, 0.071566%, 99.1308%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:93
Fully Connected (NC, F32) GEMM, 0.002, 0.00125, 0.0118487%, 99.1426%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:94
Static Reshape (NC), 0, 0, 0%, 99.1426%, 0, 1, Delegate/Static Reshape (NC):95
Convolution (NHWC, F32) DWConv, 0.008, 0.00705, 0.0668265%, 99.2095%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:96
Fully Connected (NC, F32) GEMM, 0.007, 0.00605, 0.0573476%, 99.2668%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:97
Static Reshape (NC), 0.001, 0.0002, 0.00189579%, 99.2687%, 0, 1, Delegate/Static Reshape (NC):98
Constant Pad (ND, X32), 0.01, 0.0111, 0.105216%, 99.3739%, 0, 1, Delegate/Constant Pad (ND	 X32):99
Convolution (NHWC, F32) DWConv, 0.014, 0.0125, 0.118487%, 99.4924%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:100
Fully Connected (NC, F32) GEMM, 0.005, 0.0059, 0.0559258%, 99.5483%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:101
Static Reshape (NC), 0, 0, 0%, 99.5483%, 0, 1, Delegate/Static Reshape (NC):102
Copy (NC, X32), 0.002, 0.0012, 0.0113747%, 99.5597%, 0, 1, Delegate/Copy (NC	 X32):103
Convolution (NHWC, F32) DWConv, 0.013, 0.0119, 0.112799%, 99.6725%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:104
Fully Connected (NC, F32) GEMM, 0.032, 0.03205, 0.3038%, 99.9763%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:105
Static Reshape (NC), 0, 0, 0%, 99.9763%, 0, 1, Delegate/Static Reshape (NC):106
Copy (NC, X32), 0.002, 0.0025, 0.0236974%, 100%, 0, 1, Delegate/Copy (NC	 X32):107

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NCHW, F32) SPMM, 1.003, 0.9899, 9.38321%, 9.38321%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:62
Convolution (NCHW, F32) Conv2D HWC2CHW, 0.401, 0.3692, 3.49963%, 12.8828%, 0, 1, Delegate/Convolution (NCHW	 F32) Conv2D HWC2CHW:0
Convolution (NCHW, F32) SPMM, 0.445, 0.35325, 3.34844%, 16.2313%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:56
Convolution (NCHW, F32) SPMM, 0.365, 0.34965, 3.31431%, 19.5456%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:48
Convolution (NCHW, F32) SPMM, 0.361, 0.34555, 3.27545%, 22.821%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:52
Convolution (NCHW, F32) SPMM, 0.31, 0.29965, 2.84037%, 25.6614%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:35
Convolution (NCHW, F32) SPMM, 0.306, 0.29555, 2.8015%, 28.4629%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:39
Convolution (NCHW, F32) SPMM, 0.257, 0.25385, 2.40623%, 30.8691%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:58
Convolution (NCHW, F32) SPMM, 0.244, 0.24665, 2.33798%, 33.2071%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:50
Convolution (NCHW, F32) SPMM, 0.251, 0.2412, 2.28632%, 35.4934%, 0, 1, Delegate/Convolution (NCHW	 F32) SPMM:54

Number of nodes executed: 108
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
Convolution (NCHW, F32) SPMM, 38, 7.361, 70.0847%, 70.0847%, 0, 38
Convolution (NCHW, F32) DWConv, 22, 2.256, 21.4796%, 91.5643%, 0, 22
Convolution (NCHW, F32) Conv2D HWC2CHW, 1, 0.369, 3.51328%, 95.0776%, 0, 1
Resize Bilinear (NCHW), 2, 0.199, 1.8947%, 96.9723%, 0, 2
Add (ND), 15, 0.103, 0.980672%, 97.953%, 0, 15
Convolution (NHWC, F32) DWConv, 6, 0.066, 0.628392%, 98.5814%, 0, 6
Fully Connected (NC, F32) GEMM, 6, 0.059, 0.561744%, 99.1431%, 0, 6
Constant Pad (ND, X32), 3, 0.041, 0.390365%, 99.5335%, 0, 3
Depth To Space (NCHW2NHWC, X32) Transpose, 3, 0.033, 0.314196%, 99.8477%, 0, 3
Clamp (NC), 4, 0.013, 0.123774%, 99.9714%, 0, 4
Copy (NC, X32), 2, 0.003, 0.0285633%, 100%, 0, 2
Static Reshape (NC), 6, 0, 0%, 100%, 0, 6

Timings (microseconds): count=20 first=11164 curr=10543 min=10211 max=11164 avg=10549.7 std=250
Memory (bytes): count=0
108 nodes observed


