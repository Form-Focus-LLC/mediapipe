Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1420.31, 1420.31, 50.812%, 50.812%, 13568, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1374.91, 1374.91, 49.188%, 100%, 0, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1420.31, 1420.31, 50.812%, 50.812%, 13568, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1374.91, 1374.91, 49.188%, 100%, 0, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 1420.31, 50.812%, 50.812%, 13568, 1
AllocateTensors, 1, 1374.92, 49.188%, 100%, 0, 1

Timings (microseconds): count=1 curr=2795225
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.415, 1.33815, 100%, 100%, 0, 1, [Identity_2	 Identity_3	 Identity	 Identity_4	 Identity_1]:305

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.415, 1.33815, 100%, 100%, 0, 1, [Identity_2	 Identity_3	 Identity	 Identity_4	 Identity_1]:305

Number of nodes executed: 1
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
TfLiteNnapiDelegate, 1, 1.338, 100%, 100%, 0, 1

Timings (microseconds): count=20 first=1415 curr=1261 min=1026 max=3370 avg=1338.15 std=486
Memory (bytes): count=0
1 nodes observed


