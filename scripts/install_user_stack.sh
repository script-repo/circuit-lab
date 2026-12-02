#!/usr/bin/env bash
# Circuit Lab: user-level EDA helper stack. Dry-run by default; pass --apply to install.
# Installs under $CIRCUIT_LAB (default ~/circuit-lab). No sudo. Nothing listens on a network port.
#   - tscircuit (tsci CLI) and kicad-copilot-mcp via npm (--ignore-scripts, no curl|sh)
#   - Python venv with sexpdata, kicad-skip, pyyaml, numpy via uv
# System packages (kicad-cli, ngspice) are NOT installed here; ask your host admin.
set -euo pipefail

ROOT="${CIRCUIT_LAB:-$HOME/circuit-lab}"
APPLY=0
for a in "$@"; do
  case "$a" in
    --apply) APPLY=1 ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "unknown option: $a" >&2; exit 2 ;;
  esac
done

run() { if [ "$APPLY" = 1 ]; then echo "+ $*"; "$@"; else echo "[dry-run] $*"; fi; }

echo "Circuit Lab user stack -> $ROOT ($([ "$APPLY" = 1 ] && echo APPLY || echo dry-run))"
for t in node npm uv; do
  if command -v "$t" >/dev/null 2>&1; then echo "found $t: $(command -v "$t")"; else echo "MISSING required tool: $t (install it user-level first)" >&2; MISSING=1; fi
done
command -v bun >/dev/null 2>&1 && echo "found bun: $(command -v bun)" || echo "note: tsci's launcher uses bun; install bun user-level (see https://bun.sh) before using tsci"
if [ "${MISSING:-0}" = 1 ] && [ "$APPLY" = 1 ]; then exit 1; fi

run mkdir -p "$ROOT/node" "$ROOT/logs" "$ROOT/bin"
if [ "$APPLY" = 1 ]; then
  [ -f "$ROOT/node/package.json" ] || (cd "$ROOT/node" && npm init -y >/dev/null)
fi
run npm --prefix "$ROOT/node" install --ignore-scripts --no-audit --no-fund tscircuit kicad-copilot-mcp
run uv venv "$ROOT/.venv"
run uv pip install --python "$ROOT/.venv/bin/python" sexpdata kicad-skip pyyaml numpy

if [ "$APPLY" = 1 ]; then
  cat > "$ROOT/bin/env.sh" <<ENVEOF
# source this to put tsci and the venv on PATH
export CIRCUIT_LAB="$ROOT"
export PATH="\$CIRCUIT_LAB/node/node_modules/.bin:\$CIRCUIT_LAB/.venv/bin:\$HOME/.bun/bin:\$PATH"
ENVEOF
  echo "wrote $ROOT/bin/env.sh"
else
  echo "[dry-run] would write $ROOT/bin/env.sh"
  echo "Re-run with --apply to install."
fi
