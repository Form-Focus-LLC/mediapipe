Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1400.77, 1400.77, 52.2643%, 52.2643%, 25360, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1279.39, 1279.39, 47.7357%, 100%, 36, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 1400.77, 1400.77, 52.2643%, 52.2643%, 25360, 1, ModifyGraphWithDelegate/0
AllocateTensors, 1279.39, 1279.39, 47.7357%, 100%, 36, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 1400.77, 52.2643%, 52.2643%, 25360, 1
AllocateTensors, 1, 1279.4, 47.7357%, 100%, 36, 1

Timings (microseconds): count=1 curr=2680165
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 0.993, 1.0004, 100%, 100%, 0, 1, [Identity_1	 Identity]:291

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 0.993, 1.0004, 100%, 100%, 0, 1, [Identity_1	 Identity]:291

Number of nodes executed: 1
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
TfLiteNnapiDelegate, 1, 1, 100%, 100%, 0, 1

Timings (microseconds): count=20 first=993 curr=979 min=918 max=1540 avg=1000.4 std=126
Memory (bytes): count=0
1 nodes observed


