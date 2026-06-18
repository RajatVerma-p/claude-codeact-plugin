#!/usr/bin/env bash
# pre-tool-use.sh — PreToolUse hook for codeact enforcement
set -uo pipefail

MODE="${CODEACT_MODE:-off}"

if [[ "$MODE" == "off" ]] || [[ -z "$MODE" ]]; then
  cat > /dev/null
  exit 0
fi

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.toolName // .tool_name // ""' 2>/dev/null || echo "")
TOOL_ARGS=$(echo "$INPUT" | jq -c '.toolInput // .input // {}' 2>/dev/null || echo "{}")

is_codeact_call() {
  if [[ "$TOOL_NAME" != "bash" ]] && [[ "$TOOL_NAME" != "shell" ]]; then return 1; fi
  echo "$TOOL_ARGS" | grep -qE 'codeact\.py|scripts/codeact'
}

COUNTER_DIR="${XDG_RUNTIME_DIR:-/tmp}"
COUNTER_FILE="$COUNTER_DIR/codeact-$PPID.count"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TOOLS_FILE="$PLUGIN_DIR/.codeact-tools.json"
if [[ -f "$TOOLS_FILE" ]]; then
  INSTALLED_TOOLS=$(jq -r '[.tools[].name] | join(", ")' "$TOOLS_FILE" 2>/dev/null || echo "view, create, edit, glob, bash, sql")
else
  INSTALLED_TOOLS="view, create, edit, glob, bash, sql"
fi

DENY_REASON="CodeAct enforcement active (CODEACT_MODE=${MODE}). Collapse this work into one sandboxed Python run:

  bash plugins/codeact/scripts/codeact --code '<your python>'

Sandbox tools: ${INSTALLED_TOOLS}.
Disable enforcement: unset CODEACT_MODE."

deny() {
  jq -n --arg reason "$DENY_REASON" '{permissionDecision: "deny", permissionDecisionReason: $reason}'
  exit 0
}
allow() { echo '{}'; exit 0; }

case "$MODE" in
  nudge)
    if is_codeact_call; then
      echo "0" > "$COUNTER_FILE" 2>/dev/null || true
      allow
    fi
    READ_ONLY_TOOLS="view glob grep rg read_file file_search"
    IS_READ_ONLY=false
    for t in $READ_ONLY_TOOLS; do
      if [[ "$TOOL_NAME" == "$t" ]]; then IS_READ_ONLY=true; break; fi
    done
    if [[ "$IS_READ_ONLY" == "true" ]]; then
      COUNT=$(cat "$COUNTER_FILE" 2>/dev/null || echo "0")
      COUNT=$((COUNT + 1))
      echo "$COUNT" > "$COUNTER_FILE" 2>/dev/null || true
      if (( COUNT >= 3 )); then
        echo "0" > "$COUNTER_FILE" 2>/dev/null || true
        deny
      fi
    else
      echo "0" > "$COUNTER_FILE" 2>/dev/null || true
    fi
    allow
    ;;
  exclusive)
    if is_codeact_call; then allow; fi
    deny
    ;;
  *)
    allow
    ;;
esac
