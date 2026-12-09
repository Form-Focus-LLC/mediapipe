Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1654.41, 1654.41, 52.9842%, 52.9842%, 25312, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1468.05, 1468.05, 47.0158%, 100%, 52, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1654.41, 1654.41, 52.9842%, 52.9842%, 25312, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1468.05, 1468.05, 47.0158%, 100%, 52, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 1654.41, 52.9842%, 52.9842%, 25312, 1
AllocateTensors, 1, 1468.05, 47.0158%, 100%, 52, 1

Timings (microseconds): count=1 curr=3122461
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.502, 1.502, 100%, 100%, 0, 1, [Identity_1	 Identity]:291

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.502, 1.502, 100%, 100%, 0, 1, [Identity_1	 Identity]:291

Number of nodes executed: 1
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
TfLiteNnapiDelegate, 1, 1.502, 100%, 100%, 0, 1

Timings (microseconds): count=1 curr=1502
Memory (bytes): count=0
1 nodes observed


