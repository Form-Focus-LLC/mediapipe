Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 24.621, 24.621, 44.2585%, 44.2585%, 8732, 1, ModifyGraphWithDelegate/0
AllocateTensors, 31.009, 31.009, 55.7415%, 100%, 20984, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
AllocateTensors, 31.009, 31.009, 55.7415%, 55.7415%, 20984, 1, AllocateTensors/0
ModifyGraphWithDelegate, 24.621, 24.621, 44.2585%, 100%, 8732, 1, ModifyGraphWithDelegate/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
AllocateTensors, 1, 31.009, 55.7415%, 55.7415%, 20984, 1
ModifyGraphWithDelegate, 1, 24.621, 44.2585%, 100%, 8732, 1

Timings (microseconds): count=1 curr=55630
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NHWC, F32) IGEMM, 0.841, 0.4256, 4.03466%, 4.03466%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:0
Convolution (NHWC, F32) DWConv, 0.36, 0.2876, 2.72643%, 6.76109%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:1
Fully Connected (NC, F32) GEMM, 0.137, 0.0966, 0.915761%, 7.67685%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:2
Fully Connected (NC, F32) GEMM, 0.195, 0.1474, 1.39734%, 9.07419%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:3
Convolution (NHWC, F32) DWConv, 0.136, 0.1082, 1.02573%, 10.0999%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:4
Fully Connected (NC, F32) GEMM, 0.065, 0.04615, 0.437499%, 10.5374%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:5
Add (ND), 0.021, 0.01535, 0.145517%, 10.6829%, 0, 1, Delegate/Add (ND):6
Clamp (NC), 0.013, 0.0096, 0.0910073%, 10.7739%, 0, 1, Delegate/Clamp (NC):7
Convolution (NHWC, F32) DWConv, 0.147, 0.11835, 1.12195%, 11.8959%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:8
Fully Connected (NC, F32) GEMM, 0.075, 0.05965, 0.565478%, 12.4614%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:9
Fully Connected (NC, F32) GEMM, 0.246, 0.1911, 1.81161%, 14.273%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:10
Convolution (NHWC, F32) DWConv, 0.349, 0.28165, 2.67002%, 16.943%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:11
Fully Connected (NC, F32) GEMM, 0.199, 0.15625, 1.48124%, 18.4242%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:12
Add (ND), 0.034, 0.0135, 0.127979%, 18.5522%, 0, 1, Delegate/Add (ND):13
Fully Connected (NC, F32) GEMM, 0.403, 0.20275, 1.92206%, 20.4743%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:14
Convolution (NHWC, F32) DWConv, 0.063, 0.05305, 0.50291%, 20.9772%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:15
Fully Connected (NC, F32) GEMM, 0.078, 0.06165, 0.584438%, 21.5616%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:16
Convolution (NHWC, F32) DWConv, 0.277, 0.2189, 2.07516%, 23.6368%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:17
Fully Connected (NC, F32) GEMM, 0.078, 0.0604, 0.572588%, 24.2094%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:18
Fully Connected (NC, F32) GEMM, 0.125, 0.0984, 0.932825%, 25.1422%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:19
Convolution (NHWC, F32) DWConv, 0.396, 0.3023, 2.86578%, 28.008%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:20
Fully Connected (NC, F32) GEMM, 0.115, 0.092, 0.872154%, 28.8801%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:21
Add (ND), 0.004, 0.003, 0.0284398%, 28.9086%, 0, 1, Delegate/Add (ND):22
Fully Connected (NC, F32) GEMM, 0.123, 0.09805, 0.929507%, 29.8381%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:23
Convolution (NHWC, F32) DWConv, 0.032, 0.02315, 0.21946%, 30.0575%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:24
Fully Connected (NC, F32) GEMM, 0.029, 0.0217, 0.205715%, 30.2633%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:25
Convolution (NHWC, F32) DWConv, 0.052, 0.03595, 0.340804%, 30.6041%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:26
Fully Connected (NC, F32) GEMM, 0.053, 0.03955, 0.374931%, 30.979%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:27
Fully Connected (NC, F32) GEMM, 0.09, 0.0697, 0.660751%, 31.6397%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:28
Convolution (NHWC, F32) DWConv, 0.066, 0.0472, 0.447453%, 32.0872%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:29
Fully Connected (NC, F32) GEMM, 0.089, 0.0674, 0.638947%, 32.7261%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:30
Add (ND), 0.004, 0.0024, 0.0227518%, 32.7489%, 0, 1, Delegate/Add (ND):31
Fully Connected (NC, F32) GEMM, 0.094, 0.07025, 0.665965%, 33.4149%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:32
Convolution (NHWC, F32) DWConv, 0.083, 0.05095, 0.483002%, 33.8979%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:33
Fully Connected (NC, F32) GEMM, 0.092, 0.0705, 0.668335%, 34.5662%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:34
Add (ND), 0.006, 0.0024, 0.0227518%, 34.589%, 0, 1, Delegate/Add (ND):35
Fully Connected (NC, F32) GEMM, 0.095, 0.07195, 0.682081%, 35.271%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:36
Convolution (NHWC, F32) DWConv, 0.205, 0.1469, 1.3926%, 36.6636%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:37
Fully Connected (NC, F32) GEMM, 0.134, 0.11475, 1.08782%, 37.7515%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:38
Fully Connected (NC, F32) GEMM, 0.182, 0.1369, 1.2978%, 39.0493%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:39
Convolution (NHWC, F32) DWConv, 0.256, 0.1994, 1.8903%, 40.9396%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:40
Fully Connected (NC, F32) GEMM, 0.178, 0.14115, 1.33809%, 42.2776%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:41
Add (ND), 0.006, 0.0031, 0.0293878%, 42.307%, 0, 1, Delegate/Add (ND):42
Fully Connected (NC, F32) GEMM, 0.181, 0.13725, 1.30112%, 43.6082%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:43
Convolution (NHWC, F32) DWConv, 0.262, 0.2025, 1.91969%, 45.5278%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:44
Fully Connected (NC, F32) GEMM, 0.193, 0.1438, 1.36321%, 46.8911%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:45
Add (ND), 0.006, 0.0029, 0.0274918%, 46.9185%, 0, 1, Delegate/Add (ND):46
Fully Connected (NC, F32) GEMM, 0.175, 0.13775, 1.30586%, 48.2244%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:47
Convolution (NHWC, F32) DWConv, 0.022, 0.01375, 0.130349%, 48.3548%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:48
Fully Connected (NC, F32) GEMM, 0.018, 0.0131, 0.124187%, 48.4789%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:49
Convolution (NHWC, F32) DWConv, 0.1, 0.0591, 0.560264%, 49.0392%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:50
Fully Connected (NC, F32) GEMM, 0.126, 0.08595, 0.8148%, 49.854%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:51
Fully Connected (NC, F32) GEMM, 0.187, 0.1316, 1.24756%, 51.1016%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:52
Convolution (NHWC, F32) DWConv, 0.14, 0.10565, 1.00155%, 52.1031%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:53
Fully Connected (NC, F32) GEMM, 0.161, 0.11805, 1.11911%, 53.2222%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:54
Add (ND), 0.004, 0.00215, 0.0203819%, 53.2426%, 0, 1, Delegate/Add (ND):55
Fully Connected (NC, F32) GEMM, 0.181, 0.13625, 1.29164%, 54.5343%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:56
Convolution (NHWC, F32) DWConv, 0.133, 0.10415, 0.987335%, 55.5216%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:57
Fully Connected (NC, F32) GEMM, 0.168, 0.1231, 1.16698%, 56.6886%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:58
Add (ND), 0.006, 0.0014, 0.0132719%, 56.7018%, 0, 1, Delegate/Add (ND):59
Fully Connected (NC, F32) GEMM, 0.178, 0.1287, 1.22007%, 57.9219%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:60
Convolution (NHWC, F32) DWConv, 0.13, 0.1026, 0.972641%, 58.8945%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:61
Fully Connected (NC, F32) GEMM, 0.154, 0.11445, 1.08498%, 59.9795%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:62
Add (ND), 0.001, 0.00145, 0.0137459%, 59.9933%, 0, 1, Delegate/Add (ND):63
Fully Connected (NC, F32) GEMM, 0.172, 0.1293, 1.22576%, 61.219%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:64
Convolution (NHWC, F32) DWConv, 0.046, 0.03365, 0.319%, 61.538%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:65
Convolution (NHWC, F32) DWConv, 0.044, 0.03485, 0.330376%, 61.8684%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:66
Fully Connected (NC, F32) GEMM, 0.059, 0.0418, 0.396261%, 62.2647%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:67
Resize Bilinear (NHWC), 0.011, 0.0083, 0.0786834%, 62.3433%, 0, 1, Delegate/Resize Bilinear (NHWC):68
Add (ND), 0.002, 0.00075, 0.00710995%, 62.3505%, 0, 1, Delegate/Add (ND):69
Resize Bilinear (NHWC), 0.018, 0.01145, 0.108545%, 62.459%, 0, 1, Delegate/Resize Bilinear (NHWC):70
Add (ND), 0.006, 0.00455, 0.0431337%, 62.5021%, 0, 1, Delegate/Add (ND):71
Resize Bilinear (NHWC), 0.053, 0.0403, 0.382041%, 62.8842%, 0, 1, Delegate/Resize Bilinear (NHWC):72
Add (ND), 0.042, 0.0301, 0.285346%, 63.1695%, 0, 1, Delegate/Add (ND):73
Convolution (NHWC, F32) DWConv, 0.124, 0.09865, 0.935195%, 64.1047%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:74
Fully Connected (NC, F32) GEMM, 0.044, 0.0335, 0.317578%, 64.4223%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:75
Resize Bilinear (NHWC), 0.125, 0.07125, 0.675445%, 65.0977%, 0, 1, Delegate/Resize Bilinear (NHWC):76
Add (ND), 0.035, 0.02935, 0.278236%, 65.376%, 0, 1, Delegate/Add (ND):77
Convolution (NHWC, F32) DWConv, 0.138, 0.10915, 1.03473%, 66.4107%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:78
Fully Connected (NC, F32) GEMM, 0.058, 0.0445, 0.421857%, 66.8326%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:79
Add (ND), 0.02, 0.01665, 0.157841%, 66.9904%, 0, 1, Delegate/Add (ND):80
Clamp (NC), 0.016, 0.0132, 0.125135%, 67.1155%, 0, 1, Delegate/Clamp (NC):81
Convolution (NHWC, F32) DWConv, 0.139, 0.10885, 1.03189%, 68.1474%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:82
Fully Connected (NC, F32) GEMM, 0.054, 0.04295, 0.407163%, 68.5546%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:83
Add (ND), 0.02, 0.0169, 0.160211%, 68.7148%, 0, 1, Delegate/Add (ND):84
Clamp (NC), 0.011, 0.00885, 0.0838974%, 68.7987%, 0, 1, Delegate/Clamp (NC):85
Resize Bilinear (NHWC), 0.454, 0.26835, 2.54394%, 71.3426%, 0, 1, Delegate/Resize Bilinear (NHWC):86
Convolution (NHWC, F32) DWConv, 0.543, 0.41865, 3.96877%, 75.3114%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:87
Fully Connected (NC, F32) GEMM, 0.511, 0.2763, 2.6193%, 77.9307%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:88
Add (ND), 0.107, 0.07955, 0.754129%, 78.6849%, 0, 1, Delegate/Add (ND):89
Clamp (NC), 0.08, 0.06445, 0.610982%, 79.2958%, 0, 1, Delegate/Clamp (NC):90
Convolution (NHWC, F32) DWConv, 0.527, 0.4242, 4.02139%, 83.3172%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:91
Fully Connected (NC, F32) GEMM, 0.235, 0.18705, 1.77322%, 85.0904%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:92
Add (ND), 0.106, 0.08635, 0.818592%, 85.909%, 0, 1, Delegate/Add (ND):93
Clamp (NC), 0.053, 0.0416, 0.394365%, 86.3034%, 0, 1, Delegate/Clamp (NC):94
Convolution (NHWC, F32) IGEMM, 1.018, 0.7382, 6.99809%, 93.3015%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:95
Fully Connected (NC, F32) GEMM, 0.254, 0.16835, 1.59595%, 94.8974%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:96
Convolution (NHWC, F32) DWConv, 0.057, 0.0385, 0.364977%, 95.2624%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:97
Fully Connected (NC, F32) GEMM, 0.288, 0.21565, 2.04435%, 97.3068%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:98
Convolution (NHWC, F32) DWConv, 0.029, 0.00755, 0.0715735%, 97.3783%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:99
Fully Connected (NC, F32) GEMM, 0.055, 0.0388, 0.367821%, 97.7461%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:100
Max Pooling (NHWC, F32), 0.009, 0.0042, 0.0398157%, 97.786%, 0, 1, Delegate/Max Pooling (NHWC	 F32):101
Add (ND), 0.001, 0.00025, 0.00236998%, 97.7883%, 0, 1, Delegate/Add (ND):102
Clamp (NC), 0.001, 0.0001, 0.000947993%, 97.7893%, 0, 1, Delegate/Clamp (NC):103
Convolution (NHWC, F32) DWConv, 0.006, 0.0036, 0.0341278%, 97.8234%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:104
Fully Connected (NC, F32) GEMM, 0.051, 0.03665, 0.347439%, 98.1708%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:105
Add (ND), 0.002, 0.00015, 0.00142199%, 98.1723%, 0, 1, Delegate/Add (ND):106
Clamp (NC), 0.001, 0.00025, 0.00236998%, 98.1746%, 0, 1, Delegate/Clamp (NC):107
Convolution (NHWC, F32) DWConv, 0.006, 0.0034, 0.0322318%, 98.2069%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:108
Fully Connected (NC, F32) GEMM, 0.051, 0.0359, 0.34033%, 98.5472%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:109
Add (ND), 0.001, 0.00015, 0.00142199%, 98.5486%, 0, 1, Delegate/Add (ND):110
Clamp (NC), 0.001, 5e-05, 0.000473997%, 98.5491%, 0, 1, Delegate/Clamp (NC):111
Convolution (NHWC, F32) DWConv, 0.005, 0.00195, 0.0184859%, 98.5676%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:112
Fully Connected (NC, F32) GEMM, 0.032, 0.0179, 0.169691%, 98.7373%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:113
Max Pooling (NHWC, F32), 0.002, 0.0005, 0.00473997%, 98.742%, 0, 1, Delegate/Max Pooling (NHWC	 F32):114
Add (ND), 0.001, 5e-05, 0.000473997%, 98.7425%, 0, 1, Delegate/Add (ND):115
Clamp (NC), 0.001, 0.0001, 0.000947993%, 98.7434%, 0, 1, Delegate/Clamp (NC):116
Convolution (NHWC, F32) DWConv, 0.005, 0.0021, 0.0199079%, 98.7633%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:117
Fully Connected (NC, F32) GEMM, 0.028, 0.01445, 0.136985%, 98.9003%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:118
Add (ND), 0, 0, 0%, 98.9003%, 0, 1, Delegate/Add (ND):119
Clamp (NC), 0, 0, 0%, 98.9003%, 0, 1, Delegate/Clamp (NC):120
Convolution (NHWC, F32) DWConv, 0.004, 0.0016, 0.0151679%, 98.9155%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:121
Fully Connected (NC, F32) GEMM, 0.024, 0.01375, 0.130349%, 99.0458%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:122
Add (ND), 0, 0, 0%, 99.0458%, 0, 1, Delegate/Add (ND):123
Clamp (NC), 0, 0, 0%, 99.0458%, 0, 1, Delegate/Clamp (NC):124
Convolution (NHWC, F32) DWConv, 0.004, 0.0019, 0.0180119%, 99.0639%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:125
Fully Connected (NC, F32) GEMM, 0.026, 0.01335, 0.126557%, 99.1904%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:126
Add (ND), 0, 5e-05, 0.000473997%, 99.1909%, 0, 1, Delegate/Add (ND):127
Clamp (NC), 0, 0, 0%, 99.1909%, 0, 1, Delegate/Clamp (NC):128
Convolution (NHWC, F32) IGEMM, 0.09, 0.04955, 0.469731%, 99.6606%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:129
Static Reshape (NC), 0.003, 0.00065, 0.00616196%, 99.6668%, 0, 1, Delegate/Static Reshape (NC):130
Convolution (NHWC, F32) IGEMM, 0.052, 0.03135, 0.297196%, 99.964%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:131
Static Reshape (NC), 0, 5e-05, 0.000473997%, 99.9644%, 0, 1, Delegate/Static Reshape (NC):132
Convolution (NHWC, F32) IGEMM, 0.007, 0.00235, 0.0222778%, 99.9867%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:133
Sigmoid (NC), 0.005, 0.00135, 0.0127979%, 99.9995%, 0, 1, Delegate/Sigmoid (NC):134
Static Reshape (NC), 0, 5e-05, 0.000473997%, 100%, 0, 1, Delegate/Static Reshape (NC):135

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NHWC, F32) IGEMM, 1.018, 0.7382, 6.99809%, 6.99809%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:95
Convolution (NHWC, F32) IGEMM, 0.841, 0.4256, 4.03466%, 11.0327%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:0
Convolution (NHWC, F32) DWConv, 0.527, 0.4242, 4.02139%, 15.0541%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:91
Convolution (NHWC, F32) DWConv, 0.543, 0.41865, 3.96877%, 19.0229%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:87
Convolution (NHWC, F32) DWConv, 0.396, 0.3023, 2.86578%, 21.8887%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:20
Convolution (NHWC, F32) DWConv, 0.36, 0.2876, 2.72643%, 24.6151%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:1
Convolution (NHWC, F32) DWConv, 0.349, 0.28165, 2.67002%, 27.2851%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:11
Fully Connected (NC, F32) GEMM, 0.511, 0.2763, 2.6193%, 29.9044%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:88
Resize Bilinear (NHWC), 0.454, 0.26835, 2.54394%, 32.4484%, 0, 1, Delegate/Resize Bilinear (NHWC):86
Convolution (NHWC, F32) DWConv, 0.277, 0.2189, 2.07516%, 34.5235%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:17

Number of nodes executed: 136
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
Fully Connected (NC, F32) GEMM, 49, 4.67, 44.5228%, 44.5228%, 0, 49
Convolution (NHWC, F32) DWConv, 34, 3.732, 35.5801%, 80.103%, 0, 34
Convolution (NHWC, F32) IGEMM, 5, 1.245, 11.8696%, 91.9725%, 0, 5
Resize Bilinear (NHWC), 5, 0.398, 3.79445%, 95.767%, 0, 5
Add (ND), 25, 0.304, 2.89827%, 98.6653%, 0, 25
Clamp (NC), 12, 0.135, 1.28706%, 99.9523%, 0, 12
Max Pooling (NHWC, F32), 2, 0.004, 0.0381352%, 99.9905%, 0, 2
Sigmoid (NC), 1, 0.001, 0.0095338%, 100%, 0, 1
Static Reshape (NC), 3, 0, 0%, 100%, 0, 3

Timings (microseconds): count=20 first=14725 curr=9796 min=9729 max=14725 avg=10548.6 std=1254
Memory (bytes): count=0
136 nodes observed


