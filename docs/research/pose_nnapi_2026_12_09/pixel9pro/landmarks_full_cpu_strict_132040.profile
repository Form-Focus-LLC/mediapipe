Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 44.881, 44.881, 60.8251%, 60.8251%, 18748, 1, ModifyGraphWithDelegate/0
AllocateTensors, 28.906, 28.906, 39.1749%, 100%, 22604, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 44.881, 44.881, 60.8251%, 60.8251%, 18748, 1, ModifyGraphWithDelegate/0
AllocateTensors, 28.906, 28.906, 39.1749%, 100%, 22604, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 44.881, 60.8251%, 60.8251%, 18748, 1
AllocateTensors, 1, 28.906, 39.1749%, 100%, 22604, 1

Timings (microseconds): count=1 curr=73787
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NHWC, F32) IGEMM, 0.506, 0.3866, 2.37083%, 2.37083%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:0
Convolution (NHWC, F32) DWConv, 0.367, 0.2741, 1.68092%, 4.05176%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:1
Fully Connected (NC, F32) GEMM, 0.231, 0.17135, 1.05081%, 5.10257%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:2
Fully Connected (NC, F32) GEMM, 0.603, 0.4863, 2.98225%, 8.08481%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:3
Convolution (NHWC, F32) DWConv, 0.23, 0.18835, 1.15506%, 9.23987%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:4
Fully Connected (NC, F32) GEMM, 0.082, 0.0678, 0.415785%, 9.65566%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:5
Convolution (NHWC, F32) DWConv, 0.281, 0.2303, 1.41232%, 11.068%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:6
Fully Connected (NC, F32) GEMM, 0.183, 0.15145, 0.928771%, 11.9967%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:7
Fully Connected (NC, F32) GEMM, 0.441, 0.37405, 2.29387%, 14.2906%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:8
Convolution (NHWC, F32) DWConv, 0.478, 0.40565, 2.48766%, 16.7783%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:9
Fully Connected (NC, F32) GEMM, 0.401, 0.33265, 2.03998%, 18.8183%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:10
Add (ND), 0.02, 0.0216, 0.132463%, 18.9507%, 0, 1, Delegate/Add (ND):11
Fully Connected (NC, F32) GEMM, 0.448, 0.375, 2.2997%, 21.2504%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:12
Convolution (NHWC, F32) DWConv, 0.109, 0.073, 0.447674%, 21.6981%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:13
Fully Connected (NC, F32) GEMM, 0.148, 0.1222, 0.749394%, 22.4475%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:14
Convolution (NHWC, F32) DWConv, 0.436, 0.30785, 1.8879%, 24.3354%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:15
Fully Connected (NC, F32) GEMM, 0.131, 0.11145, 0.68347%, 25.0189%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:16
Fully Connected (NC, F32) GEMM, 0.181, 0.1604, 0.983657%, 26.0025%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:17
Convolution (NHWC, F32) DWConv, 0.47, 0.4141, 2.53948%, 28.542%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:18
Fully Connected (NC, F32) GEMM, 0.168, 0.14915, 0.914666%, 29.4567%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:19
Add (ND), 0.004, 0.00725, 0.0444608%, 29.5011%, 0, 1, Delegate/Add (ND):20
Fully Connected (NC, F32) GEMM, 0.179, 0.1643, 1.00757%, 30.5087%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:21
Convolution (NHWC, F32) DWConv, 0.029, 0.02625, 0.160979%, 30.6697%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:22
Fully Connected (NC, F32) GEMM, 0.067, 0.0468, 0.287002%, 30.9567%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:23
Convolution (NHWC, F32) DWConv, 0.054, 0.0431, 0.264312%, 31.221%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:24
Fully Connected (NC, F32) GEMM, 0.094, 0.0832, 0.510226%, 31.7312%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:25
Fully Connected (NC, F32) GEMM, 0.214, 0.16595, 1.01769%, 32.7489%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:26
Convolution (NHWC, F32) DWConv, 0.08, 0.07305, 0.447981%, 33.1969%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:27
Fully Connected (NC, F32) GEMM, 0.189, 0.18785, 1.15199%, 34.3489%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:28
Add (ND), 0.003, 0.0032, 0.0196241%, 34.3685%, 0, 1, Delegate/Add (ND):29
Fully Connected (NC, F32) GEMM, 0.181, 0.16455, 1.00911%, 35.3776%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:30
Convolution (NHWC, F32) DWConv, 0.085, 0.07845, 0.481096%, 35.8587%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:31
Fully Connected (NC, F32) GEMM, 0.185, 0.18005, 1.10416%, 36.9629%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:32
Add (ND), 0.002, 0.0037, 0.0226903%, 36.9856%, 0, 1, Delegate/Add (ND):33
Fully Connected (NC, F32) GEMM, 0.182, 0.16775, 1.02873%, 38.0143%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:34
Convolution (NHWC, F32) DWConv, 0.271, 0.2571, 1.57667%, 39.591%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:35
Fully Connected (NC, F32) GEMM, 0.257, 0.2468, 1.51351%, 41.1045%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:36
Fully Connected (NC, F32) GEMM, 0.414, 0.32165, 1.97253%, 43.077%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:37
Convolution (NHWC, F32) DWConv, 0.396, 0.35675, 2.18778%, 45.2648%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:38
Fully Connected (NC, F32) GEMM, 0.356, 0.33, 2.02373%, 47.2885%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:39
Add (ND), 0.004, 0.0039, 0.0239168%, 47.3124%, 0, 1, Delegate/Add (ND):40
Fully Connected (NC, F32) GEMM, 0.356, 0.3195, 1.95934%, 49.2718%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:41
Convolution (NHWC, F32) DWConv, 0.414, 0.3673, 2.25248%, 51.5242%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:42
Fully Connected (NC, F32) GEMM, 0.384, 0.35495, 2.17674%, 53.701%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:43
Add (ND), 0.003, 0.00315, 0.0193175%, 53.7203%, 0, 1, Delegate/Add (ND):44
Fully Connected (NC, F32) GEMM, 0.335, 0.31445, 1.92837%, 55.6487%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:45
Convolution (NHWC, F32) DWConv, 0.022, 0.02245, 0.137675%, 55.7863%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:46
Fully Connected (NC, F32) GEMM, 0.033, 0.0295, 0.180909%, 55.9673%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:47
Convolution (NHWC, F32) DWConv, 0.105, 0.09505, 0.582896%, 56.5501%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:48
Fully Connected (NC, F32) GEMM, 0.174, 0.174, 1.06706%, 57.6172%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:49
Fully Connected (NC, F32) GEMM, 0.276, 0.26195, 1.60641%, 59.2236%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:50
Convolution (NHWC, F32) DWConv, 0.16, 0.1449, 0.888603%, 60.1122%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:51
Fully Connected (NC, F32) GEMM, 0.25, 0.2329, 1.42826%, 61.5405%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:52
Add (ND), 0.005, 0.0053, 0.0325024%, 61.573%, 0, 1, Delegate/Add (ND):53
Fully Connected (NC, F32) GEMM, 0.292, 0.26775, 1.64198%, 63.215%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:54
Convolution (NHWC, F32) DWConv, 0.158, 0.14435, 0.88523%, 64.1002%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:55
Fully Connected (NC, F32) GEMM, 0.246, 0.2434, 1.49266%, 65.5929%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:56
Add (ND), 0.005, 0.0044, 0.0269831%, 65.6198%, 0, 1, Delegate/Add (ND):57
Fully Connected (NC, F32) GEMM, 0.308, 0.2765, 1.69564%, 67.3155%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:58
Convolution (NHWC, F32) DWConv, 0.159, 0.14455, 0.886456%, 68.2019%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:59
Fully Connected (NC, F32) GEMM, 0.253, 0.23485, 1.44022%, 69.6422%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:60
Add (ND), 0.002, 0.00535, 0.032809%, 69.675%, 0, 1, Delegate/Add (ND):61
Fully Connected (NC, F32) GEMM, 0.291, 0.27035, 1.65793%, 71.3329%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:62
Convolution (NHWC, F32) DWConv, 0.055, 0.04765, 0.292215%, 71.6251%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:63
Convolution (NHWC, F32) DWConv, 0.054, 0.04945, 0.303253%, 71.9284%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:64
Fully Connected (NC, F32) GEMM, 0.088, 0.08415, 0.516052%, 72.4444%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:65
Resize Bilinear (NHWC), 0.008, 0.00635, 0.0389415%, 72.4834%, 0, 1, Delegate/Resize Bilinear (NHWC):66
Add (ND), 0.002, 0.00205, 0.0125717%, 72.4959%, 0, 1, Delegate/Add (ND):67
Resize Bilinear (NHWC), 0.018, 0.017, 0.104253%, 72.6002%, 0, 1, Delegate/Resize Bilinear (NHWC):68
Add (ND), 0.006, 0.0075, 0.0459939%, 72.6462%, 0, 1, Delegate/Add (ND):69
Resize Bilinear (NHWC), 0.066, 0.06285, 0.385429%, 73.0316%, 0, 1, Delegate/Resize Bilinear (NHWC):70
Add (ND), 0.047, 0.0472, 0.289455%, 73.3211%, 0, 1, Delegate/Add (ND):71
Convolution (NHWC, F32) DWConv, 0.149, 0.13525, 0.829424%, 74.1505%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:72
Fully Connected (NC, F32) GEMM, 0.046, 0.04405, 0.270138%, 74.4206%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:73
Resize Bilinear (NHWC), 0.059, 0.06075, 0.372551%, 74.7932%, 0, 1, Delegate/Resize Bilinear (NHWC):74
Add (ND), 0.023, 0.02565, 0.157299%, 74.9505%, 0, 1, Delegate/Add (ND):75
Convolution (NHWC, F32) DWConv, 0.113, 0.10325, 0.633183%, 75.5837%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:76
Fully Connected (NC, F32) GEMM, 0.059, 0.06235, 0.382363%, 75.966%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:77
Add (ND), 0.015, 0.01445, 0.088615%, 76.0546%, 0, 1, Delegate/Add (ND):78
Clamp (NC), 0.009, 0.0079, 0.0484469%, 76.1031%, 0, 1, Delegate/Clamp (NC):79
Convolution (NHWC, F32) DWConv, 0.111, 0.1017, 0.623678%, 76.7268%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:80
Fully Connected (NC, F32) GEMM, 0.048, 0.0451, 0.276577%, 77.0033%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:81
Add (ND), 0.015, 0.01455, 0.0892282%, 77.0926%, 0, 1, Delegate/Add (ND):82
Clamp (NC), 0.009, 0.01025, 0.0628584%, 77.1554%, 0, 1, Delegate/Clamp (NC):83
Resize Bilinear (NHWC), 0.236, 0.2318, 1.42152%, 78.577%, 0, 1, Delegate/Resize Bilinear (NHWC):84
Convolution (NHWC, F32) DWConv, 0.449, 0.3977, 2.4389%, 81.0159%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:85
Fully Connected (NC, F32) GEMM, 0.187, 0.18165, 1.11397%, 82.1298%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:86
Add (ND), 0.075, 0.0734, 0.450127%, 82.58%, 0, 1, Delegate/Add (ND):87
Clamp (NC), 0.062, 0.062, 0.380216%, 82.9602%, 0, 1, Delegate/Clamp (NC):88
Convolution (NHWC, F32) DWConv, 0.445, 0.4004, 2.45546%, 85.4156%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:89
Fully Connected (NC, F32) GEMM, 0.176, 0.15925, 0.976604%, 86.3922%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:90
Add (ND), 0.091, 0.0837, 0.513292%, 86.9055%, 0, 1, Delegate/Add (ND):91
Clamp (NC), 0.04, 0.0371, 0.227517%, 87.133%, 0, 1, Delegate/Clamp (NC):92
Convolution (NHWC, F32) IGEMM, 0.802, 0.68645, 4.20967%, 91.3427%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:93
Fully Connected (NC, F32) GEMM, 0.215, 0.2039, 1.25042%, 92.5931%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:94
Convolution (NHWC, F32) DWConv, 0.062, 0.06435, 0.394628%, 92.9878%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:95
Fully Connected (NC, F32) GEMM, 0.465, 0.4433, 2.71855%, 95.7063%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:96
Convolution (NHWC, F32) DWConv, 0.009, 0.0146, 0.0895348%, 95.7958%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:97
Fully Connected (NC, F32) GEMM, 0.076, 0.06975, 0.427744%, 96.2236%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:98
Max Pooling (NHWC, F32), 0.005, 0.00425, 0.0260632%, 96.2497%, 0, 1, Delegate/Max Pooling (NHWC	 F32):99
Add (ND), 0.001, 0.0006, 0.00367951%, 96.2533%, 0, 1, Delegate/Add (ND):100
Clamp (NC), 0.001, 0.00065, 0.00398614%, 96.2573%, 0, 1, Delegate/Clamp (NC):101
Convolution (NHWC, F32) DWConv, 0.005, 0.00495, 0.030356%, 96.2877%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:102
Fully Connected (NC, F32) GEMM, 0.083, 0.06975, 0.427744%, 96.7154%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:103
Add (ND), 0.001, 0.00015, 0.000919879%, 96.7163%, 0, 1, Delegate/Add (ND):104
Clamp (NC), 0, 0.0001, 0.000613252%, 96.717%, 0, 1, Delegate/Clamp (NC):105
Convolution (NHWC, F32) DWConv, 0.006, 0.0051, 0.0312759%, 96.7482%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:106
Fully Connected (NC, F32) GEMM, 0.077, 0.07225, 0.443075%, 97.1913%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:107
Add (ND), 0.001, 0.0006, 0.00367951%, 97.195%, 0, 1, Delegate/Add (ND):108
Clamp (NC), 0, 0.0001, 0.000613252%, 97.1956%, 0, 1, Delegate/Clamp (NC):109
Convolution (NHWC, F32) DWConv, 0.006, 0.0053, 0.0325024%, 97.2281%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:110
Fully Connected (NC, F32) GEMM, 0.081, 0.0707, 0.433569%, 97.6617%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:111
Add (ND), 0.001, 0.0004, 0.00245301%, 97.6641%, 0, 1, Delegate/Add (ND):112
Clamp (NC), 0, 0, 0%, 97.6641%, 0, 1, Delegate/Clamp (NC):113
Convolution (NHWC, F32) DWConv, 0.006, 0.0054, 0.0331156%, 97.6972%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:114
Fully Connected (NC, F32) GEMM, 0.086, 0.072, 0.441542%, 98.1388%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:115
Add (ND), 0.001, 0.00045, 0.00275964%, 98.1415%, 0, 1, Delegate/Add (ND):116
Clamp (NC), 0, 0.0001, 0.000613252%, 98.1422%, 0, 1, Delegate/Clamp (NC):117
Convolution (NHWC, F32) DWConv, 0.004, 0.0029, 0.0177843%, 98.1599%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:118
Fully Connected (NC, F32) GEMM, 0.037, 0.03275, 0.20084%, 98.3608%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:119
Max Pooling (NHWC, F32), 0.002, 0.0009, 0.00551927%, 98.3663%, 0, 1, Delegate/Max Pooling (NHWC	 F32):120
Add (ND), 0, 0, 0%, 98.3663%, 0, 1, Delegate/Add (ND):121
Clamp (NC), 0, 0, 0%, 98.3663%, 0, 1, Delegate/Clamp (NC):122
Convolution (NHWC, F32) DWConv, 0.004, 0.00275, 0.0168644%, 98.3832%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:123
Fully Connected (NC, F32) GEMM, 0.03, 0.02755, 0.168951%, 98.5521%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:124
Add (ND), 0, 0, 0%, 98.5521%, 0, 1, Delegate/Add (ND):125
Clamp (NC), 0, 0, 0%, 98.5521%, 0, 1, Delegate/Clamp (NC):126
Convolution (NHWC, F32) DWConv, 0.003, 0.00235, 0.0144114%, 98.5665%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:127
Fully Connected (NC, F32) GEMM, 0.032, 0.0264, 0.161899%, 98.7284%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:128
Add (ND), 0, 0, 0%, 98.7284%, 0, 1, Delegate/Add (ND):129
Clamp (NC), 0, 0, 0%, 98.7284%, 0, 1, Delegate/Clamp (NC):130
Convolution (NHWC, F32) DWConv, 0.003, 0.00245, 0.0150247%, 98.7434%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:131
Fully Connected (NC, F32) GEMM, 0.032, 0.0274, 0.168031%, 98.9115%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:132
Add (ND), 0, 0, 0%, 98.9115%, 0, 1, Delegate/Add (ND):133
Clamp (NC), 0, 0, 0%, 98.9115%, 0, 1, Delegate/Clamp (NC):134
Convolution (NHWC, F32) DWConv, 0.003, 0.00225, 0.0137982%, 98.9253%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:135
Fully Connected (NC, F32) GEMM, 0.033, 0.0297, 0.182136%, 99.1074%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:136
Add (ND), 0, 5e-05, 0.000306626%, 99.1077%, 0, 1, Delegate/Add (ND):137
Clamp (NC), 0, 0, 0%, 99.1077%, 0, 1, Delegate/Clamp (NC):138
Convolution (NHWC, F32) DWConv, 0.002, 0.0018, 0.0110385%, 99.1188%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:139
Fully Connected (NC, F32) GEMM, 0.032, 0.02725, 0.167111%, 99.2859%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:140
Add (ND), 0, 0, 0%, 99.2859%, 0, 1, Delegate/Add (ND):141
Clamp (NC), 0, 0.0001, 0.000613252%, 99.2865%, 0, 1, Delegate/Clamp (NC):142
Convolution (NHWC, F32) IGEMM, 0.08, 0.0693, 0.424984%, 99.7115%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:143
Static Reshape (NC), 0.001, 0.00095, 0.0058259%, 99.7173%, 0, 1, Delegate/Static Reshape (NC):144
Convolution (NHWC, F32) IGEMM, 0.045, 0.04025, 0.246834%, 99.9641%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:145
Static Reshape (NC), 0, 0, 0%, 99.9641%, 0, 1, Delegate/Static Reshape (NC):146
Convolution (NHWC, F32) IGEMM, 0.004, 0.0047, 0.0288229%, 99.993%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:147
Sigmoid (NC), 0.002, 0.00115, 0.0070524%, 100%, 0, 1, Delegate/Sigmoid (NC):148
Static Reshape (NC), 0, 0, 0%, 100%, 0, 1, Delegate/Static Reshape (NC):149

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NHWC, F32) IGEMM, 0.802, 0.68645, 4.20967%, 4.20967%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:93
Fully Connected (NC, F32) GEMM, 0.603, 0.4863, 2.98225%, 7.19192%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:3
Fully Connected (NC, F32) GEMM, 0.465, 0.4433, 2.71855%, 9.91047%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:96
Convolution (NHWC, F32) DWConv, 0.47, 0.4141, 2.53948%, 12.4499%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:18
Convolution (NHWC, F32) DWConv, 0.478, 0.40565, 2.48766%, 14.9376%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:9
Convolution (NHWC, F32) DWConv, 0.445, 0.4004, 2.45546%, 17.3931%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:89
Convolution (NHWC, F32) DWConv, 0.449, 0.3977, 2.4389%, 19.832%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:85
Convolution (NHWC, F32) IGEMM, 0.506, 0.3866, 2.37083%, 22.2028%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:0
Fully Connected (NC, F32) GEMM, 0.448, 0.375, 2.2997%, 24.5025%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:12
Fully Connected (NC, F32) GEMM, 0.441, 0.37405, 2.29387%, 26.7964%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:8

Number of nodes executed: 150
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
Fully Connected (NC, F32) GEMM, 53, 9.265, 57.0294%, 57.0294%, 0, 53
Convolution (NHWC, F32) DWConv, 38, 4.98, 30.6537%, 87.6831%, 0, 38
Convolution (NHWC, F32) IGEMM, 5, 1.185, 7.2941%, 94.9772%, 0, 5
Resize Bilinear (NHWC), 5, 0.376, 2.31442%, 97.2916%, 0, 5
Add (ND), 28, 0.319, 1.96356%, 99.2552%, 0, 28
Clamp (NC), 15, 0.116, 0.714022%, 99.9692%, 0, 15
Max Pooling (NHWC, F32), 2, 0.004, 0.0246214%, 99.9938%, 0, 2
Sigmoid (NC), 1, 0.001, 0.00615536%, 100%, 0, 1
Static Reshape (NC), 3, 0, 0%, 100%, 0, 3

Timings (microseconds): count=20 first=18491 curr=15352 min=15352 max=18491 avg=16306.5 std=793
Memory (bytes): count=0
150 nodes observed


