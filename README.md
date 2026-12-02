# Circuit Lab

A Grok Bot agent persona plus a six-skill pack for hardware and electronic circuit design. It runs on any Linux host with user-level, open-source, mostly headless EDA tools. It plans, verifies, simulates, lays out and prepares boards for fabrication, but it never places an order for you.

## What it does

- Turns an idea into a units-first requirements brief, block diagram, power tree and an active-lifecycle BOM.
- Captures and reviews schematics (ERC), and simulates analog and power sub-circuits with `ngspice`.
- Drives KiCad headlessly (`kicad-cli`, `kicad-copilot` MCP) and code-first boards with `tscircuit`, with routing and autorouting hygiene.
- Prepares DFM checks, Gerbers/drill, BOM and pick-and-place files with fab rotation corrections, and a quote-only release package.
- Plans debug headers, test points and a safe power-on smoke test and firmware bring-up.
- Vets third-party EDA repos, plugins and MCP servers before anything is installed.

It flags AC mains, high-voltage, safety-critical and lithium charging designs for qualified human review. It never orders boards or parts without your explicit per-order approval.

## Use it with Grok Bot

1. Create a new Grok Bot agent named **Circuit Lab** and paste the persona from [`AGENT.md`](AGENT.md).
2. Save each folder in [`skills/`](skills) as a Grok Bot skill (each contains a `SKILL.md`).
3. Set up the tool stack (below), then ask for a board.
4. Install `kicad-cli` and `ngspice` with your package manager (needs admin rights on most systems). The scripts here don't install system packages.

## The six skills

| Skill | Use it to |
|---|---|
| [`hardware-architecture-and-sourcing`](skills/hardware-architecture-and-sourcing/SKILL.md) | Define requirements, block architecture, power tree, active-lifecycle BOM, cost and compliance roadmap |
| [`schematic-and-spice-verification`](skills/schematic-and-spice-verification/SKILL.md) | Design schematics, power and battery circuits, run ERC, simulate with ngspice |
| [`pcb-layout-and-kicad-headless`](skills/pcb-layout-and-kicad-headless/SKILL.md) | Stackup, placement, routing, headless KiCad CLI/MCP, tscircuit, autorouting review |
| [`dfm-and-fab-release`](skills/dfm-and-fab-release/SKILL.md) | ERC/DRC gates, red-team review, Gerbers/BOM/CPL, quote-only ordering approval |
| [`firmware-and-board-bringup`](skills/firmware-and-board-bringup/SKILL.md) | Debug headers, test points, power-on smoke test, incremental firmware bring-up |
| [`hardware-repo-safety`](skills/hardware-repo-safety/SKILL.md) | Audit third-party EDA repos, KiCad plugins, MCP servers and skill packs |

## Quickstart

```bash
git clone https://github.com/script-repo/circuit-lab
cd circuit-lab
chmod +x scripts/*.sh

scripts/install_user_stack.sh            # dry run: prints what it would do
scripts/install_user_stack.sh --apply    # installs under ~/circuit-lab (set CIRCUIT_LAB to change)
scripts/check_stack.sh                   # reports tsci, venv helpers, kicad-cli, ngspice, java, bun
source ~/circuit-lab/bin/env.sh          # puts tsci and the venv on PATH
```

The install script is user-level only. It uses no sudo, no `curl | sh`, and starts no servers. It runs `npm install --ignore-scripts` for `tscircuit` and `kicad-copilot-mcp`, and creates a `uv` virtualenv with `sexpdata`, `kicad-skip`, `pyyaml` and `numpy`. It needs `node`, `npm` and `uv`. The `tsci` launcher also expects `bun`. Any MCP server you wire up should use stdio or bind to `127.0.0.1` only.

## Credits and references

Ideas, process shapes and tool choices come from the open-source projects below, found through a post by [@HoodieFade_](https://x.com/HoodieFade_/status/2127857221048434820). Code is not copied unless noted. Respect each project's own license (GPL and AGPL projects are used as reference or runtime tools only).

| Project | License |
|---|---|
| [ctresb/hardware-design-toolkit](https://github.com/ctresb/hardware-design-toolkit) | MIT |
| [virajrungta/viaduct](https://github.com/virajrungta/viaduct) | MIT |
| [claynicholson/copper-kicad-mcp](https://github.com/claynicholson/copper-kicad-mcp) | MIT |
| [meraworks/lamina](https://github.com/meraworks/lamina) | MIT or Apache-2.0 |
| [Copperpour/Copperpour](https://github.com/Copperpour/Copperpour) | AGPL-3.0 |
| [biosshot/kicad-copilot](https://github.com/biosshot/kicad-copilot) | MIT |
| [AvatarSD/KiSkill](https://github.com/AvatarSD/KiSkill) | MIT |
| [Novin3dp/claude-KiCad-pcb-designer-skill](https://github.com/Novin3dp/claude-KiCad-pcb-designer-skill) | MIT |
| [Keitark/pcba-design-skills](https://github.com/Keitark/pcba-design-skills) | MIT (assets CC BY-SA 4.0) |
| [SPREsxm/claude-pcb-designer](https://github.com/SPREsxm/claude-pcb-designer) | MIT |
| [antares-io-C/ltspice-llm](https://github.com/antares-io-C/ltspice-llm) | GPL-3.0 |
| [YutingXu/waffle-eda](https://github.com/YutingXu/waffle-eda) | MIT |
| [cherryblossomhq/pcb-editor](https://github.com/cherryblossomhq/pcb-editor) | AGPL-3.0 |
| [tscircuit/tscircuit](https://github.com/tscircuit/tscircuit) | MIT |
| [freerouting/freerouting](https://github.com/freerouting/freerouting) | GPL-3.0 |
| [Bouni/kicad-jlcpcb-tools](https://github.com/Bouni/kicad-jlcpcb-tools) | MIT |
| [msitarzewski/agency-agents](https://github.com/msitarzewski/agency-agents) | MIT (persona patterns) |

## Safety

Designs are aids, not certifications. Prices and stock are snapshots. Have a qualified person review anything that involves mains power, high voltage, lithium cells or safety-critical use.

## License

[MIT](LICENSE)
