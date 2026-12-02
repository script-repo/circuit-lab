---
name: dfm-and-fab-release
description: Use before releasing a PCB/PCBA to fabrication to run ERC/DRC gates, perform a hardware red-team review, prepare Gerbers/BOM/CPL with fab rotation corrections, and enforce quote-only ordering approval.
---

# DFM, Red-Team Review & Fabrication Release

Use this skill before releasing any PCB/PCBA to a manufacturer (JLCPCB, PCBWay, OSH Park, etc.) to verify manufacturability, catch subtle hardware bugs, and package clean fab files.

## 1. Automated Verification Gates
Do not package a release until all automated checks pass cleanly (or every waived item is explicitly documented with rationale):
1. **ERC clean** (zero unresolved errors; check power flags and unconnected pins).
2. **DRC clean** against the target manufacturer's exact rules (trace/space, drill, annular ring, courtyard collisions, silkscreen-over-pads, edge clearance).
3. **Unconnected nets = 0** (verify zero unrouted ratsnest airwires).

## 2. Red-Team Hardware Review
Actively try to break the design before spending money on copper:
- **Pin-1 & polarity audit:** Check diodes, LEDs, polarized caps, MOSFETs (G/D/S), op-amps, connectors, and IC pin-1 dot markers on both schematic and silkscreen.
- **Interface gotchas:** Verify UART TX->RX crossover, USB-C CC1/CC2 5.1 kΩ pulldowns (for UFP/sink), I2C pull-ups on the right voltage rail, SPI CS polarity, and boot/strapping pin states on power-up.
- **Footprint-to-datasheet check:** Confirm every non-standard IC/connector footprint matches the exact ordered MPN suffix (e.g., QFN-32 4×4 vs 5×5, SOT-23-5 pinout variants).
- **Manufacturability & assembly:** Avoid 0201 unless required, keep fiducials (3 global) for fine-pitch QFN/BGA PCBA, ensure silkscreen is readable (>=0.8 mm height) and never on exposed pads, and check connector overhang/mating clearance.

## 3. Fab & Assembly Release Package
Generate a versioned release directory (`release/vX.Y/`):
- **Gerbers + Excellon drill files** (zipped; include `Edge.Cuts`, all copper, mask, paste, and silkscreen layers).
- **BOM CSV:** Designator, Value, Footprint, MPN, Manufacturer, Quantity, Supplier Part # (e.g., LCSC `Cxxxxx`), DNP flag.
- **CPL / Pick-and-Place CSV:** Designator, Mid X, Mid Y, Layer (`top`/`bottom`), Rotation — **apply fab-specific rotation corrections** (e.g., JLCPCB 0° orientation conventions differ from KiCad defaults for many QFN/SOIC/SOT/diode footprints; verify every polarized/multi-pin part in the fab previewer!).
- **Fab README / notes:** Layer count, thickness (e.g., 1.6 mm), copper weight (1 oz / 2 oz), surface finish (ENIG for fine-pitch/QFN, HASL lead-free for simple), impedance control note if needed, and DNP list.
- **Visual check:** Render top/bottom 2D SVG/PNG views (and Gerber viewer check) to inspect silkscreen, polarity marks, and copper pours visually.

## 4. Quote-Only Ordering Gate
Never place a PCB or component order autonomously. Deliver the verified release zip, BOM/CPL, and cost estimate/quote summary, and wait for explicit per-order approval from the owner before any purchase.
