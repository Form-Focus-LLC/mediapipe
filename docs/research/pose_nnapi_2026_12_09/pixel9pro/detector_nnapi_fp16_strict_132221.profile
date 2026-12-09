Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1678.03, 1678.03, 52.0346%, 52.0346%, 25212, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1546.81, 1546.81, 47.9654%, 100%, 0, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1678.03, 1678.03, 52.0346%, 52.0346%, 25212, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1546.81, 1546.81, 47.9654%, 100%, 0, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 1678.03, 52.0346%, 52.0346%, 25212, 1
AllocateTensors, 1, 1546.81, 47.9654%, 100%, 0, 1

Timings (microseconds): count=1 curr=3224842
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.177, 1.29655, 100%, 100%, 0, 1, [Identity_1	 Identity]:291

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.177, 1.29655, 100%, 100%, 0, 1, [Identity_1	 Identity]:291

Number of nodes executed: 1
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
TfLiteNnapiDelegate, 1, 1.296, 100%, 100%, 0, 1

Timings (microseconds): count=20 first=1177 curr=1124 min=1096 max=2774 avg=1296.55 std=465
Memory (bytes): count=0
1 nodes observed


