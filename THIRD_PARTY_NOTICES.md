# Third-Party Notices

## jsturtevant/copilot-codeact-plugin

The following files are adapted from
[jsturtevant/copilot-codeact-plugin](https://github.com/jsturtevant/copilot-codeact-plugin):

- `skills/hyperlight-codeact/scripts/codeact.py`
- `skills/monty-codeact/scripts/codeact.py`
- `scripts/mcp-bridge.py`
- `scripts/install-instructions.sh`
- `scripts/preflight.sh`
- `scripts/detect-backend.sh`
- `scripts/codeact`
- `hooks/pre-tool-use.sh`
- `agents/codeact.agent.md.tmpl`
- `instructions/codeact.instructions.md.tmpl`
- `skills/*/SKILL.md`
- `tests/` (all files)

**License basis:** The upstream repository declares `"license": "MIT"` in
`plugins/codeact/plugin.json`. No separate LICENSE file was present in the
upstream repository at the time of adaptation (June 2026). This adaptation
treats that declaration as an MIT grant and includes full MIT license text in
the `LICENSE` file of this repository.

**Upstream author:** jsturtevant  
**Upstream repository:** https://github.com/jsturtevant/copilot-codeact-plugin  
**Adaptation author:** Rajat Verma  

**Changes from upstream:**
- Repackaged as a Claude Code marketplace plugin (`.claude-plugin/marketplace.json`)
- Removed Copilot-specific scaffolding (PowerShell install scripts, performance test harness)
- Simplified skill install scripts to use `$SKILL_DIR`-relative paths
- Added `tests/unit/` from upstream (unchanged)
