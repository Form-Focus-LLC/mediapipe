Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 109.788, 109.788, 86.6519%, 86.6519%, 77988, 1, ModifyGraphWithDelegate/0
AllocateTensors, 16.912, 16.912, 13.3481%, 100%, 25156, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 109.788, 109.788, 86.6519%, 86.6519%, 77988, 1, ModifyGraphWithDelegate/0
AllocateTensors, 16.912, 16.912, 13.3481%, 100%, 25156, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 109.788, 86.6519%, 86.6519%, 77988, 1
AllocateTensors, 1, 16.912, 13.3481%, 100%, 25156, 1

Timings (microseconds): count=1 curr=126700
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Convolution (NHWC, F32) IGEMM, 0.414, 0.4045, 0.622307%, 0.622307%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:0
Convolution (NHWC, F32) DWConv, 0.263, 0.26495, 0.407615%, 1.02992%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:1
Fully Connected (NC, F32) GEMM, 0.318, 0.2872, 0.441845%, 1.47177%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:2
Fully Connected (NC, F32) GEMM, 1.057, 1.07515, 1.65407%, 3.12584%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:3
Convolution (NHWC, F32) DWConv, 0.267, 0.26805, 0.412384%, 3.53823%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:4
Fully Connected (NC, F32) GEMM, 0.1, 0.0964, 0.148307%, 3.68653%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:5
Convolution (NHWC, F32) DWConv, 0.335, 0.3367, 0.517999%, 4.20453%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:6
Fully Connected (NC, F32) GEMM, 0.294, 0.2931, 0.450922%, 4.65545%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:7
Fully Connected (NC, F32) GEMM, 0.403, 0.40545, 0.623768%, 5.27922%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:8
Convolution (NHWC, F32) DWConv, 0.353, 0.3644, 0.560615%, 5.83984%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:9
Fully Connected (NC, F32) GEMM, 0.385, 0.38835, 0.597461%, 6.4373%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:10
Add (ND), 0.031, 0.02945, 0.0453076%, 6.48261%, 0, 1, Delegate/Add (ND):11
Fully Connected (NC, F32) GEMM, 0.646, 0.6168, 0.948922%, 7.43153%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:12
Convolution (NHWC, F32) DWConv, 0.54, 0.54675, 0.841153%, 8.27268%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:13
Fully Connected (NC, F32) GEMM, 0.604, 0.6071, 0.933999%, 9.20668%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:14
Add (ND), 0.033, 0.03195, 0.0491538%, 9.25583%, 0, 1, Delegate/Add (ND):15
Fully Connected (NC, F32) GEMM, 0.611, 0.6143, 0.945075%, 10.2009%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:16
Convolution (NHWC, F32) DWConv, 0.54, 0.54165, 0.833306%, 11.0342%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:17
Fully Connected (NC, F32) GEMM, 0.594, 0.60295, 0.927614%, 11.9618%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:18
Add (ND), 0.028, 0.0282, 0.0433845%, 12.0052%, 0, 1, Delegate/Add (ND):19
Fully Connected (NC, F32) GEMM, 0.608, 0.6101, 0.938614%, 12.9438%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:20
Convolution (NHWC, F32) DWConv, 0.092, 0.092, 0.141538%, 13.0854%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:21
Fully Connected (NC, F32) GEMM, 0.152, 0.1534, 0.236%, 13.3214%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:22
Convolution (NHWC, F32) DWConv, 0.532, 0.51655, 0.794691%, 14.1161%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:23
Fully Connected (NC, F32) GEMM, 0.261, 0.2633, 0.405076%, 14.5211%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:24
Fully Connected (NC, F32) GEMM, 0.458, 0.46125, 0.709614%, 15.2307%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:25
Convolution (NHWC, F32) DWConv, 0.769, 0.73905, 1.137%, 16.3677%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:26
Fully Connected (NC, F32) GEMM, 0.46, 0.4592, 0.70646%, 17.0742%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:27
Add (ND), 0.01, 0.01445, 0.0222307%, 17.0964%, 0, 1, Delegate/Add (ND):28
Fully Connected (NC, F32) GEMM, 0.473, 0.45895, 0.706076%, 17.8025%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:29
Convolution (NHWC, F32) DWConv, 0.725, 0.7177, 1.10415%, 18.9067%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:30
Fully Connected (NC, F32) GEMM, 0.495, 0.4583, 0.705076%, 19.6117%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:31
Add (ND), 0.011, 0.0113, 0.0173846%, 19.6291%, 0, 1, Delegate/Add (ND):32
Fully Connected (NC, F32) GEMM, 0.45, 0.4612, 0.709537%, 20.3387%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:33
Convolution (NHWC, F32) DWConv, 0.705, 0.72335, 1.11284%, 21.4515%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:34
Fully Connected (NC, F32) GEMM, 0.443, 0.45235, 0.695922%, 22.1474%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:35
Add (ND), 0.01, 0.0115, 0.0176923%, 22.1651%, 0, 1, Delegate/Add (ND):36
Fully Connected (NC, F32) GEMM, 0.456, 0.4581, 0.704768%, 22.8699%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:37
Convolution (NHWC, F32) DWConv, 0.038, 0.04525, 0.0696153%, 22.9395%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:38
Fully Connected (NC, F32) GEMM, 0.067, 0.06685, 0.102846%, 23.0423%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:39
Convolution (NHWC, F32) DWConv, 0.036, 0.03685, 0.0566922%, 23.099%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:40
Fully Connected (NC, F32) GEMM, 0.132, 0.1328, 0.204307%, 23.3033%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:41
Convolution (NHWC, F32) DWConv, 0.069, 0.06665, 0.102538%, 23.4059%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:42
Fully Connected (NC, F32) GEMM, 0.247, 0.2441, 0.375538%, 23.7814%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:43
Fully Connected (NC, F32) GEMM, 0.491, 0.48465, 0.745614%, 24.527%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:44
Convolution (NHWC, F32) DWConv, 0.129, 0.12905, 0.198538%, 24.7256%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:45
Fully Connected (NC, F32) GEMM, 0.516, 0.4655, 0.716153%, 25.4417%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:46
Add (ND), 0.006, 0.013, 0.02%, 25.4617%, 0, 1, Delegate/Add (ND):47
Fully Connected (NC, F32) GEMM, 0.489, 0.4718, 0.725845%, 26.1876%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:48
Convolution (NHWC, F32) DWConv, 0.132, 0.1312, 0.201846%, 26.3894%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:49
Fully Connected (NC, F32) GEMM, 0.468, 0.4628, 0.711999%, 27.1014%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:50
Add (ND), 0.03, 0.0141, 0.0216923%, 27.1231%, 0, 1, Delegate/Add (ND):51
Fully Connected (NC, F32) GEMM, 0.483, 0.4733, 0.728153%, 27.8513%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:52
Convolution (NHWC, F32) DWConv, 0.13, 0.12895, 0.198384%, 28.0496%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:53
Fully Connected (NC, F32) GEMM, 0.465, 0.4629, 0.712153%, 28.7618%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:54
Add (ND), 0.003, 0.00525, 0.00807691%, 28.7699%, 0, 1, Delegate/Add (ND):55
Fully Connected (NC, F32) GEMM, 0.499, 0.48375, 0.74423%, 29.5141%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:56
Convolution (NHWC, F32) DWConv, 0.132, 0.1316, 0.202461%, 29.7166%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:57
Fully Connected (NC, F32) GEMM, 0.461, 0.4648, 0.715076%, 30.4316%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:58
Add (ND), 0.003, 0.00595, 0.00915383%, 30.4408%, 0, 1, Delegate/Add (ND):59
Fully Connected (NC, F32) GEMM, 0.481, 0.4883, 0.75123%, 31.192%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:60
Convolution (NHWC, F32) DWConv, 0.13, 0.13115, 0.201769%, 31.3938%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:61
Fully Connected (NC, F32) GEMM, 0.474, 0.464, 0.713845%, 32.1076%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:62
Add (ND), 0.004, 0.00335, 0.00515384%, 32.1128%, 0, 1, Delegate/Add (ND):63
Fully Connected (NC, F32) GEMM, 0.482, 0.49375, 0.759614%, 32.8724%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:64
Convolution (NHWC, F32) DWConv, 0.437, 0.4434, 0.682153%, 33.5546%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:65
Fully Connected (NC, F32) GEMM, 0.69, 0.66895, 1.02915%, 34.5837%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:66
Fully Connected (NC, F32) GEMM, 1.032, 1.0228, 1.57354%, 36.1573%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:67
Convolution (NHWC, F32) DWConv, 0.65, 0.6535, 1.00538%, 37.1626%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:68
Fully Connected (NC, F32) GEMM, 1.012, 0.97585, 1.50131%, 38.6639%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:69
Add (ND), 0.009, 0.0093, 0.0143077%, 38.6782%, 0, 1, Delegate/Add (ND):70
Fully Connected (NC, F32) GEMM, 0.975, 0.9789, 1.506%, 40.1842%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:71
Convolution (NHWC, F32) DWConv, 0.652, 0.66445, 1.02223%, 41.2065%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:72
Fully Connected (NC, F32) GEMM, 1.016, 0.98135, 1.50977%, 42.7162%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:73
Add (ND), 0.007, 0.0122, 0.0187692%, 42.735%, 0, 1, Delegate/Add (ND):74
Fully Connected (NC, F32) GEMM, 0.983, 0.98275, 1.51192%, 44.2469%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:75
Convolution (NHWC, F32) DWConv, 0.657, 0.67585, 1.03977%, 45.2867%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:76
Fully Connected (NC, F32) GEMM, 0.982, 0.9646, 1.484%, 46.7707%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:77
Add (ND), 0.025, 0.0158, 0.0243077%, 46.795%, 0, 1, Delegate/Add (ND):78
Fully Connected (NC, F32) GEMM, 0.972, 0.9858, 1.51661%, 48.3116%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:79
Convolution (NHWC, F32) DWConv, 0.648, 0.66555, 1.02392%, 49.3355%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:80
Fully Connected (NC, F32) GEMM, 1.014, 0.9722, 1.49569%, 50.8312%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:81
Add (ND), 0.007, 0.00705, 0.0108461%, 50.8421%, 0, 1, Delegate/Add (ND):82
Fully Connected (NC, F32) GEMM, 0.966, 0.98635, 1.51746%, 52.3595%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:83
Convolution (NHWC, F32) DWConv, 0.648, 0.66505, 1.02315%, 53.3827%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:84
Fully Connected (NC, F32) GEMM, 0.961, 0.9588, 1.47507%, 54.8578%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:85
Add (ND), 0.007, 0.01225, 0.0188461%, 54.8766%, 0, 1, Delegate/Add (ND):86
Fully Connected (NC, F32) GEMM, 0.994, 0.99265, 1.52715%, 56.4038%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:87
Convolution (NHWC, F32) DWConv, 0.034, 0.03275, 0.0503845%, 56.4541%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:88
Fully Connected (NC, F32) GEMM, 0.056, 0.0541, 0.0832306%, 56.5374%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:89
Convolution (NHWC, F32) DWConv, 0.032, 0.03325, 0.0511538%, 56.5885%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:90
Fully Connected (NC, F32) GEMM, 0.205, 0.209, 0.321538%, 56.9101%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:91
Convolution (NHWC, F32) DWConv, 0.179, 0.17675, 0.271923%, 57.182%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:92
Fully Connected (NC, F32) GEMM, 0.486, 0.4809, 0.739845%, 57.9218%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:93
Fully Connected (NC, F32) GEMM, 0.992, 0.95405, 1.46777%, 59.3896%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:94
Convolution (NHWC, F32) DWConv, 0.275, 0.27485, 0.422846%, 59.8125%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:95
Fully Connected (NC, F32) GEMM, 0.845, 0.8328, 1.28123%, 61.0937%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:96
Add (ND), 0.006, 0.00795, 0.0122308%, 61.1059%, 0, 1, Delegate/Add (ND):97
Fully Connected (NC, F32) GEMM, 0.955, 0.9211, 1.41707%, 62.523%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:98
Convolution (NHWC, F32) DWConv, 0.277, 0.27825, 0.428076%, 62.9511%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:99
Fully Connected (NC, F32) GEMM, 0.84, 0.8366, 1.28707%, 64.2381%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:100
Add (ND), 0.009, 0.01095, 0.0168461%, 64.255%, 0, 1, Delegate/Add (ND):101
Fully Connected (NC, F32) GEMM, 0.931, 0.91655, 1.41007%, 65.6651%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:102
Convolution (NHWC, F32) DWConv, 0.269, 0.2789, 0.429076%, 66.0941%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:103
Fully Connected (NC, F32) GEMM, 0.83, 0.8274, 1.27292%, 67.3671%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:104
Add (ND), 0.005, 0.0069, 0.0106154%, 67.3777%, 0, 1, Delegate/Add (ND):105
Fully Connected (NC, F32) GEMM, 0.977, 0.92335, 1.42054%, 68.7982%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:106
Convolution (NHWC, F32) DWConv, 0.274, 0.28285, 0.435153%, 69.2334%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:107
Fully Connected (NC, F32) GEMM, 0.819, 0.8343, 1.28354%, 70.5169%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:108
Add (ND), 0.025, 0.01385, 0.0213077%, 70.5382%, 0, 1, Delegate/Add (ND):109
Fully Connected (NC, F32) GEMM, 0.931, 0.9089, 1.39831%, 71.9365%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:110
Convolution (NHWC, F32) DWConv, 0.275, 0.28, 0.430769%, 72.3673%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:111
Fully Connected (NC, F32) GEMM, 0.839, 0.83975, 1.29192%, 73.6592%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:112
Add (ND), 0.004, 0.00635, 0.00976922%, 73.669%, 0, 1, Delegate/Add (ND):113
Fully Connected (NC, F32) GEMM, 1.003, 0.93875, 1.44423%, 75.1132%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:114
Convolution (NHWC, F32) DWConv, 0.293, 0.29555, 0.454692%, 75.5679%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:115
Fully Connected (NC, F32) GEMM, 0.818, 0.8445, 1.29923%, 76.8671%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:116
Add (ND), 0.006, 0.00995, 0.0153077%, 76.8824%, 0, 1, Delegate/Add (ND):117
Fully Connected (NC, F32) GEMM, 0.934, 0.9408, 1.44738%, 78.3298%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:118
Convolution (NHWC, F32) DWConv, 0.267, 0.28165, 0.433307%, 78.7631%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:119
Fully Connected (NC, F32) GEMM, 0.864, 0.8537, 1.31338%, 80.0765%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:120
Add (ND), 0.028, 0.0073, 0.0112308%, 80.0877%, 0, 1, Delegate/Add (ND):121
Fully Connected (NC, F32) GEMM, 0.95, 0.9352, 1.43877%, 81.5265%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:122
Convolution (NHWC, F32) DWConv, 0.104, 0.10875, 0.167307%, 81.6938%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:123
Convolution (NHWC, F32) DWConv, 0.102, 0.10605, 0.163154%, 81.8569%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:124
Fully Connected (NC, F32) GEMM, 0.158, 0.1629, 0.250615%, 82.1076%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:125
Resize Bilinear (NHWC), 0.009, 0.00925, 0.0142307%, 82.1218%, 0, 1, Delegate/Resize Bilinear (NHWC):126
Add (ND), 0.005, 0.00465, 0.00715384%, 82.129%, 0, 1, Delegate/Add (ND):127
Resize Bilinear (NHWC), 0.018, 0.0184, 0.0283076%, 82.1573%, 0, 1, Delegate/Resize Bilinear (NHWC):128
Add (ND), 0.019, 0.01885, 0.029%, 82.1863%, 0, 1, Delegate/Add (ND):129
Resize Bilinear (NHWC), 0.065, 0.0656, 0.100923%, 82.2872%, 0, 1, Delegate/Resize Bilinear (NHWC):130
Add (ND), 0.077, 0.0738, 0.113538%, 82.4007%, 0, 1, Delegate/Add (ND):131
Convolution (NHWC, F32) DWConv, 0.046, 0.04355, 0.0669999%, 82.4677%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:132
Fully Connected (NC, F32) GEMM, 0.116, 0.11825, 0.181923%, 82.6496%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:133
Convolution (NHWC, F32) DWConv, 0.131, 0.1315, 0.202307%, 82.8519%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:134
Fully Connected (NC, F32) GEMM, 0.043, 0.04285, 0.065923%, 82.9179%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:135
Resize Bilinear (NHWC), 0.058, 0.0594, 0.0913845%, 83.0093%, 0, 1, Delegate/Resize Bilinear (NHWC):136
Add (ND), 0.048, 0.04745, 0.0729999%, 83.0823%, 0, 1, Delegate/Add (ND):137
Convolution (NHWC, F32) DWConv, 0.102, 0.10225, 0.157307%, 83.2396%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:138
Fully Connected (NC, F32) GEMM, 0.047, 0.0491, 0.0755383%, 83.3151%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:139
Add (ND), 0.021, 0.02025, 0.0311538%, 83.3463%, 0, 1, Delegate/Add (ND):140
Clamp (NC), 0.009, 0.0102, 0.0156923%, 83.362%, 0, 1, Delegate/Clamp (NC):141
Convolution (NHWC, F32) DWConv, 0.099, 0.09835, 0.151307%, 83.5133%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:142
Fully Connected (NC, F32) GEMM, 0.043, 0.04375, 0.0673076%, 83.5806%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:143
Add (ND), 0.017, 0.01675, 0.0257692%, 83.6063%, 0, 1, Delegate/Add (ND):144
Clamp (NC), 0.009, 0.0088, 0.0135384%, 83.6199%, 0, 1, Delegate/Clamp (NC):145
Resize Bilinear (NHWC), 0.24, 0.2396, 0.368615%, 83.9885%, 0, 1, Delegate/Resize Bilinear (NHWC):146
Convolution (NHWC, F32) DWConv, 0.394, 0.39945, 0.614538%, 84.603%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:147
Fully Connected (NC, F32) GEMM, 0.21, 0.2075, 0.31923%, 84.9223%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:148
Add (ND), 0.087, 0.0865, 0.133077%, 85.0553%, 0, 1, Delegate/Add (ND):149
Clamp (NC), 0.056, 0.05925, 0.0911537%, 85.1465%, 0, 1, Delegate/Clamp (NC):150
Convolution (NHWC, F32) DWConv, 0.391, 0.39485, 0.607461%, 85.7539%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:151
Fully Connected (NC, F32) GEMM, 0.159, 0.1596, 0.245538%, 85.9995%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:152
Add (ND), 0.08, 0.0765, 0.117692%, 86.1172%, 0, 1, Delegate/Add (ND):153
Clamp (NC), 0.036, 0.0365, 0.0561538%, 86.1733%, 0, 1, Delegate/Clamp (NC):154
Convolution (NHWC, F32) IGEMM, 0.702, 0.6854, 1.05446%, 87.2278%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:155
Max Pooling (NHWC, F32), 0.071, 0.0653, 0.100461%, 87.3282%, 0, 1, Delegate/Max Pooling (NHWC	 F32):156
Constant Pad (ND, X32), 0.023, 0.0226, 0.0347692%, 87.363%, 0, 1, Delegate/Constant Pad (ND	 X32):157
Add (ND), 0.027, 0.02605, 0.0400769%, 87.4031%, 0, 1, Delegate/Add (ND):158
Clamp (NC), 0.012, 0.011, 0.0169231%, 87.42%, 0, 1, Delegate/Clamp (NC):159
Convolution (NHWC, F32) DWConv, 0.073, 0.0746, 0.114769%, 87.5348%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:160
Fully Connected (NC, F32) GEMM, 0.225, 0.22385, 0.344384%, 87.8792%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:161
Add (ND), 0.012, 0.01115, 0.0171538%, 87.8963%, 0, 1, Delegate/Add (ND):162
Clamp (NC), 0.006, 0.0079, 0.0121538%, 87.9085%, 0, 1, Delegate/Clamp (NC):163
Convolution (NHWC, F32) DWConv, 0.066, 0.0676, 0.104%, 88.0125%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:164
Fully Connected (NC, F32) GEMM, 0.218, 0.22235, 0.342076%, 88.3546%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:165
Add (ND), 0.01, 0.0126, 0.0193846%, 88.3739%, 0, 1, Delegate/Add (ND):166
Clamp (NC), 0.007, 0.0062, 0.00953845%, 88.3835%, 0, 1, Delegate/Clamp (NC):167
Convolution (NHWC, F32) DWConv, 0.094, 0.07675, 0.118077%, 88.5016%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:168
Fully Connected (NC, F32) GEMM, 0.224, 0.2208, 0.339692%, 88.8412%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:169
Add (ND), 0.012, 0.01315, 0.0202307%, 88.8615%, 0, 1, Delegate/Add (ND):170
Clamp (NC), 0.007, 0.00565, 0.00869229%, 88.8702%, 0, 1, Delegate/Clamp (NC):171
Convolution (NHWC, F32) DWConv, 0.089, 0.072, 0.110769%, 88.9809%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:172
Fully Connected (NC, F32) GEMM, 0.222, 0.22035, 0.338999%, 89.3199%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:173
Add (ND), 0.011, 0.01145, 0.0176154%, 89.3376%, 0, 1, Delegate/Add (ND):174
Clamp (NC), 0.006, 0.0069, 0.0106154%, 89.3482%, 0, 1, Delegate/Clamp (NC):175
Convolution (NHWC, F32) DWConv, 0.068, 0.0713, 0.109692%, 89.4579%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:176
Fully Connected (NC, F32) GEMM, 0.246, 0.2262, 0.347999%, 89.8059%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:177
Add (ND), 0.012, 0.01155, 0.0177692%, 89.8236%, 0, 1, Delegate/Add (ND):178
Clamp (NC), 0.036, 0.02125, 0.0326923%, 89.8563%, 0, 1, Delegate/Clamp (NC):179
Convolution (NHWC, F32) DWConv, 0.067, 0.067, 0.103077%, 89.9594%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:180
Fully Connected (NC, F32) GEMM, 0.223, 0.22285, 0.342846%, 90.3022%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:181
Add (ND), 0.011, 0.0113, 0.0173846%, 90.3196%, 0, 1, Delegate/Add (ND):182
Clamp (NC), 0.006, 0.00625, 0.00961537%, 90.3292%, 0, 1, Delegate/Clamp (NC):183
Add (ND), 0.04, 0.0418, 0.0643076%, 90.3936%, 0, 1, Delegate/Add (ND):184
Convolution (NHWC, F32) DWConv, 0.023, 0.0209, 0.0321538%, 90.4257%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:185
Fully Connected (NC, F32) GEMM, 0.119, 0.1185, 0.182307%, 90.608%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:186
Max Pooling (NHWC, F32), 0.017, 0.01585, 0.0243846%, 90.6324%, 0, 1, Delegate/Max Pooling (NHWC	 F32):187
Constant Pad (ND, X32), 0.005, 0.0056, 0.00861537%, 90.641%, 0, 1, Delegate/Constant Pad (ND	 X32):188
Add (ND), 0.006, 0.006, 0.00923076%, 90.6502%, 0, 1, Delegate/Add (ND):189
Clamp (NC), 0.003, 0.0029, 0.00446153%, 90.6547%, 0, 1, Delegate/Clamp (NC):190
Convolution (NHWC, F32) DWConv, 0.035, 0.03905, 0.0600768%, 90.7148%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:191
Fully Connected (NC, F32) GEMM, 0.251, 0.25085, 0.385922%, 91.1007%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:192
Add (ND), 0.009, 0.008, 0.0123077%, 91.113%, 0, 1, Delegate/Add (ND):193
Clamp (NC), 0.004, 0.00335, 0.00515384%, 91.1182%, 0, 1, Delegate/Clamp (NC):194
Convolution (NHWC, F32) DWConv, 0.038, 0.041, 0.0630768%, 91.1812%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:195
Fully Connected (NC, F32) GEMM, 0.256, 0.24975, 0.38423%, 91.5655%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:196
Add (ND), 0.005, 0.00565, 0.00869229%, 91.5742%, 0, 1, Delegate/Add (ND):197
Clamp (NC), 0.003, 0.00345, 0.00530768%, 91.5795%, 0, 1, Delegate/Clamp (NC):198
Convolution (NHWC, F32) DWConv, 0.034, 0.0372, 0.0572307%, 91.6367%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:199
Fully Connected (NC, F32) GEMM, 0.251, 0.25075, 0.385769%, 92.0225%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:200
Add (ND), 0.006, 0.00565, 0.00869229%, 92.0312%, 0, 1, Delegate/Add (ND):201
Clamp (NC), 0.003, 0.00315, 0.00484615%, 92.036%, 0, 1, Delegate/Clamp (NC):202
Convolution (NHWC, F32) DWConv, 0.041, 0.0386, 0.0593845%, 92.0954%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:203
Fully Connected (NC, F32) GEMM, 0.251, 0.2543, 0.39123%, 92.4866%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:204
Add (ND), 0.01, 0.0084, 0.0129231%, 92.4995%, 0, 1, Delegate/Add (ND):205
Clamp (NC), 0.003, 0.00315, 0.00484615%, 92.5044%, 0, 1, Delegate/Clamp (NC):206
Convolution (NHWC, F32) DWConv, 0.063, 0.0386, 0.0593845%, 92.5638%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:207
Fully Connected (NC, F32) GEMM, 0.25, 0.25095, 0.386076%, 92.9499%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:208
Add (ND), 0.006, 0.00665, 0.0102308%, 92.9601%, 0, 1, Delegate/Add (ND):209
Clamp (NC), 0.003, 0.00325, 0.00499999%, 92.9651%, 0, 1, Delegate/Clamp (NC):210
Convolution (NHWC, F32) DWConv, 0.04, 0.03795, 0.0583845%, 93.0235%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:211
Fully Connected (NC, F32) GEMM, 0.236, 0.24065, 0.37023%, 93.3937%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:212
Add (ND), 0.006, 0.0056, 0.00861537%, 93.4023%, 0, 1, Delegate/Add (ND):213
Clamp (NC), 0.003, 0.00315, 0.00484615%, 93.4072%, 0, 1, Delegate/Clamp (NC):214
Convolution (NHWC, F32) DWConv, 0.033, 0.0352, 0.0541538%, 93.4613%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:215
Fully Connected (NC, F32) GEMM, 0.25, 0.2422, 0.372615%, 93.8339%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:216
Add (ND), 0.005, 0.0063, 0.00969229%, 93.8436%, 0, 1, Delegate/Add (ND):217
Clamp (NC), 0.004, 0.0034, 0.00523076%, 93.8489%, 0, 1, Delegate/Clamp (NC):218
Add (ND), 0.022, 0.0225, 0.0346153%, 93.8835%, 0, 1, Delegate/Add (ND):219
Convolution (NHWC, F32) DWConv, 0.015, 0.0143, 0.022%, 93.9055%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:220
Fully Connected (NC, F32) GEMM, 0.119, 0.1177, 0.181077%, 94.0865%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:221
Max Pooling (NHWC, F32), 0.011, 0.0093, 0.0143077%, 94.1009%, 0, 1, Delegate/Max Pooling (NHWC	 F32):222
Constant Pad (ND, X32), 0.003, 0.00255, 0.00392307%, 94.1048%, 0, 1, Delegate/Constant Pad (ND	 X32):223
Add (ND), 0.002, 0.0019, 0.00292307%, 94.1077%, 0, 1, Delegate/Add (ND):224
Clamp (NC), 0.001, 0.001, 0.00153846%, 94.1092%, 0, 1, Delegate/Clamp (NC):225
Convolution (NHWC, F32) DWConv, 0.019, 0.01845, 0.0283846%, 94.1376%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:226
Fully Connected (NC, F32) GEMM, 0.203, 0.1971, 0.30323%, 94.4408%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:227
Add (ND), 0.004, 0.0026, 0.00399999%, 94.4449%, 0, 1, Delegate/Add (ND):228
Clamp (NC), 0.001, 0.001, 0.00153846%, 94.4464%, 0, 1, Delegate/Clamp (NC):229
Convolution (NHWC, F32) DWConv, 0.015, 0.0149, 0.022923%, 94.4693%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:230
Fully Connected (NC, F32) GEMM, 0.202, 0.1968, 0.302769%, 94.7721%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:231
Add (ND), 0.003, 0.00265, 0.00407692%, 94.7762%, 0, 1, Delegate/Add (ND):232
Clamp (NC), 0.001, 0.001, 0.00153846%, 94.7777%, 0, 1, Delegate/Clamp (NC):233
Convolution (NHWC, F32) DWConv, 0.016, 0.01585, 0.0243846%, 94.8021%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:234
Fully Connected (NC, F32) GEMM, 0.206, 0.19355, 0.297769%, 95.0999%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:235
Add (ND), 0.003, 0.003, 0.00461538%, 95.1045%, 0, 1, Delegate/Add (ND):236
Clamp (NC), 0.001, 0.001, 0.00153846%, 95.106%, 0, 1, Delegate/Clamp (NC):237
Convolution (NHWC, F32) DWConv, 0.016, 0.0164, 0.0252307%, 95.1312%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:238
Fully Connected (NC, F32) GEMM, 0.198, 0.19405, 0.298538%, 95.4298%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:239
Add (ND), 0.002, 0.0025, 0.00384615%, 95.4336%, 0, 1, Delegate/Add (ND):240
Clamp (NC), 0.001, 0.001, 0.00153846%, 95.4352%, 0, 1, Delegate/Clamp (NC):241
Convolution (NHWC, F32) DWConv, 0.016, 0.01675, 0.0257692%, 95.4609%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:242
Fully Connected (NC, F32) GEMM, 0.203, 0.1953, 0.300461%, 95.7614%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:243
Add (ND), 0.002, 0.0025, 0.00384615%, 95.7652%, 0, 1, Delegate/Add (ND):244
Clamp (NC), 0.001, 0.001, 0.00153846%, 95.7668%, 0, 1, Delegate/Clamp (NC):245
Convolution (NHWC, F32) DWConv, 0.019, 0.01855, 0.0285384%, 95.7953%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:246
Fully Connected (NC, F32) GEMM, 0.199, 0.1929, 0.296769%, 96.0921%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:247
Add (ND), 0.003, 0.0025, 0.00384615%, 96.0959%, 0, 1, Delegate/Add (ND):248
Clamp (NC), 0.001, 0.00105, 0.00161538%, 96.0975%, 0, 1, Delegate/Clamp (NC):249
Convolution (NHWC, F32) DWConv, 0.018, 0.01615, 0.0248461%, 96.1224%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:250
Fully Connected (NC, F32) GEMM, 0.203, 0.1988, 0.305846%, 96.4282%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:251
Add (ND), 0.003, 0.0026, 0.00399999%, 96.4322%, 0, 1, Delegate/Add (ND):252
Clamp (NC), 0.001, 0.001, 0.00153846%, 96.4338%, 0, 1, Delegate/Clamp (NC):253
Fully Connected (NC, F32) GEMM, 0.2, 0.20745, 0.319153%, 96.7529%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:254
Convolution (NHWC, F32) DWConv, 0.141, 0.1418, 0.218154%, 96.9711%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:255
Fully Connected (NC, F32) GEMM, 0.876, 0.88245, 1.35761%, 98.3287%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:256
Add (ND), 0.005, 0.0071, 0.0109231%, 98.3396%, 0, 1, Delegate/Add (ND):257
Convolution (NHWC, F32) DWConv, 0.006, 0.0064, 0.00984614%, 98.3495%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:258
Fully Connected (NC, F32) GEMM, 0.075, 0.07465, 0.114846%, 98.4643%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:259
Max Pooling (NHWC, F32), 0.003, 0.00355, 0.00546153%, 98.4698%, 0, 1, Delegate/Max Pooling (NHWC	 F32):260
Add (ND), 0, 0.0003, 0.000461538%, 98.4702%, 0, 1, Delegate/Add (ND):261
Clamp (NC), 0, 0.00015, 0.000230769%, 98.4705%, 0, 1, Delegate/Clamp (NC):262
Convolution (NHWC, F32) DWConv, 0.005, 0.0051, 0.00784614%, 98.4783%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:263
Fully Connected (NC, F32) GEMM, 0.092, 0.07715, 0.118692%, 98.597%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:264
Add (ND), 0, 0.0003, 0.000461538%, 98.5975%, 0, 1, Delegate/Add (ND):265
Clamp (NC), 0.001, 0.00085, 0.00130769%, 98.5988%, 0, 1, Delegate/Clamp (NC):266
Convolution (NHWC, F32) DWConv, 0.005, 0.00525, 0.00807691%, 98.6068%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:267
Fully Connected (NC, F32) GEMM, 0.066, 0.07205, 0.110846%, 98.7177%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:268
Add (ND), 0.001, 0.0005, 0.00076923%, 98.7185%, 0, 1, Delegate/Add (ND):269
Clamp (NC), 0, 0.00015, 0.000230769%, 98.7187%, 0, 1, Delegate/Clamp (NC):270
Convolution (NHWC, F32) DWConv, 0.005, 0.00555, 0.00853845%, 98.7272%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:271
Fully Connected (NC, F32) GEMM, 0.078, 0.07515, 0.115615%, 98.8428%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:272
Add (ND), 0, 0.00025, 0.000384615%, 98.8432%, 0, 1, Delegate/Add (ND):273
Clamp (NC), 0, 5e-05, 7.6923e-05%, 98.8433%, 0, 1, Delegate/Clamp (NC):274
Convolution (NHWC, F32) DWConv, 0.005, 0.005, 0.0076923%, 98.851%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:275
Fully Connected (NC, F32) GEMM, 0.074, 0.07255, 0.111615%, 98.9626%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:276
Add (ND), 0, 0.0002, 0.000307692%, 98.9629%, 0, 1, Delegate/Add (ND):277
Clamp (NC), 0, 0, 0%, 98.9629%, 0, 1, Delegate/Clamp (NC):278
Convolution (NHWC, F32) DWConv, 0.005, 0.00515, 0.00792306%, 98.9708%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:279
Fully Connected (NC, F32) GEMM, 0.071, 0.0793, 0.122%, 99.0928%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:280
Add (ND), 0, 0.0005, 0.00076923%, 99.0936%, 0, 1, Delegate/Add (ND):281
Clamp (NC), 0, 5e-05, 7.6923e-05%, 99.0937%, 0, 1, Delegate/Clamp (NC):282
Convolution (NHWC, F32) DWConv, 0.005, 0.0051, 0.00784614%, 99.1015%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:283
Fully Connected (NC, F32) GEMM, 0.077, 0.0769, 0.118308%, 99.2198%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:284
Add (ND), 0, 0.0002, 0.000307692%, 99.2202%, 0, 1, Delegate/Add (ND):285
Clamp (NC), 0, 5e-05, 7.6923e-05%, 99.2202%, 0, 1, Delegate/Clamp (NC):286
Convolution (NHWC, F32) DWConv, 0.005, 0.0048, 0.0073846%, 99.2276%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:287
Fully Connected (NC, F32) GEMM, 0.081, 0.08235, 0.126692%, 99.3543%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:288
Add (ND), 0, 0.00055, 0.000846153%, 99.3552%, 0, 1, Delegate/Add (ND):289
Clamp (NC), 0, 5e-05, 7.6923e-05%, 99.3552%, 0, 1, Delegate/Clamp (NC):290
Convolution (NHWC, F32) DWConv, 0.004, 0.0034, 0.00523076%, 99.3605%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:291
Fully Connected (NC, F32) GEMM, 0.036, 0.0364, 0.0559999%, 99.4165%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:292
Max Pooling (NHWC, F32), 0.003, 0.0021, 0.00323076%, 99.4197%, 0, 1, Delegate/Max Pooling (NHWC	 F32):293
Add (ND), 0, 0, 0%, 99.4197%, 0, 1, Delegate/Add (ND):294
Clamp (NC), 0, 0, 0%, 99.4197%, 0, 1, Delegate/Clamp (NC):295
Convolution (NHWC, F32) DWConv, 0.003, 0.00315, 0.00484615%, 99.4245%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:296
Fully Connected (NC, F32) GEMM, 0.03, 0.0315, 0.0484615%, 99.473%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:297
Add (ND), 0, 0.0002, 0.000307692%, 99.4733%, 0, 1, Delegate/Add (ND):298
Clamp (NC), 0, 0, 0%, 99.4733%, 0, 1, Delegate/Clamp (NC):299
Convolution (NHWC, F32) DWConv, 0.003, 0.00255, 0.00392307%, 99.4772%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:300
Fully Connected (NC, F32) GEMM, 0.033, 0.03185, 0.0489999%, 99.5262%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:301
Add (ND), 0, 5e-05, 7.6923e-05%, 99.5263%, 0, 1, Delegate/Add (ND):302
Clamp (NC), 0, 0, 0%, 99.5263%, 0, 1, Delegate/Clamp (NC):303
Convolution (NHWC, F32) DWConv, 0.003, 0.00275, 0.00423076%, 99.5305%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:304
Fully Connected (NC, F32) GEMM, 0.032, 0.0314, 0.0483076%, 99.5788%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:305
Add (ND), 0, 0, 0%, 99.5788%, 0, 1, Delegate/Add (ND):306
Clamp (NC), 0, 0, 0%, 99.5788%, 0, 1, Delegate/Clamp (NC):307
Convolution (NHWC, F32) DWConv, 0.004, 0.00305, 0.0046923%, 99.5835%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:308
Fully Connected (NC, F32) GEMM, 0.031, 0.03025, 0.0465384%, 99.6301%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:309
Add (ND), 0, 5e-05, 7.6923e-05%, 99.6302%, 0, 1, Delegate/Add (ND):310
Clamp (NC), 0, 0, 0%, 99.6302%, 0, 1, Delegate/Clamp (NC):311
Convolution (NHWC, F32) DWConv, 0.002, 0.00195, 0.003%, 99.6331%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:312
Fully Connected (NC, F32) GEMM, 0.031, 0.0312, 0.0479999%, 99.6812%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:313
Add (ND), 0, 0, 0%, 99.6812%, 0, 1, Delegate/Add (ND):314
Clamp (NC), 0, 0.0001, 0.000153846%, 99.6813%, 0, 1, Delegate/Clamp (NC):315
Convolution (NHWC, F32) DWConv, 0.004, 0.0031, 0.00476922%, 99.6861%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:316
Fully Connected (NC, F32) GEMM, 0.031, 0.03155, 0.0485384%, 99.7346%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:317
Add (ND), 0, 0, 0%, 99.7346%, 0, 1, Delegate/Add (ND):318
Clamp (NC), 0, 0, 0%, 99.7346%, 0, 1, Delegate/Clamp (NC):319
Convolution (NHWC, F32) DWConv, 0.002, 0.00205, 0.00315384%, 99.7378%, 0, 1, Delegate/Convolution (NHWC	 F32) DWConv:320
Fully Connected (NC, F32) GEMM, 0.033, 0.0322, 0.0495384%, 99.7873%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:321
Add (ND), 0, 0, 0%, 99.7873%, 0, 1, Delegate/Add (ND):322
Clamp (NC), 0, 0, 0%, 99.7873%, 0, 1, Delegate/Clamp (NC):323
Convolution (NHWC, F32) IGEMM, 0.078, 0.08105, 0.124692%, 99.912%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:324
Static Reshape (NC), 0, 0.00055, 0.000846153%, 99.9128%, 0, 1, Delegate/Static Reshape (NC):325
Convolution (NHWC, F32) IGEMM, 0.046, 0.0497, 0.0764614%, 99.9893%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:326
Static Reshape (NC), 0, 5e-05, 7.6923e-05%, 99.9894%, 0, 1, Delegate/Static Reshape (NC):327
Convolution (NHWC, F32) IGEMM, 0.005, 0.00455, 0.00699999%, 99.9964%, 0, 1, Delegate/Convolution (NHWC	 F32) IGEMM:328
Sigmoid (NC), 0.002, 0.00225, 0.00346153%, 99.9998%, 0, 1, Delegate/Sigmoid (NC):329
Static Reshape (NC), 0, 0.0001, 0.000153846%, 100%, 0, 1, Delegate/Static Reshape (NC):330

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
Fully Connected (NC, F32) GEMM, 1.057, 1.07515, 1.65407%, 1.65407%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:3
Fully Connected (NC, F32) GEMM, 1.032, 1.0228, 1.57354%, 3.22761%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:67
Fully Connected (NC, F32) GEMM, 0.994, 0.99265, 1.52715%, 4.75476%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:87
Fully Connected (NC, F32) GEMM, 0.966, 0.98635, 1.51746%, 6.27222%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:83
Fully Connected (NC, F32) GEMM, 0.972, 0.9858, 1.51661%, 7.78883%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:79
Fully Connected (NC, F32) GEMM, 0.983, 0.98275, 1.51192%, 9.30075%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:75
Fully Connected (NC, F32) GEMM, 1.016, 0.98135, 1.50977%, 10.8105%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:73
Fully Connected (NC, F32) GEMM, 0.975, 0.9789, 1.506%, 12.3165%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:71
Fully Connected (NC, F32) GEMM, 1.012, 0.97585, 1.50131%, 13.8178%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:69
Fully Connected (NC, F32) GEMM, 1.014, 0.9722, 1.49569%, 15.3135%, 0, 1, Delegate/Fully Connected (NC	 F32) GEMM:81

Number of nodes executed: 331
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
Fully Connected (NC, F32) GEMM, 111, 47.77, 73.6532%, 73.6532%, 0, 111
Convolution (NHWC, F32) DWConv, 82, 14.297, 22.0435%, 95.6967%, 0, 82
Convolution (NHWC, F32) IGEMM, 5, 1.223, 1.88566%, 97.5824%, 0, 5
Add (ND), 73, 0.847, 1.30593%, 98.8883%, 0, 73
Resize Bilinear (NHWC), 5, 0.39, 0.601314%, 99.4896%, 0, 5
Clamp (NC), 43, 0.206, 0.317617%, 99.8073%, 0, 43
Max Pooling (NHWC, F32), 5, 0.094, 0.144932%, 99.9522%, 0, 5
Constant Pad (ND, X32), 3, 0.029, 0.0447131%, 99.9969%, 0, 3
Sigmoid (NC), 1, 0.002, 0.00308366%, 100%, 0, 1
Static Reshape (NC), 3, 0, 0%, 100%, 0, 3

Timings (microseconds): count=20 first=65528 curr=64496 min=63624 max=66010 avg=65000.1 std=687
Memory (bytes): count=0
331 nodes observed


