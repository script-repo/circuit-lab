---
name: pcb-layout-and-kicad-headless
description: Use when doing PCB stackup, placement, analog/high-speed/RF routing, headless KiCad CLI/MCP operations, tscircuit code-first layouts, or autorouting review.
---

# PCB Layout, High-Speed/RF Rules & Headless KiCad Ops

Use this skill when laying out PCBs, running headless KiCad CLI/MCP or code-first (`tscircuit`) workflows, and reviewing analog, power, high-speed, or RF boards.

## 1. Stackup & Design Rules First
- Choose layer count to fit routing density and return-path integrity:
  - **2-layer:** Low-speed MCU/hobby boards; keep bottom layer as continuous GND pour as possible.
  - **4-layer (default for USB/SPI/RF/mixed-signal):** `Sig+Pwr / Solid GND / Solid Pwr-or-GND / Sig+Pwr` with tight dielectric between L1–L2 for controlled impedance and low-EMI return paths.
- Load the target fab's actual DRC rules before routing (min trace/space, min drill/annular ring, solder mask bridge, silkscreen clearance, copper-to-edge clearance).

## 2. Placement & Routing Craft
- **Placement order:** Fixed mechanicals & connectors -> power input/regulators -> MCU & crystal -> high-speed/RF -> analog -> passives/decoupling.
- **Decoupling & loops:** Place decoupling caps right at IC power pins with short, wide traces and immediate vias to the GND plane. Minimize switching-regulator hot loops (VIN cap -> switch -> diode/sync FET -> GND).
- **Analog & mixed-signal:** Partition analog and digital sections by placement rather than splitting the ground plane blindly; route sensitive analog traces away from switching nodes and clocks.
- **High-speed & differential pairs:** Length-match differential pairs (USB D+/D-, Ethernet, MIPI, DDR) within spec, route over a solid reference plane (never cross a plane split), add stitching vias near layer transitions, and respect controlled-impedance trace widths/spacing.
- **RF & antennas:** Follow the module/chip-antenna datasheet keep-out zone strictly (no copper/ground pour under antenna area), use a 50 Ω microstrip/CPWG feed, and add a pi-matching network footprint near the antenna feed.
- **Thermal & current:** Size power traces per IPC-2152 (or polygon pours), add thermal-relief vias under QFN/DFN exposed pads (tented/plugged per fab spec), and stitch ground planes around board perimeter and high-current returns.

## 3. Headless EDA & Code-First Workflows
- **KiCad CLI (`kicad-cli`):** Use for reproducible, scriptable checks and exports:
  - `kicad-cli sch erc --exit-code-violations ...`
  - `kicad-cli pcb drc --exit-code-violations ...`
  - `kicad-cli pcb export gerbers|drill|pos|step|svg ...`
- **File-based KiCad MCP / scripts (e.g., `kicad-copilot`, `lamina`, Python S-expr tools):** Prefer read/inspect first, keep every board revision under git, and run `kicad-cli pcb drc` after every automated edit.
- **Code-first (`tscircuit` / `tsci`):** Great for parametric, version-controlled, reusable modules and quick prototype boards; export to KiCad/Gerbers when handing off for fab review.
- **Autorouting (`freerouting`):** Route critical nets (power, clocks, differential pairs, RF, analog) manually/explicitly first; use CLI autorouting (`java -jar freerouting.jar -de board.dsn -do board.ses`) only on remaining digital glue nets, never expose its API server, and re-run DRC + visual inspection afterward.

## 4. Mechanical Handoff
Export board outline, mounting-hole coordinates, connector faces, maximum component Z-heights, and a 3D `STEP` model whenever handing off to an enclosure or 3D-printing workflow.
