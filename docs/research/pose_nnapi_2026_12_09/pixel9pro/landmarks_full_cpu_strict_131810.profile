Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 65.701, 65.701, 66.9005%, 66.9005%, 18884, 1, ModifyGraphWithDelegate/0
AllocateTensors, 32.506, 32.506, 33.0995%, 100%, 22596, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 65.701, 65.701, 66.9005%, 66.9005%, 18884, 1, ModifyGraphWithDelegate/0
AllocateTensors, 32.506, 32.506, 33.0995%, 100%, 22596, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 65.701, 66.9005%, 66.9005%, 18884, 1
AllocateTensors, 1, 32.506, 33.0995%, 100%, 22596, 1

Timings (microseconds): count=1 curr=98207
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NHWC, F32) IGEMM, 0.512, 0.39095, 2.38351%, 2.38351%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:0
Convolution (NHWC, F32) DWConv, 0.332, 0.2721, 1.65891%, 4.04242%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:1
Fully Connected (NC, F32) GEMM, 0.215, 0.17145, 1.04528%, 5.0877%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:2
Fully Connected (NC, F32) GEMM, 0.662, 0.48915, 2.9822%, 8.06991%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:3
Convolution (NHWC, F32) DWConv, 0.229, 0.1889, 1.15167%, 9.22157%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:4
Fully Connected (NC, F32) GEMM, 0.081, 0.06905, 0.420978%, 9.64255%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:5
Convolution (NHWC, F32) DWConv, 0.281, 0.2222, 1.35469%, 10.9972%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:6
Fully Connected (NC, F32) GEMM, 0.184, 0.15125, 0.922127%, 11.9194%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:7
Fully Connected (NC, F32) GEMM, 0.444, 0.37025, 2.25731%, 14.1767%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:8
Convolution (NHWC, F32) DWConv, 0.476, 0.3981, 2.4271%, 16.6038%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:9
Fully Connected (NC, F32) GEMM, 0.399, 0.33195, 2.0238%, 18.6276%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:10
Add (ND), 0.028, 0.0221, 0.134737%, 18.7623%, 0, 1, Delegate/Add (ND):11
Fully Connected (NC, F32) GEMM, 0.444, 0.36975, 2.25426%, 21.0166%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:12
Convolution (NHWC, F32) DWConv, 0.083, 0.0685, 0.417624%, 21.4342%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:13
Fully Connected (NC, F32) GEMM, 0.146, 0.12185, 0.742884%, 22.1771%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:14
Convolution (NHWC, F32) DWConv, 0.368, 0.30185, 1.84029%, 24.0174%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:15
Fully Connected (NC, F32) GEMM, 0.137, 0.1128, 0.687708%, 24.7051%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:16
Fully Connected (NC, F32) GEMM, 0.198, 0.1612, 0.982789%, 25.6879%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:17
Convolution (NHWC, F32) DWConv, 0.537, 0.41805, 2.54873%, 28.2366%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:18
Fully Connected (NC, F32) GEMM, 0.183, 0.15135, 0.922736%, 29.1593%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:19
Add (ND), 0.006, 0.0044, 0.0268255%, 29.1862%, 0, 1, Delegate/Add (ND):20
Fully Connected (NC, F32) GEMM, 0.193, 0.1625, 0.990715%, 30.1769%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:21
Convolution (NHWC, F32) DWConv, 0.031, 0.02425, 0.147845%, 30.3247%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:22
Fully Connected (NC, F32) GEMM, 0.068, 0.04765, 0.290508%, 30.6152%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:23
Convolution (NHWC, F32) DWConv, 0.055, 0.04225, 0.257586%, 30.8728%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:24
Fully Connected (NC, F32) GEMM, 0.102, 0.0834, 0.508465%, 31.3813%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:25
Fully Connected (NC, F32) GEMM, 0.245, 0.167, 1.01815%, 32.3994%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:26
Convolution (NHWC, F32) DWConv, 0.104, 0.0732, 0.446279%, 32.8457%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:27
Fully Connected (NC, F32) GEMM, 0.24, 0.1898, 1.15715%, 34.0029%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:28
Add (ND), 0.003, 0.0038, 0.0231675%, 34.026%, 0, 1, Delegate/Add (ND):29
Fully Connected (NC, F32) GEMM, 0.248, 0.16825, 1.02577%, 35.0518%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:30
Convolution (NHWC, F32) DWConv, 0.088, 0.0803, 0.489565%, 35.5414%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:31
Fully Connected (NC, F32) GEMM, 0.214, 0.1825, 1.11265%, 36.654%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:32
Add (ND), 0.003, 0.0031, 0.0188998%, 36.6729%, 0, 1, Delegate/Add (ND):33
Fully Connected (NC, F32) GEMM, 0.206, 0.16635, 1.01419%, 37.6871%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:34
Convolution (NHWC, F32) DWConv, 0.307, 0.2544, 1.551%, 39.2381%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:35
Fully Connected (NC, F32) GEMM, 0.297, 0.23125, 1.40986%, 40.648%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:36
Fully Connected (NC, F32) GEMM, 0.382, 0.31295, 1.90796%, 42.5559%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:37
Convolution (NHWC, F32) DWConv, 0.419, 0.35425, 2.15976%, 44.7157%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:38
Fully Connected (NC, F32) GEMM, 0.438, 0.3422, 2.08629%, 46.802%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:39
Add (ND), 0.004, 0.004, 0.0243868%, 46.8264%, 0, 1, Delegate/Add (ND):40
Fully Connected (NC, F32) GEMM, 0.383, 0.31605, 1.92686%, 48.7532%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:41
Convolution (NHWC, F32) DWConv, 0.421, 0.3574, 2.17896%, 50.9322%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:42
Fully Connected (NC, F32) GEMM, 0.405, 0.35095, 2.13964%, 53.0718%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:43
Add (ND), 0.005, 0.0047, 0.0286545%, 53.1005%, 0, 1, Delegate/Add (ND):44
Fully Connected (NC, F32) GEMM, 0.382, 0.32015, 1.95186%, 55.0523%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:45
Convolution (NHWC, F32) DWConv, 0.021, 0.01745, 0.106388%, 55.1587%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:46
Fully Connected (NC, F32) GEMM, 0.039, 0.0297, 0.181072%, 55.3398%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:47
Convolution (NHWC, F32) DWConv, 0.117, 0.0963, 0.587113%, 55.9269%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:48
Fully Connected (NC, F32) GEMM, 0.227, 0.19235, 1.1727%, 57.0996%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:49
Fully Connected (NC, F32) GEMM, 0.311, 0.2736, 1.66806%, 58.7677%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:50
Convolution (NHWC, F32) DWConv, 0.173, 0.1482, 0.903532%, 59.6712%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:51
Fully Connected (NC, F32) GEMM, 0.283, 0.24395, 1.48729%, 61.1585%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:52
Add (ND), 0.002, 0.00335, 0.020424%, 61.1789%, 0, 1, Delegate/Add (ND):53
Fully Connected (NC, F32) GEMM, 0.299, 0.26925, 1.64154%, 62.8205%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:54
Convolution (NHWC, F32) DWConv, 0.174, 0.14735, 0.89835%, 63.7188%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:55
Fully Connected (NC, F32) GEMM, 0.271, 0.2534, 1.54491%, 65.2637%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:56
Add (ND), 0.002, 0.0021, 0.0128031%, 65.2765%, 0, 1, Delegate/Add (ND):57
Fully Connected (NC, F32) GEMM, 0.307, 0.27385, 1.66958%, 66.9461%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:58
Convolution (NHWC, F32) DWConv, 0.161, 0.14705, 0.896521%, 67.8426%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:59
Fully Connected (NC, F32) GEMM, 0.258, 0.2443, 1.48943%, 69.332%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:60
Add (ND), 0.001, 0.0022, 0.0134128%, 69.3455%, 0, 1, Delegate/Add (ND):61
Fully Connected (NC, F32) GEMM, 0.263, 0.2636, 1.60709%, 70.9526%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:62
Convolution (NHWC, F32) DWConv, 0.053, 0.04985, 0.303921%, 71.2565%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:63
Convolution (NHWC, F32) DWConv, 0.051, 0.04755, 0.289898%, 71.5464%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:64
Fully Connected (NC, F32) GEMM, 0.084, 0.08745, 0.533157%, 72.0795%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:65
Resize Bilinear (NHWC), 0.006, 0.006, 0.0365802%, 72.1161%, 0, 1, Delegate/Resize Bilinear (NHWC):66
Add (ND), 0.002, 0.002, 0.0121934%, 72.1283%, 0, 1, Delegate/Add (ND):67
Resize Bilinear (NHWC), 0.017, 0.0171, 0.104254%, 72.2326%, 0, 1, Delegate/Resize Bilinear (NHWC):68
Add (ND), 0.008, 0.00705, 0.0429818%, 72.2755%, 0, 1, Delegate/Add (ND):69
Resize Bilinear (NHWC), 0.063, 0.0608, 0.37068%, 72.6462%, 0, 1, Delegate/Resize Bilinear (NHWC):70
Add (ND), 0.06, 0.0498, 0.303616%, 72.9498%, 0, 1, Delegate/Add (ND):71
Convolution (NHWC, F32) DWConv, 0.148, 0.13515, 0.82397%, 73.7738%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:72
Fully Connected (NC, F32) GEMM, 0.049, 0.0445, 0.271303%, 74.0451%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:73
Resize Bilinear (NHWC), 0.062, 0.07175, 0.437439%, 74.4825%, 0, 1, Delegate/Resize Bilinear (NHWC):74
Add (ND), 0.029, 0.02765, 0.168574%, 74.6511%, 0, 1, Delegate/Add (ND):75
Convolution (NHWC, F32) DWConv, 0.112, 0.10355, 0.631314%, 75.2824%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:76
Fully Connected (NC, F32) GEMM, 0.046, 0.04855, 0.295995%, 75.5784%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:77
Add (ND), 0.023, 0.0152, 0.0926699%, 75.6711%, 0, 1, Delegate/Add (ND):78
Clamp (NC), 0.01, 0.0086, 0.0524317%, 75.7235%, 0, 1, Delegate/Clamp (NC):79
Convolution (NHWC, F32) DWConv, 0.111, 0.10525, 0.641678%, 76.3652%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:80
Fully Connected (NC, F32) GEMM, 0.045, 0.04215, 0.256976%, 76.6222%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:81
Add (ND), 0.018, 0.01535, 0.0935844%, 76.7158%, 0, 1, Delegate/Add (ND):82
Clamp (NC), 0.01, 0.00845, 0.0515172%, 76.7673%, 0, 1, Delegate/Clamp (NC):83
Resize Bilinear (NHWC), 0.235, 0.24435, 1.48973%, 78.257%, 0, 1, Delegate/Resize Bilinear (NHWC):84
Convolution (NHWC, F32) DWConv, 0.444, 0.39595, 2.41399%, 80.671%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:85
Fully Connected (NC, F32) GEMM, 0.18, 0.17535, 1.06906%, 81.7401%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:86
Add (ND), 0.09, 0.0797, 0.485907%, 82.226%, 0, 1, Delegate/Add (ND):87
Clamp (NC), 0.084, 0.06875, 0.419149%, 82.6451%, 0, 1, Delegate/Clamp (NC):88
Convolution (NHWC, F32) DWConv, 0.448, 0.40915, 2.49447%, 85.1396%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:89
Fully Connected (NC, F32) GEMM, 0.174, 0.1612, 0.982789%, 86.1224%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:90
Add (ND), 0.104, 0.0908, 0.553581%, 86.676%, 0, 1, Delegate/Add (ND):91
Clamp (NC), 0.079, 0.04205, 0.256366%, 86.9323%, 0, 1, Delegate/Clamp (NC):92
Convolution (NHWC, F32) IGEMM, 0.769, 0.69975, 4.26617%, 91.1985%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:93
Fully Connected (NC, F32) GEMM, 0.217, 0.2077, 1.26629%, 92.4648%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:94
Convolution (NHWC, F32) DWConv, 0.069, 0.0643, 0.392018%, 92.8568%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:95
Fully Connected (NC, F32) GEMM, 0.47, 0.4425, 2.69779%, 95.5546%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:96
Convolution (NHWC, F32) DWConv, 0.007, 0.0078, 0.0475543%, 95.6021%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:97
Fully Connected (NC, F32) GEMM, 0.069, 0.072, 0.438963%, 96.0411%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:98
Max Pooling (NHWC, F32), 0.005, 0.00455, 0.02774%, 96.0688%, 0, 1, Delegate/Max Pooling (NHWC	 F32):99
Add (ND), 0, 0.0008, 0.00487736%, 96.0737%, 0, 1, Delegate/Add (ND):100
Clamp (NC), 0.001, 0.0009, 0.00548704%, 96.0792%, 0, 1, Delegate/Clamp (NC):101
Convolution (NHWC, F32) DWConv, 0.005, 0.00485, 0.029569%, 96.1088%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:102
Fully Connected (NC, F32) GEMM, 0.065, 0.07, 0.426769%, 96.5355%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:103
Add (ND), 0, 0.0002, 0.00121934%, 96.5368%, 0, 1, Delegate/Add (ND):104
Clamp (NC), 0, 0.0002, 0.00121934%, 96.538%, 0, 1, Delegate/Clamp (NC):105
Convolution (NHWC, F32) DWConv, 0.005, 0.00915, 0.0557849%, 96.5938%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:106
Fully Connected (NC, F32) GEMM, 0.062, 0.0756, 0.460911%, 97.0547%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:107
Add (ND), 0.001, 0.0005, 0.00304835%, 97.0577%, 0, 1, Delegate/Add (ND):108
Clamp (NC), 0, 0.0002, 0.00121934%, 97.059%, 0, 1, Delegate/Clamp (NC):109
Convolution (NHWC, F32) DWConv, 0.005, 0.00525, 0.0320077%, 97.091%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:110
Fully Connected (NC, F32) GEMM, 0.066, 0.0696, 0.424331%, 97.5153%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:111
Add (ND), 0.001, 0.0006, 0.00365802%, 97.5189%, 0, 1, Delegate/Add (ND):112
Clamp (NC), 0, 0, 0%, 97.5189%, 0, 1, Delegate/Clamp (NC):113
Convolution (NHWC, F32) DWConv, 0.005, 0.00575, 0.0350561%, 97.554%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:114
Fully Connected (NC, F32) GEMM, 0.073, 0.07675, 0.467922%, 98.0219%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:115
Add (ND), 0.001, 0.0006, 0.00365802%, 98.0256%, 0, 1, Delegate/Add (ND):116
Clamp (NC), 0, 5e-05, 0.000304835%, 98.0259%, 0, 1, Delegate/Clamp (NC):117
Convolution (NHWC, F32) DWConv, 0.002, 0.0027, 0.0164611%, 98.0424%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:118
Fully Connected (NC, F32) GEMM, 0.029, 0.0349, 0.212775%, 98.2551%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:119
Max Pooling (NHWC, F32), 0.001, 0.00135, 0.00823055%, 98.2634%, 0, 1, Delegate/Max Pooling (NHWC	 F32):120
Add (ND), 0, 0, 0%, 98.2634%, 0, 1, Delegate/Add (ND):121
Clamp (NC), 0, 5e-05, 0.000304835%, 98.2637%, 0, 1, Delegate/Clamp (NC):122
Convolution (NHWC, F32) DWConv, 0.003, 0.0026, 0.0158514%, 98.2795%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:123
Fully Connected (NC, F32) GEMM, 0.025, 0.03095, 0.188693%, 98.4682%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:124
Add (ND), 0, 5e-05, 0.000304835%, 98.4685%, 0, 1, Delegate/Add (ND):125
Clamp (NC), 0, 0, 0%, 98.4685%, 0, 1, Delegate/Clamp (NC):126
Convolution (NHWC, F32) DWConv, 0.002, 0.0022, 0.0134128%, 98.4819%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:127
Fully Connected (NC, F32) GEMM, 0.023, 0.02905, 0.177109%, 98.659%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:128
Add (ND), 0, 5e-05, 0.000304835%, 98.6593%, 0, 1, Delegate/Add (ND):129
Clamp (NC), 0, 5e-05, 0.000304835%, 98.6596%, 0, 1, Delegate/Clamp (NC):130
Convolution (NHWC, F32) DWConv, 0.002, 0.00275, 0.0167659%, 98.6764%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:131
Fully Connected (NC, F32) GEMM, 0.022, 0.02925, 0.178329%, 98.8547%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:132
Add (ND), 0, 5e-05, 0.000304835%, 98.855%, 0, 1, Delegate/Add (ND):133
Clamp (NC), 0, 5e-05, 0.000304835%, 98.8553%, 0, 1, Delegate/Clamp (NC):134
Convolution (NHWC, F32) DWConv, 0.002, 0.00165, 0.0100596%, 98.8654%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:135
Fully Connected (NC, F32) GEMM, 0.023, 0.0292, 0.178024%, 99.0434%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:136
Add (ND), 0, 5e-05, 0.000304835%, 99.0437%, 0, 1, Delegate/Add (ND):137
Clamp (NC), 0, 5e-05, 0.000304835%, 99.044%, 0, 1, Delegate/Clamp (NC):138
Convolution (NHWC, F32) DWConv, 0.002, 0.0021, 0.0128031%, 99.0568%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:139
Fully Connected (NC, F32) GEMM, 0.024, 0.0289, 0.176195%, 99.233%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:140
Add (ND), 0, 5e-05, 0.000304835%, 99.2333%, 0, 1, Delegate/Add (ND):141
Clamp (NC), 0, 5e-05, 0.000304835%, 99.2336%, 0, 1, Delegate/Clamp (NC):142
Convolution (NHWC, F32) IGEMM, 0.063, 0.07555, 0.460606%, 99.6943%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:143
Static Reshape (NC), 0, 0.00075, 0.00457253%, 99.6988%, 0, 1, Delegate/Static Reshape (NC):144
Convolution (NHWC, F32) IGEMM, 0.041, 0.04515, 0.275266%, 99.9741%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:145
Static Reshape (NC), 0, 5e-05, 0.000304835%, 99.9744%, 0, 1, Delegate/Static Reshape (NC):146
Convolution (NHWC, F32) IGEMM, 0.003, 0.00315, 0.0192046%, 99.9936%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:147
Sigmoid (NC), 0.001, 0.00105, 0.00640154%, 100%, 0, 1, Delegate/Sigmoid (NC):148
Static Reshape (NC), 0, 0, 0%, 100%, 0, 1, Delegate/Static Reshape (NC):149

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NHWC, F32) IGEMM, 0.769, 0.69975, 4.26617%, 4.26617%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:93
Fully Connected (NC, F32) GEMM, 0.662, 0.48915, 2.9822%, 7.24837%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:3
Fully Connected (NC, F32) GEMM, 0.47, 0.4425, 2.69779%, 9.94617%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:96
Convolution (NHWC, F32) DWConv, 0.537, 0.41805, 2.54873%, 12.4949%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:18
Convolution (NHWC, F32) DWConv, 0.448, 0.40915, 2.49447%, 14.9894%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:89
Convolution (NHWC, F32) DWConv, 0.476, 0.3981, 2.4271%, 17.4165%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:9
Convolution (NHWC, F32) DWConv, 0.444, 0.39595, 2.41399%, 19.8305%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:85
Convolution (NHWC, F32) IGEMM, 0.512, 0.39095, 2.38351%, 22.214%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:0
Fully Connected (NC, F32) GEMM, 0.444, 0.37025, 2.25731%, 24.4713%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:8
Fully Connected (NC, F32) GEMM, 0.444, 0.36975, 2.25426%, 26.7255%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:12

Number of nodes executed: 150
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
Fully Connected (NC, F32) GEMM, 53, 9.316, 57.003%, 57.003%, 0, 53
Convolution (NHWC, F32) DWConv, 38, 4.954, 30.3127%, 87.3157%, 0, 38
Convolution (NHWC, F32) IGEMM, 5, 1.212, 7.41602%, 94.7317%, 0, 5
Resize Bilinear (NHWC), 5, 0.398, 2.43529%, 97.167%, 0, 5
Add (ND), 28, 0.331, 2.02533%, 99.1923%, 0, 28
Clamp (NC), 15, 0.126, 0.770972%, 99.9633%, 0, 15
Max Pooling (NHWC, F32), 2, 0.005, 0.0305941%, 99.9939%, 0, 2
Sigmoid (NC), 1, 0.001, 0.00611883%, 100%, 0, 1
Static Reshape (NC), 3, 0, 0%, 100%, 0, 3

Timings (microseconds): count=20 first=19106 curr=15363 min=15363 max=20012 avg=16402.3 std=1155
Memory (bytes): count=0
150 nodes observed


