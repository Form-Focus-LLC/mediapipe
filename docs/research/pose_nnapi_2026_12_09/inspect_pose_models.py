#!/usr/bin/env python3
"""Inspect local pose task bundles using flatc-generated schema_generated.py.

Generate that module from the pinned LiteRT schema with flatc --python
--gen-onefile. Put its directory and flatbuffers/python on PYTHONPATH.
This performs static inspection only; it does not predict driver support or
runtime memory allocation. No models or application files are modified.
"""

import argparse
from collections import Counter
import hashlib
import json
import math
from pathlib import Path
import zipfile

import schema_generated as schema


def enum_names(enum):
    return {v: k for k, v in vars(enum).items() if isinstance(v, int)}


TYPES = enum_names(schema.TensorType)
OPS = enum_names(schema.BuiltinOperator)
TYPE_BYTES = {"FLOAT32": 4, "FLOAT16": 2, "INT32": 4, "INT64": 8,
              "UINT8": 1, "INT8": 1, "BOOL": 1}


def inspect_model(data):
    if data[4:8] != b"TFL3":
        raise ValueError("Expected a TFLite flatbuffer")
    model = schema.Model.GetRootAs(data, 0)
    codes = []
    for i in range(model.OperatorCodesLength()):
        code = model.OperatorCodes(i)
        builtin = max(code.BuiltinCode(), code.DeprecatedBuiltinCode())
        codes.append({"name": OPS[builtin], "version": code.Version(),
                      "custom_code": (code.CustomCode() or b"").decode()})
    graphs = []
    for g in range(model.SubgraphsLength()):
        graph = model.Subgraphs(g)
        tensors = []
        for i in range(graph.TensorsLength()):
            tensor = graph.Tensors(i)
            shape = [tensor.Shape(j) for j in range(tensor.ShapeLength())]
            kind = TYPES[tensor.Type()]
            buffer = model.Buffers(tensor.Buffer())
            quant = tensor.Quantization()
            tensors.append({
                "index": i, "name": (tensor.Name() or b"").decode(),
                "shape": shape, "dtype": kind,
                "shape_signature": [tensor.ShapeSignature(j) for j in range(tensor.ShapeSignatureLength())],
                "logical_bytes": math.prod(shape) * TYPE_BYTES[kind],
                "stored_buffer_bytes": buffer.DataLength(),
                "quant_scale_count": quant.ScaleLength() if quant else 0,
                "has_sparsity": tensor.Sparsity() is not None,
                "is_variable": tensor.IsVariable(),
            })
        operators = []
        for i in range(graph.OperatorsLength()):
            op = graph.Operators(i)
            operators.append({"index": i, **codes[op.OpcodeIndex()],
                              "inputs": [op.Inputs(j) for j in range(op.InputsLength())],
                              "outputs": [op.Outputs(j) for j in range(op.OutputsLength())]})
        inputs = [graph.Inputs(i) for i in range(graph.InputsLength())]
        outputs = [graph.Outputs(i) for i in range(graph.OutputsLength())]
        runtime = [t for t in tensors if not t["stored_buffer_bytes"]]
        intermediate = [t for t in runtime if t["index"] not in inputs + outputs]
        graphs.append({
            "index": g, "inputs": [tensors[i] for i in inputs],
            "outputs": [tensors[i] for i in outputs],
            "operator_count": len(operators),
            "operator_counts": dict(sorted(Counter(o["name"] for o in operators).items())),
            "operator_version_counts": dict(sorted(Counter(f'{o["name"]}:v{o["version"]}' for o in operators).items())),
            "tensor_type_counts": dict(sorted(Counter(t["dtype"] for t in tensors).items())),
            "tensors_with_quantization_scales": sum(t["quant_scale_count"] > 0 for t in tensors),
            "sparse_tensor_count": sum(t["has_sparsity"] for t in tensors),
            "nonconstant_logical_bytes_sum_not_peak": sum(t["logical_bytes"] for t in runtime),
            "largest_intermediate_logical_bytes": max((t["logical_bytes"] for t in intermediate), default=0),
            "operators": operators, "tensors": tensors,
        })
    return {"sha256": hashlib.sha256(data).hexdigest(), "bytes": len(data),
            "schema_version": model.Version(),
            "signature_definition_count": model.SignatureDefsLength(),
            "subgraphs": graphs}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("assets", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    bundles = []
    for variant in ("lite", "full", "heavy"):
        path = args.assets / f"pose_landmarker_{variant}.task"
        with zipfile.ZipFile(path) as bundle:
            bundles.append({"variant": variant, "bundle": path.name,
                            "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                            "models": {name: inspect_model(bundle.read(name))
                                       for name in bundle.namelist() if name.endswith(".tflite")}})
    result = {"method": "Static flatbuffer inspection; allocation sums are not peak or arena memory; hardware support unmeasured", "bundles": bundles}
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    for bundle in bundles:
        for name, model in bundle["models"].items():
            graph = model["subgraphs"][0]
            print(bundle["variant"], name, model["bytes"], model["sha256"])
            print("  inputs", [(t["shape"], t["dtype"]) for t in graph["inputs"]])
            print("  outputs", [(t["shape"], t["dtype"]) for t in graph["outputs"]])
            print("  operators", graph["operator_counts"])
            print("  tensor types", graph["tensor_type_counts"], "quantized tensors", graph["tensors_with_quantization_scales"])
            print("  logical runtime bytes (NOT peak)", graph["nonconstant_logical_bytes_sum_not_peak"], "largest intermediate", graph["largest_intermediate_logical_bytes"])


if __name__ == "__main__":
    main()
