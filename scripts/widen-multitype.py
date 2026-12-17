#!/usr/bin/env python3
"""Writes the contract with every schema of several non-null types (OpenAPI 3.1 "type": ["string", "integer"]) widened
to a value of any type: scripts/widen-multitype.py <contract.json> <out.json>

OpenAPI Generator makes an empty one-of class of such a schema, which does not compile in this language, so the
generator gets the value as a free-form one (the language's any type) instead. Every other schema is left as it is.
Python 3 standard library only."""
import json
import sys

src, out = sys.argv[1], sys.argv[2]
doc = json.load(open(src, encoding="utf-8"))
widened = []


def walk(node, path):
    if isinstance(node, dict):
        t = node.get("type")
        if isinstance(t, list) and len([x for x in t if x != "null"]) > 1:
            for key in ("type", "items", "format", "minimum", "maximum", "minLength", "maxLength", "pattern"):
                node.pop(key, None)
            widened.append(path)
        for k, v in node.items():
            walk(v, f"{path}/{k}")
    elif isinstance(node, list):
        for i, v in enumerate(node):
            walk(v, f"{path}/{i}")


walk(doc, "#")
with open(out, "w", encoding="utf-8") as f:
    json.dump(doc, f, ensure_ascii=False, indent=1)
for p in widened:
    print(f"widened {p}")
print(f"PASS {out}: {len(widened)} schema(s) of several types widened to any value")
