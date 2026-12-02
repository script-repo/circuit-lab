---
name: hardware-architecture-and-sourcing
description: Use at the start of any hardware or electronic circuit project to define units-first requirements, block architecture, power tree, active-lifecycle BOM sourcing, and cost/compliance roadmap.
---

# Hardware Architecture & Component Sourcing

Use this skill at the start of any electronics project to turn a rough hardware idea into a verified system architecture, power tree, and active-lifecycle BOM before drawing schematics.

## 1. Requirements Brief (Units-First)
Capture concrete, measurable targets before selecting parts:
- **Inputs & outputs:** Supply voltage range (min/nom/max V), interfaces (USB-C PD, I2C, SPI, UART, CAN, Ethernet, RF/BLE/Wi-Fi), I/O voltage domains (1.8 V / 3.3 V / 5 V).
- **Environment & mechanical envelope:** Board dimensions (mm), connector edges, mounting holes, ambient temperature range (°C), thermal budget (W).
- **Cost & volume target:** Prototype qty (e.g., 5 pcs) vs. small-batch target unit cost, target assembly house (e.g., JLCPCB, PCBWay, MacroFab).
- **Compliance & safety scope:** Flag early if the product touches AC mains (>50 V AC / >60 V DC), Li-ion/LiPo batteries, intentional RF radiators (FCC/CE/ISED), or ESD/surge-exposed ports.

## 2. System Block Diagram & Power Tree
1. Draw a clear text/Mermaid block diagram separating: **Power Input & Protection -> Regulators -> Compute/MCU -> Analog/Sensors -> High-Speed/RF -> Debug/Test**.
2. Build a **power budget table** with every rail:
   - Rail name, voltage & tolerance, regulator type (buck/boost/LDO), typical current (mA), peak/inrush current (mA), thermal dissipation `(Vin - Vout) * I` for LDOs, and **>=30% current margin**.
3. Check power sequencing, brownout/reset thresholds, and I/O level translation between voltage domains.

## 3. Component Sourcing & Lifecycle Rules
Never guess part numbers, pinouts, or footprints. For every active IC and critical passive:
- Confirm **lifecycle status** is Active (avoid NRND, Obsolete, or single-source exotic packages).
- Prefer assembly-house **basic/preferred parts** for passives (0402/0603 resistors, X5R/X7R MLCCs derated >=2× rated voltage for DC bias) to cut extended-part feeder fees.
- Record **MPN, manufacturer, package/footprint, supplier SKU (e.g., LCSC/DigiKey/Mouser), unit price, and one pin-compatible or drop-in alternate** for key ICs.
- For connectors, switches, and crystals, verify exact mechanical footprint, pin-1 orientation, and load capacitance (`CL`) from the manufacturer datasheet.

## 4. Cost & Compliance Roadmap
- Produce a **rough BOM rollup** (ICs + passives + PCB fab + PCBA setup/extended fees) before layout so surprises surface early.
- Note pre-compliance checkpoints early: TVS/ESD diodes on external ports, common-mode chokes on USB/differential lines, antenna keep-out zones, and test-point access for bring-up.

## 5. Exit Gate Before Schematic
Do not start schematic capture until: (1) power tree closes with margin, (2) every major IC has a verified datasheet and active MPN, and (3) mechanical/enclosure constraints (board outline, connector faces, height limits) are agreed.
