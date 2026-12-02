#!/usr/bin/env bash
# Circuit Lab: report versions of the user-level stack and system EDA tools. Read-only.
ROOT="${CIRCUIT_LAB:-$HOME/circuit-lab}"
export PATH="$ROOT/node/node_modules/.bin:$ROOT/.venv/bin:$HOME/.bun/bin:$PATH"
rc=0
row() { printf '%-18s %s\n' "$1" "$2"; }

if command -v tsci >/dev/null 2>&1; then row tsci "$(tsci --version 2>&1 | tail -1)"; else row tsci "MISSING"; rc=1; fi
if [ -x "$ROOT/node/node_modules/.bin/kicad-copilot-mcp" ]; then row kicad-copilot-mcp "installed ($(node -p "require('$ROOT/node/node_modules/kicad-copilot-mcp/package.json').version" 2>/dev/null))"; else row kicad-copilot-mcp "MISSING"; rc=1; fi
if [ -x "$ROOT/.venv/bin/python" ]; then
  "$ROOT/.venv/bin/python" - <<'PY' || rc=1
import importlib.metadata as m
for mod, dist in [("sexpdata","sexpdata"),("skip","kicad-skip"),("yaml","pyyaml"),("numpy","numpy")]:
    try:
        __import__(mod); print(f"{dist:<18} {m.version(dist)}")
    except Exception as e:
        print(f"{dist:<18} MISSING ({e.__class__.__name__})")
PY
else row "python venv" "MISSING"; rc=1; fi
for t in kicad-cli ngspice java bun; do
  if command -v "$t" >/dev/null 2>&1; then
    case "$t" in java) v="$(java -version 2>&1 | head -1)";; *) v="$("$t" --version 2>&1 | head -1)";; esac
    row "$t" "$v"
  else row "$t" "absent"; fi
done
exit $rc
