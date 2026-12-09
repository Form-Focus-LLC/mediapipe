Profiling Info for Benchmark Initialization:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 3348.4, 3348.4, 51.5501%, 51.5501%, 131056, 1, ModifyGraphWithDelegate/0
AllocateTensors, 3147.03, 3147.03, 48.4499%, 100%, 0, 1, AllocateTensors/0

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
ModifyGraphWithDelegate, 3348.4, 3348.4, 51.5501%, 51.5501%, 131056, 1, ModifyGraphWithDelegate/0
AllocateTensors, 3147.03, 3147.03, 48.4499%, 100%, 0, 1, AllocateTensors/0

Number of nodes executed: 2
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
ModifyGraphWithDelegate, 1, 3348.4, 51.5501%, 51.5501%, 131056, 1
AllocateTensors, 1, 3147.03, 48.4499%, 100%, 0, 1

Timings (microseconds): count=1 curr=6495434
Memory (bytes): count=0
2 nodes observed


Operator-wise Profiling Info for Regular Benchmark Runs:
============================== Run Order ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 2.55, 3.02535, 100%, 100%, 0, 1, [Identity_2	 Identity_3	 Identity	 Identity_4	 Identity_1]:689

============================== Top by Computation Time ==============================
node type, first, avg_ms, %, cdf%, mem KB, times called, name
TfLiteNnapiDelegate, 2.55, 3.02535, 100%, 100%, 0, 1, [Identity_2	 Identity_3	 Identity	 Identity_4	 Identity_1]:689

Number of nodes executed: 1
============================== Summary by node type ==============================
node type, count, avg_ms, avg %, cdf %, mem KB, times called
TfLiteNnapiDelegate, 1, 3.025, 100%, 100%, 0, 1

Timings (microseconds): count=20 first=2550 curr=2678 min=2466 max=5326 avg=3025.35 std=699
Memory (bytes): count=0
1 nodes observed


