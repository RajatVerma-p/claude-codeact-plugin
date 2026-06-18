# Tool Patterns & Chaining Reference (Monty)

## Key difference from Hyperlight

Monty calls tools as **regular Python functions** — no `call_tool()` wrapper.

## CLI Tool Mapping

| Copilot CLI | Monty function |
|---|---|
| `view` | `view(path=...)` |
| `create` | `create(path=..., file_text=...)` |
| `edit` | `edit(path=..., old_str=..., new_str=...)` |
| `glob` | `glob(pattern=..., paths=...)` |
| `grep` | `grep(pattern=..., paths=..., glob=...)` |
| `bash` | `bash(command=..., timeout=...)` |
| `sql` | `sql(query=..., db_path=...)` |
| `github_api` | `github_api(endpoint=..., method=..., body=...)` |

## Chaining Pattern

```python
for f in glob(pattern="**/*.py", paths="src"):
    try:
        content = view(path=f)
    except Exception as e:
        print(f + ": ERROR - " + str(e))
        continue
    lines = content.split(chr(10))
    todos = [l for l in lines if "TODO" in l]
    if todos:
        print(f + ": " + str(len(todos)) + " TODOs")
```

## Monty limitations

- No classes, no match/case
- No f-string format specs
- No str.format()
- No os.path, no os.walk — use glob() and view()
- Supported stdlib: json, re, datetime, sys, os.environ
