#!/usr/bin/env bash
set -euo pipefail
SKILL_DIR="$(cd "$(dirname "$0")" && pwd)"
exec bash "$SKILL_DIR/../../scripts/install-instructions.sh" --backend hyperlight "$@"
