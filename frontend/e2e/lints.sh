#!/bin/bash
# lints.sh <url> <outdir>: optional external UI/contrast report hooks.
# Report only, never gating; unset hooks are skipped cleanly.
set -u
U=$1; G=$2; mkdir -p "$G"
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
export LIBGL_ALWAYS_SOFTWARE=1 VK_ICD_FILENAMES=/dev/null
export CHROME_PATH=${E2E_CHROME:-$HOME/.cache/ms-playwright/chromium-1234/chrome-linux64/chrome}
have() { [ -n "${1:-}" ] && [ -e "$1" ] || { echo "SKIP $2: not configured"; return 1; }; }
cd "$G"
cp "$ROOT/assets/index.html" "$G/index.html"
have "${UI_SOURCE_LINT:-}" ui-source-lint && timeout 120 node "$UI_SOURCE_LINT" "$ROOT/frontend/src/App.tsx" --json > "$G/lint.json" 2>&1
have "${UI_RENDER_INSPECT:-}" ui-render-inspect && timeout 300 node "$UI_RENDER_INSPECT" "$U" --out "$G/inspect" --json > "$G/inspect.json" 2>/dev/null
have "${UI_RENDER_LINT:-}" ui-render-lint && timeout 300 node "$UI_RENDER_LINT" "$G/index.html" --url "$U" --scope app --json > "$G/slop.json" 2>/dev/null
