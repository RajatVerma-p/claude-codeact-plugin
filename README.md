# claude-codeact-plugin

A [Claude Code](https://claude.ai/code) plugin that collapses multi-step tool
chains into a single sandboxed Python execution. Instead of N individual tool
calls (model → tool → model → tool …), the agent writes one Python program that
chains all the tools together and runs it in a single turn.

Adapted from [jsturtevant/copilot-codeact-plugin](https://github.com/jsturtevant/copilot-codeact-plugin).
See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for attribution.

## Why CodeAct?

Fewer turns means the conversation context — system prompt, tool definitions,
prior messages — is replayed fewer times. With MCP servers loaded, the savings
compound: each server's tool catalog adds to that context overhead.

| Task | Turns | Input Tokens | Savings |
|------|:-----:|:------------:|:-------:|
| Test coverage + 4 MCP servers | 6 → 2 | 335K → 103K | **69%** |
| Full project function index | 4 → 2 | 130K → 57K | **57%** |
| Docstring coverage | 3 → 2 | 86K → 56K | **49%** |

## Installation

Add to your `~/.claude/settings.json`:

```jsonc
{
  "extraKnownMarketplaces": {
    "codeact-rajatverma-p": {
      "source": {
        "source": "github",
        "repo": "RajatVerma-p/claude-codeact-plugin"
      }
    }
  },
  "enabledPlugins": {
    "codeact@codeact-rajatverma-p": true
  }
}
```

Then run `/codeact-install` in Claude Code to detect your backend and generate
the instructions file. Restart your Claude Code session to load it.

## Backends

| Backend | Startup | Python support | Requires |
|---------|:-------:|:---------------|:---------|
| **monty** | ~1ms | Subset (no classes, no match) | Python 3.10+ |
| **hyperlight** | ~680ms | Full 3.10–3.13 | Python 3.10–3.13, `/dev/kvm` or `/dev/mshv` on Linux |

Auto-detection picks hyperlight on Linux with KVM, monty everywhere else. To
force a backend, run `/codeact-install-monty` or `/codeact-install-hyperlight`.

## Usage

Once installed, use the `monty-codeact` or `hyperlight-codeact` skill for tasks
that read 8+ files or chain 5+ tool calls. The skill writes one Python program
that does all the work in a single sandboxed run.

```python
# Example: find all TODO comments across a project
for f in glob(pattern="**/*.py", paths="src"):
    try:
        content = view(path=f)
    except Exception:
        continue
    todos = [l for l in content.split("\n") if "TODO" in l]
    if todos:
        print(f + ": " + str(len(todos)) + " TODOs")
```

## License

MIT — see [LICENSE](LICENSE). Adapted from jsturtevant/copilot-codeact-plugin.
