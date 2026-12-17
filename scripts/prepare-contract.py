#!/usr/bin/env python3
"""Writes the copy of the contract OpenAPI Generator reads: scripts/prepare-contract.py <contract.json> <out.json>

Two kinds of schema produce code that does not compile with this generator, so the copy changes them and nothing else:
- a schema of several non-null types ("type": ["string", "integer"]) becomes an empty one-of class: it is widened to a
  value of any type;
- an inline enumeration with a default value gets that default as a plain string where the enum type is expected: the
  default is left out (the server applies it when the value is not sent).
Python 3 standard library only."""
import json
import sys

src, out = sys.argv[1], sys.argv[2]
doc = json.load(open(src, encoding="utf-8"))
changes = []


def walk(node, path):
    if isinstance(node, dict):
        t = node.get("type")
        if isinstance(t, list) and len([x for x in t if x != "null"]) > 1:
            for key in ("type", "items", "format", "minimum", "maximum", "minLength", "maxLength", "pattern"):
                node.pop(key, None)
            changes.append(f"widened {path}")
        if "enum" in node and "default" in node and "/properties/" in path:
            node.pop("default")
            changes.append(f"default left out {path}")
        for k, v in node.items():
            walk(v, f"{path}/{k}")
    elif isinstance(node, list):
        for i, v in enumerate(node):
            walk(v, f"{path}/{i}")


walk(doc, "#")
with open(out, "w", encoding="utf-8") as f:
    json.dump(doc, f, ensure_ascii=False, indent=1)
for c in changes:
    print(c)
print(f"PASS {out}: {len(changes)} schema(s) changed for the generator")
