Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 2046.94, 2046.94, 50.4018%, 50.4018%, 30296, 1, ModifyGraphWithDelegate/0
AllocateTensors, 2014.3, 2014.3, 49.5982%, 100%, 0, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 2046.94, 2046.94, 50.4018%, 50.4018%, 30296, 1, ModifyGraphWithDelegate/0
AllocateTensors, 2014.3, 2014.3, 49.5982%, 100%, 0, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 2046.94, 50.4018%, 50.4018%, 30296, 1
AllocateTensors, 1, 2014.3, 49.5982%, 100%, 0, 1

Timings (microseconds): count=1 curr=4061233
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.222, 1.2477, 100%, 100%, 0, 1, [Identity_2	 Identity_3	 Identity	 Identity_4	 Identity_1]:332

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 1.222, 1.2477, 100%, 100%, 0, 1, [Identity_2	 Identity_3	 Identity	 Identity_4	 Identity_1]:332

Number of nodes executed: 1
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
TfLiteNnapiDelegate, 1, 1.247, 100%, 100%, 0, 1

Timings (microseconds): count=20 first=1222 curr=1170 min=1066 max=2600 avg=1247.7 std=337
Memory (bytes): count=0
1 nodes observed


