# Tool Patterns & Chaining Reference

## CLI Tool Mapping

| Copilot CLI | Sandbox call_tool() | Host implementation |
|---|---|---|
| `view` | `call_tool('view', path=...)` | `Path.read_text()` |
| `create` | `call_tool('create', path=..., file_text=...)` | `Path.write_text()` (fails if exists) |
| `edit` | `call_tool('edit', path=..., old_str=..., new_str=...)` | String replace (exactly 1 match) |
| `glob` | `call_tool('glob', pattern=..., paths=...)` | `Path.glob()` |
| `grep` | `call_tool('grep', pattern=..., paths=..., glob=...)` | `rg` subprocess |
| `bash` | `call_tool('bash', command=..., timeout=...)` | `subprocess.run(shell=True)` |
| `sql` | `call_tool('sql', query=..., db_path=...)` | `sqlite3` module |
| `web_fetch` | `call_tool('web_fetch', url=..., method=...)` | `curl` subprocess |
| `github_api` | `call_tool('github_api', endpoint=..., method=..., body=...)` | `gh api` subprocess |

## Return types

- `call_tool('glob', ...)` → `list[str]`
- `call_tool('view', ...)` → `str`
- `call_tool('bash', ...)` → `dict` with stdout/stderr/returncode
- `call_tool('mcp_call', ...)` → `str`

## Chaining Pattern

```python
for f in call_tool('glob', pattern='**/*.py', paths='src'):
    try:
        content = call_tool('view', path=f)
    except Exception:
        continue
    lines = content.splitlines()
    todos = [l for l in lines if 'TODO' in l]
    if todos:
        print(f"{f}: {len(todos)} TODOs")
```
