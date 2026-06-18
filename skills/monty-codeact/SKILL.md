---
description: |
  CodeAct via Monty. Use when looping over many files (8+), cross-referencing
  results from multiple sources, aggregating data across directories, or
  chaining 5+ dependent tool calls. Collapses N round-trips into one sandboxed
  Python run via scripts/codeact.py. NOT beneficial for <5 files or simple
  grep-then-view — direct tool calls have less overhead at small scale.
  ESPECIALLY valuable when MCP servers are loaded — fewer turns means the
  MCP tool catalog context is replayed fewer times.
  Run `scripts/codeact.py --discover` to see available sandbox tools.
  Sub-microsecond startup.
  Trigger: "codeact", "chain tools", "sandbox", "batch", "for each",
  "monty codeact", "monty sandbox", "run in monty", "pydantic monty".
name: monty-codeact
---
# Monty CodeAct

Collapse multi-step tool chains into a single sandboxed Python execution using
[Pydantic Monty](https://github.com/pydantic/monty) — a minimal, secure Python
interpreter written in Rust with sub-microsecond startup.

## Syntax

Tools are called as regular Python functions with keyword arguments:

```python
content = view(path="src/main.py")
files = glob(pattern="**/*.py")
hits = grep(pattern="TODO", paths="src")
result = bash(command="git log --oneline -5")
edit(path="config.json", old_str='"debug": false', new_str='"debug": true')
```

## Discover tools

```bash
python3 scripts/codeact.py --discover       # JSON manifest
python3 scripts/codeact.py --instructions   # LLM-ready reference
```

## Execute

```bash
uv run --with pydantic-monty python3 scripts/codeact.py --auto --workspace . --code '...'
```

## Monty limitations

- **No classes, no match statements**
- **No f-string format specs** — `f"{x:<10}"` fails; use manual padding
- **No `str.format()`**
- **No `os.path`, no `os.walk`** — use `glob()` and `view()`
- **Supported stdlib:** json, re, datetime, sys, os.environ only

**Return types:**
- `glob(pattern=...)` → **list of strings**
- `view(path=...)` → **string**
- `bash(command=...)` → **dict** with stdout/stderr/returncode
- `mcp_call(server=..., tool=..., ...)` → **string**

## Prerequisites

- Python 3.10+
- `uv` (recommended) or `pip install pydantic-monty`

## References

- [references/tool-patterns.md](references/tool-patterns.md)
