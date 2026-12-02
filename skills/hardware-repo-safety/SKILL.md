---
name: hardware-repo-safety
description: Use before installing, running, or adapting any third-party EDA repository, KiCad plugin, MCP server, or agent skill pack to audit license, hooks, install scripts, and network/bind safety.
---

# Hardware & EDA Repo Safety Vetting

Use this skill before installing, running, or adapting any third-party EDA repository, KiCad plugin, MCP server, or skill pack.

## 1. Clone Safely (Read-Only First)
Never pipe remote scripts directly into a shell (`curl | sh`, `irm | iex`). Clone read-only with git hooks disabled first:
```bash
git clone --depth 1 -c core.hooksPath=/dev/null <repo-url> <dir>
```

## 2. License Check (Before Adapting)
Inspect `LICENSE` / `COPYING` before reusing or adapting any text or code:
- **MIT / Apache-2.0 / BSD / ISC:** Safe to adapt with proper attribution.
- **GPL / AGPL:** Do not copy code into permissively licensed repos or skills; run as external standalone tools only if appropriate.
- **PolyForm Strict / non-commercial / source-available / missing license:** Do **not** copy, adapt, or derive skills/code from it.

## 3. Supply-Chain & Prompt-Injection Inspection
Before executing anything or enabling an MCP/plugin, inspect:
- **Agent config & hooks:** Check `.claude/`, `.cursor/`, `.mcp.json`, `hooks/`, `CLAUDE.md`, `AGENTS.md`, and `SKILL.md` for hidden shell commands, prompt injection, auto-downloaders, or unexpected tool permissions.
- **Install & build scripts:** Inspect `package.json` (`preinstall`/`postinstall`), `pyproject.toml`, `Makefile`, `setup.py`, and shell scripts for obfuscated commands, credential/env harvesting, or `curl | sh`.
- **Network & bind hygiene:** Check for silent update pings or telemetry (disable via env flags where supported) and verify any local MCP/viewer server binds to **`127.0.0.1` only**, never `0.0.0.0`.
- **Prebuilt binaries:** Avoid running unsigned third-party binaries from random repos; prefer official upstream packages or building from audited source in a user-level isolated venv/prefix.

## 4. Document Findings
Record a short vetting summary (repo URL, commit/tag, license, network/hook notes, verdict: adopt / runtime-only / reject) before installing or recommending the tool.
