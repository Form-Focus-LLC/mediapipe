Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 55.978, 55.978, 99.0481%, 99.0481%, 30332, 1, ModifyGraphWithDelegate/0
AllocateTensors, 0.538, 0.538, 0.951943%, 100%, 0, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 55.978, 55.978, 99.0481%, 99.0481%, 30332, 1, ModifyGraphWithDelegate/0
AllocateTensors, 0.538, 0.538, 0.951943%, 100%, 0, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 55.978, 99.0481%, 99.0481%, 30332, 1
AllocateTensors, 1, 0.538, 0.951943%, 100%, 0, 1

Timings (microseconds): count=1 curr=56516
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
PAD, 0.034, 0.034, 0.109416%, 0.109416%, 0, 1, [model_1/model/zero_padding2d/Pad]:0
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 0.112634%, 0, 1, [model_1/model/batch_normalization/FusedBatchNormV3_dequantize]:1
DEQUANTIZE, 0, 0, 0%, 0.112634%, 0, 1, [model_1/model/conv2d/Conv2D_dequantize]:2
CONV_2D, 0.816, 0.816, 2.62599%, 2.73862%, 0, 1, [model_1/model/re_lu/Relu6;model_1/model/batch_normalization/FusedBatchNormV3;model_1/model/batch_normalization_53/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/conv2d/Conv2D]:3
DEQUANTIZE, 0, 0, 0%, 2.73862%, 0, 1, [model_1/model/batch_normalization_1/FusedBatchNormV3_dequantize]:4
DEQUANTIZE, 0, 0, 0%, 2.73862%, 0, 1, [model_1/model/batch_normalization_1/FusedBatchNormV3;model_1/model/depthwise_conv2d/depthwise;model_1/model/depthwise_conv2d_19/depthwise_dequantize]:5
DEPTHWISE_CONV_2D, 0.534, 0.534, 1.71848%, 4.4571%, 0, 1, [model_1/model/re_lu_1/Relu6;model_1/model/batch_normalization_1/FusedBatchNormV3;model_1/model/batch_normalization_53/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/depthwise_conv2d/depthwise]:6
DEQUANTIZE, 0, 0, 0%, 4.4571%, 0, 1, [model_1/model/conv2d_1/Conv2D_dequantize]:7
DEQUANTIZE, 0, 0, 0%, 4.4571%, 0, 1, [model_1/model/batch_normalization_2/FusedBatchNormV3;model_1/model/depthwise_conv2d_32/depthwise;model_1/model/conv2d_1/Conv2D_dequantize]:8
CONV_2D, 0.288, 0.288, 0.92682%, 5.38392%, 0, 1, [model_1/model/batch_normalization_2/FusedBatchNormV3;model_1/model/depthwise_conv2d_32/depthwise;model_1/model/conv2d_1/Conv2D1]:9
DEQUANTIZE, 0, 0, 0%, 5.38392%, 0, 1, [model_1/model/batch_normalization_3/FusedBatchNormV3_dequantize]:10
DEQUANTIZE, 0, 0, 0%, 5.38392%, 0, 1, [model_1/model/conv2d_2/Conv2D_dequantize]:11
CONV_2D, 0.607, 0.607, 1.9534%, 7.33732%, 0, 1, [model_1/model/re_lu_2/Relu6;model_1/model/batch_normalization_3/FusedBatchNormV3;model_1/model/batch_normalization_4/FusedBatchNormV3;model_1/model/depthwise_conv2d_1/depthwise;model_1/model/conv2d_15/Conv2D;model_1/model/conv2d_2/Conv2D]:12
DEQUANTIZE, 0, 0, 0%, 7.33732%, 0, 1, [model_1/model/batch_normalization_79/FusedBatchNormV3_dequantize]:13
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 7.34054%, 0, 1, [model_1/model/batch_normalization_79/FusedBatchNormV3;model_1/model/depthwise_conv2d_32/depthwise_dequantize]:14
DEPTHWISE_CONV_2D, 0.35, 0.35, 1.12634%, 8.46689%, 0, 1, [model_1/model/re_lu_64/Relu6;model_1/model/batch_normalization_79/FusedBatchNormV3;model_1/model/depthwise_conv2d_32/depthwise]:15
DEQUANTIZE, 0, 0, 0%, 8.46689%, 0, 1, [model_1/model/conv2d_47/Conv2D_dequantize]:16
DEQUANTIZE, 0, 0, 0%, 8.46689%, 0, 1, [model_1/model/re_lu_65/Relu6;model_1/model/batch_normalization_80/FusedBatchNormV3;model_1/model/conv2d_47/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_47/BiasAdd;model_1/model/conv2d_52/Conv2D;model_1/model/conv2d_47/Conv2D_dequantize]:17
CONV_2D, 0.123, 0.123, 0.395829%, 8.86271%, 0, 1, [model_1/model/re_lu_65/Relu6;model_1/model/batch_normalization_80/FusedBatchNormV3;model_1/model/conv2d_47/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_47/BiasAdd;model_1/model/conv2d_52/Conv2D;model_1/model/conv2d_47/Conv2D1]:18
PAD, 0.131, 0.131, 0.421574%, 9.28429%, 0, 1, [model_1/model/zero_padding2d_1/Pad]:19
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 9.28751%, 0, 1, [model_1/model/batch_normalization_4/FusedBatchNormV3;model_1/model/depthwise_conv2d_1/depthwise;model_1/model/conv2d_15/Conv2D_dequantize]:20
DEQUANTIZE, 0, 0, 0%, 9.28751%, 0, 1, [model_1/model/batch_normalization_4/FusedBatchNormV3_dequantize]:21
DEPTHWISE_CONV_2D, 0.408, 0.408, 1.31299%, 10.6005%, 0, 1, [model_1/model/re_lu_3/Relu6;model_1/model/batch_normalization_4/FusedBatchNormV3;model_1/model/depthwise_conv2d_1/depthwise;model_1/model/conv2d_15/Conv2D]:22
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 10.6037%, 0, 1, [model_1/model/conv2d_3/Conv2D_dequantize]:23
DEQUANTIZE, 0, 0, 0%, 10.6037%, 0, 1, [model_1/model/batch_normalization_5/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/conv2d_3/Conv2D_dequantize]:24
CONV_2D, 0.249, 0.249, 0.801313%, 11.405%, 0, 1, [model_1/model/batch_normalization_5/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/conv2d_3/Conv2D1]:25
DEQUANTIZE, 0, 0, 0%, 11.405%, 0, 1, [model_1/model/conv2d_4/Conv2D_dequantize]:26
DEQUANTIZE, 0, 0, 0%, 11.405%, 0, 1, [model_1/model/batch_normalization_6/FusedBatchNormV3_dequantize]:27
CONV_2D, 0.463, 0.463, 1.48999%, 12.895%, 0, 1, [model_1/model/re_lu_4/Relu6;model_1/model/batch_normalization_6/FusedBatchNormV3;model_1/model/batch_normalization_10/FusedBatchNormV3;model_1/model/depthwise_conv2d_3/depthwise;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_4/Conv2D]:28
DEQUANTIZE, 0, 0, 0%, 12.895%, 0, 1, [model_1/model/batch_normalization_7/FusedBatchNormV3;model_1/model/depthwise_conv2d_2/depthwise;model_1/model/conv2d_29/Conv2D_dequantize]:29
DEQUANTIZE, 0, 0, 0%, 12.895%, 0, 1, [model_1/model/batch_normalization_7/FusedBatchNormV3_dequantize]:30
DEPTHWISE_CONV_2D, 0.931, 0.931, 2.99607%, 15.8911%, 0, 1, [model_1/model/re_lu_5/Relu6;model_1/model/batch_normalization_7/FusedBatchNormV3;model_1/model/batch_normalization_10/FusedBatchNormV3;model_1/model/depthwise_conv2d_3/depthwise;model_1/model/conv2d_29/Conv2D;model_1/model/depthwise_conv2d_2/depthwise]:31
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 15.8943%, 0, 1, [model_1/model/conv2d_5/Conv2D_dequantize]:32
DEQUANTIZE, 0, 0, 0%, 15.8943%, 0, 1, [model_1/model/batch_normalization_8/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/conv2d_5/Conv2D_dequantize]:33
CONV_2D, 0.6, 0.6, 1.93087%, 17.8252%, 0, 1, [model_1/model/batch_normalization_8/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/conv2d_5/Conv2D1]:34
ADD, 0.023, 0.023, 0.0740169%, 17.8992%, 0, 1, [model_1/model/add/add]:35
DEQUANTIZE, 0, 0, 0%, 17.8992%, 0, 1, [model_1/model/batch_normalization_9/FusedBatchNormV3_dequantize]:36
DEQUANTIZE, 0, 0, 0%, 17.8992%, 0, 1, [model_1/model/conv2d_6/Conv2D_dequantize]:37
CONV_2D, 0.462, 0.462, 1.48677%, 19.386%, 0, 1, [model_1/model/re_lu_6/Relu6;model_1/model/batch_normalization_9/FusedBatchNormV3;model_1/model/batch_normalization_10/FusedBatchNormV3;model_1/model/depthwise_conv2d_3/depthwise;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_6/Conv2D]:38
DEQUANTIZE, 0, 0, 0%, 19.386%, 0, 1, [model_1/model/batch_normalization_53/FusedBatchNormV3_dequantize]:39
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 19.3892%, 0, 1, [model_1/model/batch_normalization_53/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise_dequantize]:40
DEPTHWISE_CONV_2D, 0.125, 0.125, 0.402266%, 19.7915%, 0, 1, [model_1/model/re_lu_38/Relu6;model_1/model/batch_normalization_53/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise]:41
DEQUANTIZE, 0, 0, 0%, 19.7915%, 0, 1, [model_1/model/re_lu_39/Relu6;model_1/model/batch_normalization_54/FusedBatchNormV3;model_1/model/conv2d_34/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_34/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_34/Conv2D_dequantize]:42
DEQUANTIZE, 0, 0, 0%, 19.7915%, 0, 1, [model_1/model/conv2d_34/Conv2D_dequantize]:43
CONV_2D, 0.164, 0.164, 0.527772%, 20.3192%, 0, 1, [model_1/model/re_lu_39/Relu6;model_1/model/batch_normalization_54/FusedBatchNormV3;model_1/model/conv2d_34/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_34/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_34/Conv2D1]:44
PAD, 0.082, 0.082, 0.263886%, 20.5831%, 0, 1, [model_1/model/zero_padding2d_2/Pad]:45
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 20.5863%, 0, 1, [model_1/model/batch_normalization_10/FusedBatchNormV3_dequantize]:46
DEQUANTIZE, 0, 0, 0%, 20.5863%, 0, 1, [model_1/model/batch_normalization_10/FusedBatchNormV3;model_1/model/depthwise_conv2d_3/depthwise;model_1/model/conv2d_29/Conv2D_dequantize]:47
DEPTHWISE_CONV_2D, 0.561, 0.561, 1.80537%, 22.3917%, 0, 1, [model_1/model/re_lu_7/Relu6;model_1/model/batch_normalization_10/FusedBatchNormV3;model_1/model/depthwise_conv2d_3/depthwise;model_1/model/conv2d_29/Conv2D]:48
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 22.3949%, 0, 1, [model_1/model/batch_normalization_11/FusedBatchNormV3;model_1/model/depthwise_conv2d_18/depthwise;model_1/model/conv2d_7/Conv2D_dequantize]:49
DEQUANTIZE, 0, 0, 0%, 22.3949%, 0, 1, [model_1/model/conv2d_7/Conv2D_dequantize]:50
CONV_2D, 0.169, 0.169, 0.543863%, 22.9388%, 0, 1, [model_1/model/batch_normalization_11/FusedBatchNormV3;model_1/model/depthwise_conv2d_18/depthwise;model_1/model/conv2d_7/Conv2D1]:51
DEQUANTIZE, 0, 0, 0%, 22.9388%, 0, 1, [model_1/model/conv2d_8/Conv2D_dequantize]:52
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 22.942%, 0, 1, [model_1/model/batch_normalization_12/FusedBatchNormV3_dequantize]:53
CONV_2D, 0.2, 0.2, 0.643625%, 23.5856%, 0, 1, [model_1/model/re_lu_8/Relu6;model_1/model/batch_normalization_12/FusedBatchNormV3;model_1/model/batch_normalization_16/FusedBatchNormV3;model_1/model/depthwise_conv2d_5/depthwise;model_1/model/conv2d_8/Conv2D]:54
DEQUANTIZE, 0, 0, 0%, 23.5856%, 0, 1, [model_1/model/batch_normalization_13/FusedBatchNormV3;model_1/model/depthwise_conv2d_4/depthwise;model_1/model/depthwise_conv2d_5/depthwise_dequantize]:55
DEQUANTIZE, 0, 0, 0%, 23.5856%, 0, 1, [model_1/model/batch_normalization_13/FusedBatchNormV3_dequantize]:56
DEPTHWISE_CONV_2D, 0.738, 0.738, 2.37498%, 25.9606%, 0, 1, [model_1/model/re_lu_9/Relu6;model_1/model/batch_normalization_13/FusedBatchNormV3;model_1/model/batch_normalization_16/FusedBatchNormV3;model_1/model/depthwise_conv2d_5/depthwise;model_1/model/depthwise_conv2d_4/depthwise]:57
DEQUANTIZE, 0, 0, 0%, 25.9606%, 0, 1, [model_1/model/conv2d_9/Conv2D_dequantize]:58
DEQUANTIZE, 0, 0, 0%, 25.9606%, 0, 1, [model_1/model/batch_normalization_14/FusedBatchNormV3;model_1/model/depthwise_conv2d_18/depthwise;model_1/model/conv2d_9/Conv2D_dequantize]:59
CONV_2D, 0.214, 0.214, 0.688679%, 26.6493%, 0, 1, [model_1/model/batch_normalization_14/FusedBatchNormV3;model_1/model/depthwise_conv2d_18/depthwise;model_1/model/conv2d_9/Conv2D1]:60
ADD, 0.006, 0.006, 0.0193087%, 26.6686%, 0, 1, [model_1/model/add_1/add]:61
DEQUANTIZE, 0, 0, 0%, 26.6686%, 0, 1, [model_1/model/conv2d_10/Conv2D_dequantize]:62
DEQUANTIZE, 0, 0, 0%, 26.6686%, 0, 1, [model_1/model/batch_normalization_15/FusedBatchNormV3_dequantize]:63
CONV_2D, 0.198, 0.198, 0.637189%, 27.3058%, 0, 1, [model_1/model/re_lu_10/Relu6;model_1/model/batch_normalization_15/FusedBatchNormV3;model_1/model/batch_normalization_16/FusedBatchNormV3;model_1/model/depthwise_conv2d_5/depthwise;model_1/model/conv2d_10/Conv2D]:64
DEQUANTIZE, 0, 0, 0%, 27.3058%, 0, 1, [model_1/model/batch_normalization_51/FusedBatchNormV3;model_1/model/depthwise_conv2d_18/depthwise_dequantize]:65
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 27.309%, 0, 1, [model_1/model/batch_normalization_51/FusedBatchNormV3_dequantize]:66
DEPTHWISE_CONV_2D, 0.038, 0.038, 0.122289%, 27.4313%, 0, 1, [model_1/model/re_lu_36/Relu6;model_1/model/batch_normalization_51/FusedBatchNormV3;model_1/model/depthwise_conv2d_18/depthwise]:67
DEQUANTIZE, 0, 0, 0%, 27.4313%, 0, 1, [model_1/model/conv2d_33/Conv2D_dequantize]:68
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 27.4345%, 0, 1, [model_1/model/re_lu_37/Relu6;model_1/model/batch_normalization_52/FusedBatchNormV3;model_1/model/conv2d_33/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_33/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_33/Conv2D_dequantize]:69
CONV_2D, 0.076, 0.076, 0.244577%, 27.6791%, 0, 1, [model_1/model/re_lu_37/Relu6;model_1/model/batch_normalization_52/FusedBatchNormV3;model_1/model/conv2d_33/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_33/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_33/Conv2D1]:70
PAD, 0.023, 0.023, 0.0740169%, 27.7531%, 0, 1, [model_1/model/zero_padding2d_3/Pad]:71
DEQUANTIZE, 0, 0, 0%, 27.7531%, 0, 1, [model_1/model/batch_normalization_16/FusedBatchNormV3;model_1/model/depthwise_conv2d_5/depthwise_dequantize]:72
DEQUANTIZE, 0, 0, 0%, 27.7531%, 0, 1, [model_1/model/batch_normalization_16/FusedBatchNormV3_dequantize]:73
DEPTHWISE_CONV_2D, 0.07, 0.07, 0.225269%, 27.9784%, 0, 1, [model_1/model/re_lu_11/Relu6;model_1/model/batch_normalization_16/FusedBatchNormV3;model_1/model/depthwise_conv2d_5/depthwise]:74
DEQUANTIZE, 0, 0, 0%, 27.9784%, 0, 1, [model_1/model/batch_normalization_17/FusedBatchNormV3;model_1/model/conv2d_15/Conv2D;model_1/model/conv2d_11/Conv2D_dequantize]:75
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 27.9816%, 0, 1, [model_1/model/conv2d_11/Conv2D_dequantize]:76
CONV_2D, 0.098, 0.098, 0.315376%, 28.297%, 0, 1, [model_1/model/batch_normalization_17/FusedBatchNormV3;model_1/model/conv2d_15/Conv2D;model_1/model/conv2d_11/Conv2D1]:77
DEQUANTIZE, 0, 0, 0%, 28.297%, 0, 1, [model_1/model/batch_normalization_18/FusedBatchNormV3_dequantize]:78
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 28.3002%, 0, 1, [model_1/model/conv2d_12/Conv2D_dequantize]:79
CONV_2D, 0.236, 0.236, 0.759477%, 29.0597%, 0, 1, [model_1/model/re_lu_12/Relu6;model_1/model/batch_normalization_18/FusedBatchNormV3;model_1/model/batch_normalization_25/FusedBatchNormV3;model_1/model/depthwise_conv2d_8/depthwise;model_1/model/conv2d_12/Conv2D]:80
DEQUANTIZE, 0, 0, 0%, 29.0597%, 0, 1, [model_1/model/batch_normalization_19/FusedBatchNormV3_dequantize]:81
DEQUANTIZE, 0, 0, 0%, 29.0597%, 0, 1, [model_1/model/batch_normalization_19/FusedBatchNormV3;model_1/model/depthwise_conv2d_6/depthwise;model_1/model/depthwise_conv2d_8/depthwise_dequantize]:82
DEPTHWISE_CONV_2D, 0.127, 0.127, 0.408702%, 29.4684%, 0, 1, [model_1/model/re_lu_13/Relu6;model_1/model/batch_normalization_19/FusedBatchNormV3;model_1/model/batch_normalization_25/FusedBatchNormV3;model_1/model/depthwise_conv2d_8/depthwise;model_1/model/depthwise_conv2d_6/depthwise]:83
DEQUANTIZE, 0, 0, 0%, 29.4684%, 0, 1, [model_1/model/batch_normalization_20/FusedBatchNormV3;model_1/model/conv2d_15/Conv2D;model_1/model/conv2d_13/Conv2D_dequantize]:84
DEQUANTIZE, 0, 0, 0%, 29.4684%, 0, 1, [model_1/model/conv2d_13/Conv2D_dequantize]:85
CONV_2D, 0.189, 0.189, 0.608226%, 30.0766%, 0, 1, [model_1/model/batch_normalization_20/FusedBatchNormV3;model_1/model/conv2d_15/Conv2D;model_1/model/conv2d_13/Conv2D1]:86
ADD, 0.005, 0.005, 0.0160906%, 30.0927%, 0, 1, [model_1/model/add_2/add]:87
DEQUANTIZE, 0, 0, 0%, 30.0927%, 0, 1, [model_1/model/batch_normalization_21/FusedBatchNormV3_dequantize]:88
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 30.0959%, 0, 1, [model_1/model/conv2d_14/Conv2D_dequantize]:89
CONV_2D, 0.191, 0.191, 0.614662%, 30.7106%, 0, 1, [model_1/model/re_lu_14/Relu6;model_1/model/batch_normalization_21/FusedBatchNormV3;model_1/model/batch_normalization_25/FusedBatchNormV3;model_1/model/depthwise_conv2d_8/depthwise;model_1/model/conv2d_14/Conv2D]:90
DEQUANTIZE, 0, 0, 0%, 30.7106%, 0, 1, [model_1/model/batch_normalization_22/FusedBatchNormV3;model_1/model/depthwise_conv2d_7/depthwise;model_1/model/depthwise_conv2d_8/depthwise_dequantize]:91
DEQUANTIZE, 0, 0, 0%, 30.7106%, 0, 1, [model_1/model/batch_normalization_22/FusedBatchNormV3_dequantize]:92
DEPTHWISE_CONV_2D, 0.124, 0.124, 0.399047%, 31.1096%, 0, 1, [model_1/model/re_lu_15/Relu6;model_1/model/batch_normalization_22/FusedBatchNormV3;model_1/model/batch_normalization_25/FusedBatchNormV3;model_1/model/depthwise_conv2d_8/depthwise;model_1/model/depthwise_conv2d_7/depthwise]:93
DEQUANTIZE, 0, 0, 0%, 31.1096%, 0, 1, [model_1/model/batch_normalization_23/FusedBatchNormV3;model_1/model/conv2d_15/Conv2D_dequantize]:94
DEQUANTIZE, 0, 0, 0%, 31.1096%, 0, 1, [model_1/model/conv2d_15/Conv2D_dequantize]:95
CONV_2D, 0.205, 0.205, 0.659716%, 31.7693%, 0, 1, [model_1/model/batch_normalization_23/FusedBatchNormV3;model_1/model/conv2d_15/Conv2D1]:96
ADD, 0.007, 0.007, 0.0225269%, 31.7919%, 0, 1, [model_1/model/add_3/add]:97
DEQUANTIZE, 0, 0, 0%, 31.7919%, 0, 1, [model_1/model/conv2d_16/Conv2D_dequantize]:98
DEQUANTIZE, 0, 0, 0%, 31.7919%, 0, 1, [model_1/model/batch_normalization_24/FusedBatchNormV3_dequantize]:99
CONV_2D, 0.208, 0.208, 0.66937%, 32.4612%, 0, 1, [model_1/model/re_lu_16/Relu6;model_1/model/batch_normalization_24/FusedBatchNormV3;model_1/model/batch_normalization_25/FusedBatchNormV3;model_1/model/depthwise_conv2d_8/depthwise;model_1/model/conv2d_16/Conv2D]:100
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 32.4644%, 0, 1, [model_1/model/batch_normalization_25/FusedBatchNormV3;model_1/model/depthwise_conv2d_8/depthwise_dequantize]:101
DEQUANTIZE, 0, 0, 0%, 32.4644%, 0, 1, [model_1/model/batch_normalization_25/FusedBatchNormV3_dequantize]:102
DEPTHWISE_CONV_2D, 0.299, 0.299, 0.962219%, 33.4267%, 0, 1, [model_1/model/re_lu_17/Relu6;model_1/model/batch_normalization_25/FusedBatchNormV3;model_1/model/depthwise_conv2d_8/depthwise]:103
DEQUANTIZE, 0, 0, 0%, 33.4267%, 0, 1, [model_1/model/conv2d_17/Conv2D_dequantize]:104
DEQUANTIZE, 0, 0, 0%, 33.4267%, 0, 1, [model_1/model/batch_normalization_26/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise;model_1/model/conv2d_17/Conv2D_dequantize]:105
CONV_2D, 0.27, 0.27, 0.868894%, 34.2956%, 0, 1, [model_1/model/batch_normalization_26/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise;model_1/model/conv2d_17/Conv2D1]:106
DEQUANTIZE, 0, 0, 0%, 34.2956%, 0, 1, [model_1/model/conv2d_18/Conv2D_dequantize]:107
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 34.2988%, 0, 1, [model_1/model/batch_normalization_27/FusedBatchNormV3_dequantize]:108
CONV_2D, 0.375, 0.375, 1.2068%, 35.5056%, 0, 1, [model_1/model/re_lu_18/Relu6;model_1/model/batch_normalization_27/FusedBatchNormV3;model_1/model/batch_normalization_34/FusedBatchNormV3;model_1/model/depthwise_conv2d_11/depthwise;model_1/model/conv2d_18/Conv2D]:109
DEQUANTIZE, 0, 0, 0%, 35.5056%, 0, 1, [model_1/model/batch_normalization_28/FusedBatchNormV3_dequantize]:110
DEQUANTIZE, 0, 0, 0%, 35.5056%, 0, 1, [model_1/model/batch_normalization_28/FusedBatchNormV3;model_1/model/depthwise_conv2d_9/depthwise;model_1/model/depthwise_conv2d_11/depthwise_dequantize]:111
DEPTHWISE_CONV_2D, 0.429, 0.429, 1.38058%, 36.8861%, 0, 1, [model_1/model/re_lu_19/Relu6;model_1/model/batch_normalization_28/FusedBatchNormV3;model_1/model/batch_normalization_34/FusedBatchNormV3;model_1/model/depthwise_conv2d_11/depthwise;model_1/model/depthwise_conv2d_9/depthwise]:112
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 36.8894%, 0, 1, [model_1/model/conv2d_19/Conv2D_dequantize]:113
DEQUANTIZE, 0, 0, 0%, 36.8894%, 0, 1, [model_1/model/batch_normalization_29/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise;model_1/model/conv2d_19/Conv2D_dequantize]:114
CONV_2D, 0.341, 0.341, 1.09738%, 37.9867%, 0, 1, [model_1/model/batch_normalization_29/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise;model_1/model/conv2d_19/Conv2D1]:115
ADD, 0.005, 0.005, 0.0160906%, 38.0028%, 0, 1, [model_1/model/add_4/add]:116
DEQUANTIZE, 0, 0, 0%, 38.0028%, 0, 1, [model_1/model/conv2d_20/Conv2D_dequantize]:117
DEQUANTIZE, 0, 0, 0%, 38.0028%, 0, 1, [model_1/model/batch_normalization_30/FusedBatchNormV3_dequantize]:118
CONV_2D, 0.364, 0.364, 1.1714%, 39.1742%, 0, 1, [model_1/model/re_lu_20/Relu6;model_1/model/batch_normalization_30/FusedBatchNormV3;model_1/model/batch_normalization_34/FusedBatchNormV3;model_1/model/depthwise_conv2d_11/depthwise;model_1/model/conv2d_20/Conv2D]:119
DEQUANTIZE, 0, 0, 0%, 39.1742%, 0, 1, [model_1/model/batch_normalization_31/FusedBatchNormV3_dequantize]:120
DEQUANTIZE, 0, 0, 0%, 39.1742%, 0, 1, [model_1/model/batch_normalization_31/FusedBatchNormV3;model_1/model/depthwise_conv2d_10/depthwise;model_1/model/depthwise_conv2d_11/depthwise_dequantize]:121
DEPTHWISE_CONV_2D, 0.43, 0.43, 1.38379%, 40.558%, 0, 1, [model_1/model/re_lu_21/Relu6;model_1/model/batch_normalization_31/FusedBatchNormV3;model_1/model/batch_normalization_34/FusedBatchNormV3;model_1/model/depthwise_conv2d_11/depthwise;model_1/model/depthwise_conv2d_10/depthwise]:122
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 40.5612%, 0, 1, [model_1/model/batch_normalization_32/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise;model_1/model/conv2d_21/Conv2D_dequantize]:123
DEQUANTIZE, 0, 0, 0%, 40.5612%, 0, 1, [model_1/model/conv2d_21/Conv2D_dequantize]:124
CONV_2D, 0.432, 0.432, 1.39023%, 41.9515%, 0, 1, [model_1/model/batch_normalization_32/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise;model_1/model/conv2d_21/Conv2D1]:125
ADD, 0.006, 0.006, 0.0193087%, 41.9708%, 0, 1, [model_1/model/add_5/add]:126
DEQUANTIZE, 0, 0, 0%, 41.9708%, 0, 1, [model_1/model/conv2d_22/Conv2D_dequantize]:127
DEQUANTIZE, 0, 0, 0%, 41.9708%, 0, 1, [model_1/model/batch_normalization_33/FusedBatchNormV3_dequantize]:128
CONV_2D, 0.379, 0.379, 1.21967%, 43.1904%, 0, 1, [model_1/model/re_lu_22/Relu6;model_1/model/batch_normalization_33/FusedBatchNormV3;model_1/model/batch_normalization_34/FusedBatchNormV3;model_1/model/depthwise_conv2d_11/depthwise;model_1/model/conv2d_22/Conv2D]:129
DEQUANTIZE, 0, 0, 0%, 43.1904%, 0, 1, [model_1/model/batch_normalization_49/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise_dequantize]:130
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 43.1937%, 0, 1, [model_1/model/batch_normalization_49/FusedBatchNormV3_dequantize]:131
DEPTHWISE_CONV_2D, 0.028, 0.028, 0.0901075%, 43.2838%, 0, 1, [model_1/model/re_lu_34/Relu6;model_1/model/batch_normalization_49/FusedBatchNormV3;model_1/model/depthwise_conv2d_17/depthwise]:132
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 43.287%, 0, 1, [model_1/model/conv2d_32/Conv2D_dequantize]:133
DEQUANTIZE, 0, 0, 0%, 43.287%, 0, 1, [model_1/model/re_lu_35/Relu6;model_1/model/batch_normalization_50/FusedBatchNormV3;model_1/model/conv2d_32/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_32/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_32/Conv2D_dequantize]:134
CONV_2D, 0.035, 0.035, 0.112634%, 43.3996%, 0, 1, [model_1/model/re_lu_35/Relu6;model_1/model/batch_normalization_50/FusedBatchNormV3;model_1/model/conv2d_32/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_32/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_32/Conv2D1]:135
PAD, 0.032, 0.032, 0.10298%, 43.5026%, 0, 1, [model_1/model/zero_padding2d_4/Pad]:136
DEQUANTIZE, 0, 0, 0%, 43.5026%, 0, 1, [model_1/model/batch_normalization_34/FusedBatchNormV3;model_1/model/depthwise_conv2d_11/depthwise_dequantize]:137
DEQUANTIZE, 0, 0, 0%, 43.5026%, 0, 1, [model_1/model/batch_normalization_34/FusedBatchNormV3_dequantize]:138
DEPTHWISE_CONV_2D, 0.126, 0.126, 0.405484%, 43.9081%, 0, 1, [model_1/model/re_lu_23/Relu6;model_1/model/batch_normalization_34/FusedBatchNormV3;model_1/model/depthwise_conv2d_11/depthwise]:139
DEQUANTIZE, 0, 0, 0%, 43.9081%, 0, 1, [model_1/model/batch_normalization_35/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_23/Conv2D_dequantize]:140
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 43.9113%, 0, 1, [model_1/model/conv2d_23/Conv2D_dequantize]:141
CONV_2D, 0.167, 0.167, 0.537427%, 44.4487%, 0, 1, [model_1/model/batch_normalization_35/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_23/Conv2D1]:142
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 44.452%, 0, 1, [model_1/model/conv2d_24/Conv2D_dequantize]:143
DEQUANTIZE, 0, 0, 0%, 44.452%, 0, 1, [model_1/model/batch_normalization_36/FusedBatchNormV3_dequantize]:144
CONV_2D, 0.289, 0.289, 0.930038%, 45.382%, 0, 1, [model_1/model/re_lu_24/Relu6;model_1/model/batch_normalization_36/FusedBatchNormV3;model_1/model/batch_normalization_47/FusedBatchNormV3;model_1/model/depthwise_conv2d_16/depthwise;model_1/model/depthwise_conv2d_20/depthwise;model_1/model/conv2d_24/Conv2D]:145
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 45.3852%, 0, 1, [model_1/model/batch_normalization_37/FusedBatchNormV3_dequantize]:146
DEQUANTIZE, 0, 0, 0%, 45.3852%, 0, 1, [model_1/model/batch_normalization_37/FusedBatchNormV3;model_1/model/depthwise_conv2d_12/depthwise;model_1/model/depthwise_conv2d_20/depthwise_dequantize]:147
DEPTHWISE_CONV_2D, 0.157, 0.157, 0.505246%, 45.8905%, 0, 1, [model_1/model/re_lu_25/Relu6;model_1/model/batch_normalization_37/FusedBatchNormV3;model_1/model/depthwise_conv2d_12/depthwise;model_1/model/depthwise_conv2d_20/depthwise]:148
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 45.8937%, 0, 1, [model_1/model/conv2d_25/Conv2D_dequantize]:149
DEQUANTIZE, 0, 0, 0%, 45.8937%, 0, 1, [model_1/model/batch_normalization_38/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_25/Conv2D_dequantize]:150
CONV_2D, 0.277, 0.277, 0.89142%, 46.7851%, 0, 1, [model_1/model/batch_normalization_38/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_25/Conv2D1]:151
ADD, 0.004, 0.004, 0.0128725%, 46.798%, 0, 1, [model_1/model/add_6/add]:152
DEQUANTIZE, 0, 0, 0%, 46.798%, 0, 1, [model_1/model/batch_normalization_39/FusedBatchNormV3_dequantize]:153
DEQUANTIZE, 0, 0, 0%, 46.798%, 0, 1, [model_1/model/conv2d_26/Conv2D_dequantize]:154
CONV_2D, 0.287, 0.287, 0.923602%, 47.7216%, 0, 1, [model_1/model/re_lu_26/Relu6;model_1/model/batch_normalization_39/FusedBatchNormV3;model_1/model/batch_normalization_47/FusedBatchNormV3;model_1/model/depthwise_conv2d_16/depthwise;model_1/model/depthwise_conv2d_20/depthwise;model_1/model/conv2d_26/Conv2D]:155
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 47.7248%, 0, 1, [model_1/model/batch_normalization_40/FusedBatchNormV3_dequantize]:156
DEQUANTIZE, 0, 0, 0%, 47.7248%, 0, 1, [model_1/model/batch_normalization_40/FusedBatchNormV3;model_1/model/depthwise_conv2d_13/depthwise;model_1/model/depthwise_conv2d_20/depthwise_dequantize]:157
DEPTHWISE_CONV_2D, 0.151, 0.151, 0.485937%, 48.2107%, 0, 1, [model_1/model/re_lu_27/Relu6;model_1/model/batch_normalization_40/FusedBatchNormV3;model_1/model/depthwise_conv2d_13/depthwise;model_1/model/depthwise_conv2d_20/depthwise]:158
DEQUANTIZE, 0, 0, 0%, 48.2107%, 0, 1, [model_1/model/conv2d_27/Conv2D_dequantize]:159
DEQUANTIZE, 0, 0, 0%, 48.2107%, 0, 1, [model_1/model/batch_normalization_41/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_27/Conv2D_dequantize]:160
CONV_2D, 0.277, 0.277, 0.89142%, 49.1021%, 0, 1, [model_1/model/batch_normalization_41/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D;model_1/model/conv2d_27/Conv2D1]:161
ADD, 0.003, 0.003, 0.00965437%, 49.1118%, 0, 1, [model_1/model/add_7/add]:162
DEQUANTIZE, 0, 0, 0%, 49.1118%, 0, 1, [model_1/model/conv2d_28/Conv2D_dequantize]:163
DEQUANTIZE, 0, 0, 0%, 49.1118%, 0, 1, [model_1/model/batch_normalization_42/FusedBatchNormV3_dequantize]:164
CONV_2D, 0.292, 0.292, 0.939692%, 50.0515%, 0, 1, [model_1/model/re_lu_28/Relu6;model_1/model/batch_normalization_42/FusedBatchNormV3;model_1/model/batch_normalization_47/FusedBatchNormV3;model_1/model/depthwise_conv2d_16/depthwise;model_1/model/depthwise_conv2d_20/depthwise;model_1/model/conv2d_28/Conv2D]:165
DEQUANTIZE, 0, 0, 0%, 50.0515%, 0, 1, [model_1/model/batch_normalization_43/FusedBatchNormV3;model_1/model/depthwise_conv2d_14/depthwise;model_1/model/depthwise_conv2d_20/depthwise_dequantize]:166
DEQUANTIZE, 0, 0, 0%, 50.0515%, 0, 1, [model_1/model/batch_normalization_43/FusedBatchNormV3_dequantize]:167
DEPTHWISE_CONV_2D, 0.151, 0.151, 0.485937%, 50.5374%, 0, 1, [model_1/model/re_lu_29/Relu6;model_1/model/batch_normalization_43/FusedBatchNormV3;model_1/model/batch_normalization_47/FusedBatchNormV3;model_1/model/depthwise_conv2d_16/depthwise;model_1/model/depthwise_conv2d_20/depthwise;model_1/model/depthwise_conv2d_14/depthwise]:168
DEQUANTIZE, 0, 0, 0%, 50.5374%, 0, 1, [model_1/model/conv2d_29/Conv2D_dequantize]:169
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 50.5406%, 0, 1, [model_1/model/batch_normalization_44/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D_dequantize]:170
CONV_2D, 0.277, 0.277, 0.89142%, 51.4321%, 0, 1, [model_1/model/batch_normalization_44/FusedBatchNormV3;model_1/model/conv2d_29/Conv2D1]:171
ADD, 0.003, 0.003, 0.00965437%, 51.4417%, 0, 1, [model_1/model/add_8/add]:172
DEQUANTIZE, 0, 0, 0%, 51.4417%, 0, 1, [model_1/model/conv2d_30/Conv2D_dequantize]:173
DEQUANTIZE, 0, 0, 0%, 51.4417%, 0, 1, [model_1/model/batch_normalization_45/FusedBatchNormV3_dequantize]:174
CONV_2D, 0.288, 0.288, 0.92682%, 52.3685%, 0, 1, [model_1/model/re_lu_30/Relu6;model_1/model/batch_normalization_45/FusedBatchNormV3;model_1/model/batch_normalization_47/FusedBatchNormV3;model_1/model/depthwise_conv2d_16/depthwise;model_1/model/depthwise_conv2d_20/depthwise;model_1/model/conv2d_30/Conv2D]:175
DEQUANTIZE, 0, 0, 0%, 52.3685%, 0, 1, [model_1/model/batch_normalization_46/FusedBatchNormV3_dequantize]:176
DEQUANTIZE, 0, 0, 0%, 52.3685%, 0, 1, [model_1/model/batch_normalization_46/FusedBatchNormV3;model_1/model/depthwise_conv2d_15/depthwise;model_1/model/depthwise_conv2d_20/depthwise_dequantize]:177
DEPTHWISE_CONV_2D, 0.081, 0.081, 0.260668%, 52.6292%, 0, 1, [model_1/model/re_lu_31/Relu6;model_1/model/batch_normalization_46/FusedBatchNormV3;model_1/model/depthwise_conv2d_15/depthwise;model_1/model/depthwise_conv2d_20/depthwise]:178
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 52.6324%, 0, 1, [model_1/model/batch_normalization_47/FusedBatchNormV3_dequantize]:179
DEQUANTIZE, 0, 0, 0%, 52.6324%, 0, 1, [model_1/model/batch_normalization_47/FusedBatchNormV3;model_1/model/depthwise_conv2d_16/depthwise;model_1/model/depthwise_conv2d_20/depthwise_dequantize]:180
DEPTHWISE_CONV_2D, 0.071, 0.071, 0.228487%, 52.8609%, 0, 1, [model_1/model/re_lu_32/Relu6;model_1/model/batch_normalization_47/FusedBatchNormV3;model_1/model/depthwise_conv2d_16/depthwise;model_1/model/depthwise_conv2d_20/depthwise]:181
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 52.8641%, 0, 1, [model_1/model/conv2d_31/Conv2D_dequantize]:182
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 52.8673%, 0, 1, [model_1/model/re_lu_33/Relu6;model_1/model/batch_normalization_48/FusedBatchNormV3;model_1/model/conv2d_31/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_31/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_31/Conv2D_dequantize]:183
CONV_2D, 0.097, 0.097, 0.312158%, 53.1795%, 0, 1, [model_1/model/re_lu_33/Relu6;model_1/model/batch_normalization_48/FusedBatchNormV3;model_1/model/conv2d_31/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_31/BiasAdd;model_1/model/depthwise_conv2d_33/depthwise;model_1/model/conv2d_31/Conv2D1]:184
RESIZE_BILINEAR, 0.012, 0.012, 0.0386175%, 53.2181%, 0, 1, [model_1/model/up_sampling2d/resize/ResizeBilinear]:185
ADD, 0.003, 0.003, 0.00965437%, 53.2278%, 0, 1, [model_1/model/add_9/add]:186
RESIZE_BILINEAR, 0.035, 0.035, 0.112634%, 53.3404%, 0, 1, [model_1/model/up_sampling2d_1/resize/ResizeBilinear]:187
ADD, 0.01, 0.01, 0.0321812%, 53.3726%, 0, 1, [model_1/model/add_10/add]:188
RESIZE_BILINEAR, 0.136, 0.136, 0.437665%, 53.8103%, 0, 1, [model_1/model/up_sampling2d_2/resize/ResizeBilinear]:189
ADD, 0.046, 0.046, 0.148034%, 53.9583%, 0, 1, [model_1/model/add_11/add]:190
DEQUANTIZE, 0, 0, 0%, 53.9583%, 0, 1, [model_1/model/batch_normalization_81/FusedBatchNormV3_dequantize]:191
DEQUANTIZE, 0, 0, 0%, 53.9583%, 0, 1, [model_1/model/batch_normalization_81/FusedBatchNormV3;model_1/model/depthwise_conv2d_33/depthwise_dequantize]:192
DEPTHWISE_CONV_2D, 0.262, 0.262, 0.843149%, 54.8014%, 0, 1, [model_1/model/re_lu_66/Relu6;model_1/model/batch_normalization_81/FusedBatchNormV3;model_1/model/depthwise_conv2d_33/depthwise]:193
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 54.8047%, 0, 1, [model_1/model/conv2d_48/Conv2D_dequantize]:194
DEQUANTIZE, 0, 0, 0%, 54.8047%, 0, 1, [model_1/model/re_lu_67/Relu6;model_1/model/batch_normalization_82/FusedBatchNormV3;model_1/model/conv2d_48/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_48/BiasAdd;model_1/model/conv2d_52/Conv2D;model_1/model/conv2d_48/Conv2D_dequantize]:195
CONV_2D, 0.089, 0.089, 0.286413%, 55.0911%, 0, 1, [model_1/model/re_lu_67/Relu6;model_1/model/batch_normalization_82/FusedBatchNormV3;model_1/model/conv2d_48/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_48/BiasAdd;model_1/model/conv2d_52/Conv2D;model_1/model/conv2d_48/Conv2D1]:196
RESIZE_BILINEAR, 0.141, 0.141, 0.453756%, 55.5448%, 0, 1, [model_1/model/up_sampling2d_3/resize/ResizeBilinear]:197
ADD, 0.054, 0.054, 0.173779%, 55.7186%, 0, 1, [model_1/model/add_23/add]:198
DEQUANTIZE, 0, 0, 0%, 55.7186%, 0, 1, [model_1/model/batch_normalization_83/FusedBatchNormV3_dequantize]:199
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 55.7218%, 0, 1, [model_1/model/batch_normalization_83/FusedBatchNormV3;model_1/model/depthwise_conv2d_34/depthwise;model_1/model/conv2d_52/Conv2D_dequantize]:200
DEPTHWISE_CONV_2D, 0.124, 0.124, 0.399047%, 56.1209%, 0, 1, [model_1/model/re_lu_68/Relu6;model_1/model/batch_normalization_83/FusedBatchNormV3;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D;model_1/model/depthwise_conv2d_34/depthwise]:201
DEQUANTIZE, 0, 0, 0%, 56.1209%, 0, 1, [model_1/model/batch_normalization_84/FusedBatchNormV3;model_1/model/conv2d_49/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_49/BiasAdd_dequantize]:202
DEQUANTIZE, 0, 0, 0%, 56.1209%, 0, 1, [model_1/model/conv2d_49/Conv2D_dequantize]:203
CONV_2D, 0.073, 0.073, 0.234923%, 56.3558%, 0, 1, [model_1/model/batch_normalization_84/FusedBatchNormV3;model_1/model/conv2d_49/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_49/BiasAdd;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D;model_1/model/conv2d_49/Conv2D]:204
ADD, 0.018, 0.018, 0.0579262%, 56.4137%, 0, 1, [model_1/model/re_lu_69/Relu6;model_1/model/add_24/add]:205
DEQUANTIZE, 0, 0, 0%, 56.4137%, 0, 1, [model_1/model/batch_normalization_85/FusedBatchNormV3;model_1/model/depthwise_conv2d_35/depthwise;model_1/model/conv2d_52/Conv2D_dequantize]:206
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 56.4169%, 0, 1, [model_1/model/batch_normalization_85/FusedBatchNormV3_dequantize]:207
DEPTHWISE_CONV_2D, 0.126, 0.126, 0.405484%, 56.8224%, 0, 1, [model_1/model/re_lu_70/Relu6;model_1/model/batch_normalization_85/FusedBatchNormV3;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D;model_1/model/depthwise_conv2d_35/depthwise]:208
DEQUANTIZE, 0, 0, 0%, 56.8224%, 0, 1, [model_1/model/batch_normalization_86/FusedBatchNormV3;model_1/model/conv2d_50/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_50/BiasAdd_dequantize]:209
DEQUANTIZE, 0, 0, 0%, 56.8224%, 0, 1, [model_1/model/conv2d_50/Conv2D_dequantize]:210
CONV_2D, 0.075, 0.075, 0.241359%, 57.0638%, 0, 1, [model_1/model/batch_normalization_86/FusedBatchNormV3;model_1/model/conv2d_50/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_50/BiasAdd;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D;model_1/model/conv2d_50/Conv2D]:211
ADD, 0.02, 0.02, 0.0643625%, 57.1281%, 0, 1, [model_1/model/re_lu_71/Relu6;model_1/model/add_25/add]:212
RESIZE_BILINEAR, 0.576, 0.576, 1.85364%, 58.9818%, 0, 1, [model_1/model/up_sampling2d_4/resize/ResizeBilinear]:213
DEQUANTIZE, 0, 0, 0%, 58.9818%, 0, 1, [model_1/model/batch_normalization_87/FusedBatchNormV3_dequantize]:214
DEQUANTIZE, 0, 0, 0%, 58.9818%, 0, 1, [model_1/model/batch_normalization_87/FusedBatchNormV3;model_1/model/depthwise_conv2d_36/depthwise;model_1/model/conv2d_52/Conv2D_dequantize]:215
DEPTHWISE_CONV_2D, 0.528, 0.528, 1.69917%, 60.681%, 0, 1, [model_1/model/re_lu_72/Relu6;model_1/model/batch_normalization_87/FusedBatchNormV3;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D;model_1/model/depthwise_conv2d_36/depthwise]:216
DEQUANTIZE, 0, 0, 0%, 60.681%, 0, 1, [model_1/model/conv2d_51/Conv2D_dequantize]:217
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 60.6842%, 0, 1, [model_1/model/batch_normalization_88/FusedBatchNormV3;model_1/model/conv2d_51/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_51/BiasAdd_dequantize]:218
CONV_2D, 0.361, 0.361, 1.16174%, 61.8459%, 0, 1, [model_1/model/batch_normalization_88/FusedBatchNormV3;model_1/model/conv2d_51/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_51/BiasAdd;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D;model_1/model/conv2d_51/Conv2D]:219
ADD, 0.122, 0.122, 0.392611%, 62.2385%, 0, 1, [model_1/model/re_lu_73/Relu6;model_1/model/add_26/add]:220
DEQUANTIZE, 0, 0, 0%, 62.2385%, 0, 1, [model_1/model/batch_normalization_89/FusedBatchNormV3_dequantize]:221
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 62.2417%, 0, 1, [model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D_dequantize]:222
DEPTHWISE_CONV_2D, 0.513, 0.513, 1.6509%, 63.8926%, 0, 1, [model_1/model/re_lu_74/Relu6;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D]:223
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 63.8959%, 0, 1, [model_1/model/conv2d_52/Conv2D_dequantize]:224
DEQUANTIZE, 0, 0, 0%, 63.8959%, 0, 1, [model_1/model/batch_normalization_90/FusedBatchNormV3;model_1/model/conv2d_52/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_52/BiasAdd_dequantize]:225
CONV_2D, 0.32, 0.32, 1.0298%, 64.9257%, 0, 1, [model_1/model/batch_normalization_90/FusedBatchNormV3;model_1/model/conv2d_52/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_52/BiasAdd;model_1/model/batch_normalization_89/FusedBatchNormV3;model_1/model/depthwise_conv2d_37/depthwise;model_1/model/conv2d_52/Conv2D]:226
ADD, 0.121, 0.121, 0.389393%, 65.3151%, 0, 1, [model_1/model/re_lu_75/Relu6;model_1/model/add_27/add]:227
DEQUANTIZE, 0, 0, 0%, 65.3151%, 0, 1, [model_1/model/output_segmentation/Conv2D_dequantize]:228
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 65.3183%, 0, 1, [model_1/model/output_segmentation/BiasAdd;model_1/model/conv_poseflag/Conv2D;model_1/model/output_segmentation/Conv2D;model_1/model/output_segmentation/BiasAdd/ReadVariableOp/resource_dequantize]:229
CONV_2D, 8.231, 8.231, 26.4884%, 91.8067%, 0, 1, [Identity_2]:230
DEQUANTIZE, 0.002, 0.002, 0.00643625%, 91.8131%, 0, 1, [model_1/model/output_heatmap/BiasAdd;model_1/model/output_heatmap/Conv2D;model_1/model/output_heatmap/BiasAdd/ReadVariableOp/resource_dequantize]:231
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 91.8163%, 0, 1, [model_1/model/output_heatmap/Conv2D_dequantize]:232
CONV_2D, 0.48, 0.48, 1.5447%, 93.361%, 0, 1, [Identity_3]:233
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 93.3642%, 0, 1, [model_1/model/batch_normalization_55/FusedBatchNormV3;model_1/model/depthwise_conv2d_20/depthwise_dequantize]:234
DEQUANTIZE, 0, 0, 0%, 93.3642%, 0, 1, [model_1/model/batch_normalization_55/FusedBatchNormV3_dequantize]:235
DEPTHWISE_CONV_2D, 0.132, 0.132, 0.424792%, 93.789%, 0, 1, [model_1/model/re_lu_40/Relu6;model_1/model/batch_normalization_55/FusedBatchNormV3;model_1/model/depthwise_conv2d_20/depthwise]:236
DEQUANTIZE, 0, 0, 0%, 93.789%, 0, 1, [model_1/model/re_lu_41/Relu6;model_1/model/batch_normalization_56/FusedBatchNormV3;model_1/model/conv2d_35/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_35/BiasAdd;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_35/Conv2D_dequantize]:237
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 93.7922%, 0, 1, [model_1/model/conv2d_35/Conv2D_dequantize]:238
CONV_2D, 0.649, 0.649, 2.08856%, 95.8808%, 0, 1, [model_1/model/re_lu_41/Relu6;model_1/model/batch_normalization_56/FusedBatchNormV3;model_1/model/conv2d_35/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_35/BiasAdd;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_35/Conv2D1]:239
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 95.884%, 0, 1, [model_1/model/batch_normalization_57/FusedBatchNormV3;model_1/model/depthwise_conv2d_21/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:240
DEQUANTIZE, 0, 0, 0%, 95.884%, 0, 1, [model_1/model/batch_normalization_57/FusedBatchNormV3_dequantize]:241
DEPTHWISE_CONV_2D, 0.013, 0.013, 0.0418356%, 95.9259%, 0, 1, [model_1/model/re_lu_42/Relu6;model_1/model/batch_normalization_57/FusedBatchNormV3;model_1/model/depthwise_conv2d_21/depthwise;model_1/model/conv2d_46/Conv2D]:242
DEQUANTIZE, 0, 0, 0%, 95.9259%, 0, 1, [model_1/model/conv2d_36/Conv2D_dequantize]:243
DEQUANTIZE, 0, 0, 0%, 95.9259%, 0, 1, [model_1/model/batch_normalization_58/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_36/Conv2D_dequantize]:244
CONV_2D, 0.093, 0.093, 0.299286%, 96.2251%, 0, 1, [model_1/model/batch_normalization_58/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_36/Conv2D1]:245
MAX_POOL_2D, 0.01, 0.01, 0.0321812%, 96.2573%, 0, 1, [model_1/model/max_pooling2d/MaxPool]:246
ADD, 0.006, 0.006, 0.0193087%, 96.2766%, 0, 1, [model_1/model/re_lu_43/Relu6;model_1/model/add_12/add]:247
DEQUANTIZE, 0, 0, 0%, 96.2766%, 0, 1, [model_1/model/batch_normalization_59/FusedBatchNormV3;model_1/model/depthwise_conv2d_22/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:248
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 96.2798%, 0, 1, [model_1/model/batch_normalization_59/FusedBatchNormV3_dequantize]:249
DEPTHWISE_CONV_2D, 0.007, 0.007, 0.0225269%, 96.3024%, 0, 1, [model_1/model/re_lu_44/Relu6;model_1/model/batch_normalization_59/FusedBatchNormV3;model_1/model/depthwise_conv2d_22/depthwise;model_1/model/conv2d_46/Conv2D]:250
DEQUANTIZE, 0, 0, 0%, 96.3024%, 0, 1, [model_1/model/conv2d_37/Conv2D_dequantize]:251
DEQUANTIZE, 0, 0, 0%, 96.3024%, 0, 1, [model_1/model/batch_normalization_60/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_37/Conv2D_dequantize]:252
CONV_2D, 0.089, 0.089, 0.286413%, 96.5888%, 0, 1, [model_1/model/batch_normalization_60/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_37/Conv2D1]:253
ADD, 0.002, 0.002, 0.00643625%, 96.5952%, 0, 1, [model_1/model/re_lu_45/Relu6;model_1/model/add_13/add]:254
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 96.5984%, 0, 1, [model_1/model/batch_normalization_61/FusedBatchNormV3;model_1/model/depthwise_conv2d_23/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:255
DEQUANTIZE, 0, 0, 0%, 96.5984%, 0, 1, [model_1/model/batch_normalization_61/FusedBatchNormV3_dequantize]:256
DEPTHWISE_CONV_2D, 0.008, 0.008, 0.025745%, 96.6242%, 0, 1, [model_1/model/re_lu_46/Relu6;model_1/model/batch_normalization_61/FusedBatchNormV3;model_1/model/batch_normalization_77/FusedBatchNormV3;model_1/model/depthwise_conv2d_31/depthwise;model_1/model/conv2d_46/Conv2D;model_1/model/depthwise_conv2d_23/depthwise]:257
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 96.6274%, 0, 1, [model_1/model/batch_normalization_62/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_38/Conv2D_dequantize]:258
DEQUANTIZE, 0, 0, 0%, 96.6274%, 0, 1, [model_1/model/conv2d_38/Conv2D_dequantize]:259
CONV_2D, 0.09, 0.09, 0.289631%, 96.917%, 0, 1, [model_1/model/batch_normalization_62/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_38/Conv2D1]:260
ADD, 0.001, 0.001, 0.00321812%, 96.9203%, 0, 1, [model_1/model/re_lu_47/Relu6;model_1/model/add_14/add]:261
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 96.9235%, 0, 1, [model_1/model/batch_normalization_63/FusedBatchNormV3;model_1/model/depthwise_conv2d_24/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:262
DEQUANTIZE, 0, 0, 0%, 96.9235%, 0, 1, [model_1/model/batch_normalization_63/FusedBatchNormV3_dequantize]:263
DEPTHWISE_CONV_2D, 0.008, 0.008, 0.025745%, 96.9492%, 0, 1, [model_1/model/re_lu_48/Relu6;model_1/model/batch_normalization_63/FusedBatchNormV3;model_1/model/batch_normalization_77/FusedBatchNormV3;model_1/model/depthwise_conv2d_31/depthwise;model_1/model/conv2d_46/Conv2D;model_1/model/depthwise_conv2d_24/depthwise]:264
DEQUANTIZE, 0, 0, 0%, 96.9492%, 0, 1, [model_1/model/conv2d_39/Conv2D_dequantize]:265
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 96.9524%, 0, 1, [model_1/model/batch_normalization_64/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_39/Conv2D_dequantize]:266
CONV_2D, 0.089, 0.089, 0.286413%, 97.2388%, 0, 1, [model_1/model/batch_normalization_64/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_39/Conv2D1]:267
ADD, 0.001, 0.001, 0.00321812%, 97.2421%, 0, 1, [model_1/model/re_lu_49/Relu6;model_1/model/add_15/add]:268
DEQUANTIZE, 0, 0, 0%, 97.2421%, 0, 1, [model_1/model/batch_normalization_65/FusedBatchNormV3;model_1/model/depthwise_conv2d_25/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:269
DEQUANTIZE, 0, 0, 0%, 97.2421%, 0, 1, [model_1/model/batch_normalization_65/FusedBatchNormV3_dequantize]:270
DEPTHWISE_CONV_2D, 0.007, 0.007, 0.0225269%, 97.2646%, 0, 1, [model_1/model/re_lu_50/Relu6;model_1/model/batch_normalization_65/FusedBatchNormV3;model_1/model/depthwise_conv2d_25/depthwise;model_1/model/conv2d_46/Conv2D]:271
DEQUANTIZE, 0, 0, 0%, 97.2646%, 0, 1, [model_1/model/conv2d_40/Conv2D_dequantize]:272
DEQUANTIZE, 0, 0, 0%, 97.2646%, 0, 1, [model_1/model/batch_normalization_66/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_40/Conv2D_dequantize]:273
CONV_2D, 0.092, 0.092, 0.296067%, 97.5607%, 0, 1, [model_1/model/batch_normalization_66/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_40/Conv2D1]:274
ADD, 0.001, 0.001, 0.00321812%, 97.5639%, 0, 1, [model_1/model/re_lu_51/Relu6;model_1/model/add_16/add]:275
DEQUANTIZE, 0, 0, 0%, 97.5639%, 0, 1, [model_1/model/batch_normalization_67/FusedBatchNormV3_dequantize]:276
DEQUANTIZE, 0, 0, 0%, 97.5639%, 0, 1, [model_1/model/batch_normalization_67/FusedBatchNormV3;model_1/model/depthwise_conv2d_26/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:277
DEPTHWISE_CONV_2D, 0.005, 0.005, 0.0160906%, 97.58%, 0, 1, [model_1/model/re_lu_52/Relu6;model_1/model/batch_normalization_67/FusedBatchNormV3;model_1/model/depthwise_conv2d_26/depthwise;model_1/model/conv2d_46/Conv2D]:278
DEQUANTIZE, 0, 0, 0%, 97.58%, 0, 1, [model_1/model/conv2d_41/Conv2D_dequantize]:279
DEQUANTIZE, 0, 0, 0%, 97.58%, 0, 1, [model_1/model/batch_normalization_68/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_41/Conv2D_dequantize]:280
CONV_2D, 0.078, 0.078, 0.251014%, 97.831%, 0, 1, [model_1/model/batch_normalization_68/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_41/Conv2D1]:281
MAX_POOL_2D, 0.003, 0.003, 0.00965437%, 97.8406%, 0, 1, [model_1/model/max_pooling2d_1/MaxPool]:282
ADD, 0, 0, 0%, 97.8406%, 0, 1, [model_1/model/re_lu_53/Relu6;model_1/model/add_17/add]:283
DEQUANTIZE, 0, 0, 0%, 97.8406%, 0, 1, [model_1/model/batch_normalization_69/FusedBatchNormV3;model_1/model/depthwise_conv2d_27/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:284
DEQUANTIZE, 0, 0, 0%, 97.8406%, 0, 1, [model_1/model/batch_normalization_69/FusedBatchNormV3_dequantize]:285
DEPTHWISE_CONV_2D, 0.005, 0.005, 0.0160906%, 97.8567%, 0, 1, [model_1/model/re_lu_54/Relu6;model_1/model/batch_normalization_69/FusedBatchNormV3;model_1/model/depthwise_conv2d_27/depthwise;model_1/model/conv2d_46/Conv2D]:286
DEQUANTIZE, 0, 0, 0%, 97.8567%, 0, 1, [model_1/model/batch_normalization_70/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_42/Conv2D_dequantize]:287
DEQUANTIZE, 0, 0, 0%, 97.8567%, 0, 1, [model_1/model/conv2d_42/Conv2D_dequantize]:288
CONV_2D, 0.076, 0.076, 0.244577%, 98.1013%, 0, 1, [model_1/model/batch_normalization_70/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_42/Conv2D1]:289
ADD, 0.001, 0.001, 0.00321812%, 98.1045%, 0, 1, [model_1/model/re_lu_55/Relu6;model_1/model/add_18/add]:290
DEQUANTIZE, 0, 0, 0%, 98.1045%, 0, 1, [model_1/model/batch_normalization_71/FusedBatchNormV3;model_1/model/depthwise_conv2d_28/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:291
DEQUANTIZE, 0, 0, 0%, 98.1045%, 0, 1, [model_1/model/batch_normalization_71/FusedBatchNormV3_dequantize]:292
DEPTHWISE_CONV_2D, 0.006, 0.006, 0.0193087%, 98.1238%, 0, 1, [model_1/model/re_lu_56/Relu6;model_1/model/batch_normalization_71/FusedBatchNormV3;model_1/model/depthwise_conv2d_28/depthwise;model_1/model/conv2d_46/Conv2D]:293
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 98.1271%, 0, 1, [model_1/model/batch_normalization_72/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_43/Conv2D_dequantize]:294
DEQUANTIZE, 0, 0, 0%, 98.1271%, 0, 1, [model_1/model/conv2d_43/Conv2D_dequantize]:295
CONV_2D, 0.076, 0.076, 0.244577%, 98.3716%, 0, 1, [model_1/model/batch_normalization_72/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_43/Conv2D1]:296
ADD, 0, 0, 0%, 98.3716%, 0, 1, [model_1/model/re_lu_57/Relu6;model_1/model/add_19/add]:297
DEQUANTIZE, 0, 0, 0%, 98.3716%, 0, 1, [model_1/model/batch_normalization_73/FusedBatchNormV3;model_1/model/depthwise_conv2d_29/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:298
DEQUANTIZE, 0, 0, 0%, 98.3716%, 0, 1, [model_1/model/batch_normalization_73/FusedBatchNormV3_dequantize]:299
DEPTHWISE_CONV_2D, 0.005, 0.005, 0.0160906%, 98.3877%, 0, 1, [model_1/model/re_lu_58/Relu6;model_1/model/batch_normalization_73/FusedBatchNormV3;model_1/model/batch_normalization_77/FusedBatchNormV3;model_1/model/depthwise_conv2d_31/depthwise;model_1/model/conv2d_46/Conv2D;model_1/model/depthwise_conv2d_29/depthwise]:300
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 98.3909%, 0, 1, [model_1/model/batch_normalization_74/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_44/Conv2D_dequantize]:301
DEQUANTIZE, 0, 0, 0%, 98.3909%, 0, 1, [model_1/model/conv2d_44/Conv2D_dequantize]:302
CONV_2D, 0.068, 0.068, 0.218832%, 98.6098%, 0, 1, [model_1/model/batch_normalization_74/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_44/Conv2D1]:303
ADD, 0.001, 0.001, 0.00321812%, 98.613%, 0, 1, [model_1/model/re_lu_59/Relu6;model_1/model/add_20/add]:304
DEQUANTIZE, 0, 0, 0%, 98.613%, 0, 1, [model_1/model/batch_normalization_75/FusedBatchNormV3_dequantize]:305
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 98.6162%, 0, 1, [model_1/model/batch_normalization_75/FusedBatchNormV3;model_1/model/depthwise_conv2d_30/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:306
DEPTHWISE_CONV_2D, 0.004, 0.004, 0.0128725%, 98.6291%, 0, 1, [model_1/model/re_lu_60/Relu6;model_1/model/batch_normalization_75/FusedBatchNormV3;model_1/model/depthwise_conv2d_30/depthwise;model_1/model/conv2d_46/Conv2D]:307
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 98.6323%, 0, 1, [model_1/model/batch_normalization_76/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_45/Conv2D_dequantize]:308
DEQUANTIZE, 0, 0, 0%, 98.6323%, 0, 1, [model_1/model/conv2d_45/Conv2D_dequantize]:309
CONV_2D, 0.073, 0.073, 0.234923%, 98.8672%, 0, 1, [model_1/model/batch_normalization_76/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_45/Conv2D1]:310
ADD, 0.001, 0.001, 0.00321812%, 98.8704%, 0, 1, [model_1/model/re_lu_61/Relu6;model_1/model/add_21/add]:311
DEQUANTIZE, 0, 0, 0%, 98.8704%, 0, 1, [model_1/model/batch_normalization_77/FusedBatchNormV3;model_1/model/depthwise_conv2d_31/depthwise;model_1/model/conv2d_46/Conv2D_dequantize]:312
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 98.8737%, 0, 1, [model_1/model/batch_normalization_77/FusedBatchNormV3_dequantize]:313
DEPTHWISE_CONV_2D, 0.003, 0.003, 0.00965437%, 98.8833%, 0, 1, [model_1/model/re_lu_62/Relu6;model_1/model/batch_normalization_77/FusedBatchNormV3;model_1/model/depthwise_conv2d_31/depthwise;model_1/model/conv2d_46/Conv2D]:314
DEQUANTIZE, 0, 0, 0%, 98.8833%, 0, 1, [model_1/model/conv2d_46/Conv2D_dequantize]:315
DEQUANTIZE, 0, 0, 0%, 98.8833%, 0, 1, [model_1/model/batch_normalization_78/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D_dequantize]:316
CONV_2D, 0.071, 0.071, 0.228487%, 99.1118%, 0, 1, [model_1/model/batch_normalization_78/FusedBatchNormV3;model_1/model/conv2d_46/Conv2D1]:317
ADD, 0, 0, 0%, 99.1118%, 0, 1, [model_1/model/re_lu_63/Relu6;model_1/model/add_22/add]:318
DEQUANTIZE, 0, 0, 0%, 99.1118%, 0, 1, [model_1/model/convld_3d/BiasAdd;model_1/model/convld_3d/Conv2D;model_1/model/convld_3d/BiasAdd/ReadVariableOp/resource_dequantize]:319
DEQUANTIZE, 0, 0, 0%, 99.1118%, 0, 1, [model_1/model/convld_3d/Conv2D_dequantize]:320
CONV_2D, 0.166, 0.166, 0.534209%, 99.646%, 0, 1, [model_1/model/convld_3d/BiasAdd;model_1/model/convld_3d/Conv2D;model_1/model/convld_3d/BiasAdd/ReadVariableOp/resource1]:321
RESHAPE, 0.001, 0.001, 0.00321812%, 99.6492%, 0, 1, [Identity]:322
DEQUANTIZE, 0.001, 0.001, 0.00321812%, 99.6524%, 0, 1, [model_1/model/convworld_3d/Conv2D_dequantize]:323
DEQUANTIZE, 0, 0, 0%, 99.6524%, 0, 1, [model_1/model/convworld_3d/BiasAdd;model_1/model/convworld_3d/Conv2D;model_1/model/convworld_3d/BiasAdd/ReadVariableOp/resource_dequantize]:324
CONV_2D, 0.097, 0.097, 0.312158%, 99.9646%, 0, 1, [model_1/model/convworld_3d/BiasAdd;model_1/model/convworld_3d/Conv2D;model_1/model/convworld_3d/BiasAdd/ReadVariableOp/resource1]:325
RESHAPE, 0, 0, 0%, 99.9646%, 0, 1, [Identity_4]:326
DEQUANTIZE, 0, 0, 0%, 99.9646%, 0, 1, [model_1/model/conv_poseflag/BiasAdd;model_1/model/conv_poseflag/Conv2D;model_1/model/conv_poseflag/BiasAdd/ReadVariableOp/resource_dequantize]:327
DEQUANTIZE, 0, 0, 0%, 99.9646%, 0, 1, [model_1/model/conv_poseflag/Conv2D_dequantize]:328
CONV_2D, 0.006, 0.006, 0.0193087%, 99.9839%, 0, 1, [model_1/model/conv_poseflag/BiasAdd;model_1/model/conv_poseflag/Conv2D;model_1/model/conv_poseflag/BiasAdd/ReadVariableOp/resource1]:329
LOGISTIC, 0.005, 0.005, 0.0160906%, 100%, 0, 1, [model_1/model/activation_poseflag/Sigmoid]:330
RESHAPE, 0, 0, 0%, 100%, 0, 1, [Identity_1]:331

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
CONV_2D, 8.231, 8.231, 26.4884%, 26.4884%, 0, 1, [Identity_2]:230
DEPTHWISE_CONV_2D, 0.931, 0.931, 2.99607%, 29.4845%, 0, 1, [model_1/model/re_lu_5/Relu6;model_1/model/batch_normalization_7/FusedBatchNormV3;model_1/model/batch_normalization_10/FusedBatchNormV3;model_1/model/depthwise_conv2d_3/depthwise;model_1/model/conv2d_29/Conv2D;model_1/model/depthwise_conv2d_2/depthwise]:31
CONV_2D, 0.816, 0.816, 2.62599%, 32.1104%, 0, 1, [model_1/model/re_lu/Relu6;model_1/model/batch_normalization/FusedBatchNormV3;model_1/model/batch_normalization_53/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/conv2d/Conv2D]:3
DEPTHWISE_CONV_2D, 0.738, 0.738, 2.37498%, 34.4854%, 0, 1, [model_1/model/re_lu_9/Relu6;model_1/model/batch_normalization_13/FusedBatchNormV3;model_1/model/batch_normalization_16/FusedBatchNormV3;model_1/model/depthwise_conv2d_5/depthwise;model_1/model/depthwise_conv2d_4/depthwise]:57
CONV_2D, 0.649, 0.649, 2.08856%, 36.574%, 0, 1, [model_1/model/re_lu_41/Relu6;model_1/model/batch_normalization_56/FusedBatchNormV3;model_1/model/conv2d_35/BiasAdd/ReadVariableOp/resource;model_1/model/conv2d_35/BiasAdd;model_1/model/conv2d_46/Conv2D;model_1/model/conv2d_35/Conv2D1]:239
CONV_2D, 0.607, 0.607, 1.9534%, 38.5274%, 0, 1, [model_1/model/re_lu_2/Relu6;model_1/model/batch_normalization_3/FusedBatchNormV3;model_1/model/batch_normalization_4/FusedBatchNormV3;model_1/model/depthwise_conv2d_1/depthwise;model_1/model/conv2d_15/Conv2D;model_1/model/conv2d_2/Conv2D]:12
CONV_2D, 0.6, 0.6, 1.93087%, 40.4583%, 0, 1, [model_1/model/batch_normalization_8/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/conv2d_5/Conv2D1]:34
RESIZE_BILINEAR, 0.576, 0.576, 1.85364%, 42.3119%, 0, 1, [model_1/model/up_sampling2d_4/resize/ResizeBilinear]:213
DEPTHWISE_CONV_2D, 0.561, 0.561, 1.80537%, 44.1173%, 0, 1, [model_1/model/re_lu_7/Relu6;model_1/model/batch_normalization_10/FusedBatchNormV3;model_1/model/depthwise_conv2d_3/depthwise;model_1/model/conv2d_29/Conv2D]:48
DEPTHWISE_CONV_2D, 0.534, 0.534, 1.71848%, 45.8357%, 0, 1, [model_1/model/re_lu_1/Relu6;model_1/model/batch_normalization_1/FusedBatchNormV3;model_1/model/batch_normalization_53/FusedBatchNormV3;model_1/model/depthwise_conv2d_19/depthwise;model_1/model/depthwise_conv2d/depthwise]:6

Number of nodes executed: 332
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
CONV_2D, 58, 21.645, 69.6563%, 69.6563%, 0, 58
DEPTHWISE_CONV_2D, 38, 7.685, 24.7313%, 94.3876%, 0, 38
RESIZE_BILINEAR, 5, 0.9, 2.89631%, 97.2839%, 0, 5
ADD, 28, 0.47, 1.51252%, 98.7964%, 0, 28
PAD, 5, 0.302, 0.971874%, 99.7683%, 0, 5
DEQUANTIZE, 192, 0.053, 0.170561%, 99.9389%, 0, 192
MAX_POOL_2D, 2, 0.013, 0.0418356%, 99.9807%, 0, 2
LOGISTIC, 1, 0.005, 0.0160906%, 99.9968%, 0, 1
RESHAPE, 3, 0.001, 0.00321812%, 100%, 0, 3

Timings (microseconds): count=1 curr=31074
Memory (bytes): count=0
332 nodes observed


