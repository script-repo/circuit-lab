---
name: schematic-and-spice-verification
description: Use when designing electronic schematics, power and battery circuits, running ERC checks, or simulating analog/power subcircuits headlessly with ngspice.
---

# Schematic Capture, Power Design & SPICE Verification

Use this skill when designing schematics, power/battery circuits, and analog front-ends, and when running headless SPICE (`ngspice`) checks before PCB layout.

## 1. Schematic Hygiene & Review Checklist
- **Hierarchical clarity:** Group into logical sheets/blocks (Power, MCU/Clock, Interfaces, Analog/Sensors, Protection/Connectors). Signal flow left-to-right; higher voltages up, ground down.
- **Pinout & symbol verification:** Cross-check every IC symbol pin number, pin type (input/output/power/passive), exposed thermal pad, and active-low polarity against the real datasheet.
- **Decoupling & biasing:** Place local decoupling caps per datasheet (typically 100 nF per VDD pin + bulk 4.7–10 µF), pull-ups on I2C/reset/open-drain lines, current-limiting resistors on LEDs, and series termination where needed.
- **Explicit nets & no floating inputs:** Name all important nets meaningfully, tie unused CMOS inputs/enable pins per datasheet, and mark intentional no-connects (`NC`) cleanly.
- **ERC gate:** Run Electrical Rules Check (`kicad-cli sch erc` or equivalent) and resolve every error and unexplained warning.

## 2. Power, Battery & Safety Gates
- **Hard safety gate:** Any circuit involving **AC mains (>50 V AC / >60 V DC), high-voltage isolation, medical/life-safety loads, or Li-ion/LiPo charging and pack protection** MUST be explicitly flagged for qualified human/PE review and current-limited bench bring-up before energization.
- **Input protection:** Include reverse-polarity protection (ideal diode / P-MOSFET / Schottky), overcurrent (polyfuse/eFuse), and transient protection (TVS diode) sized for the input rail.
- **Li-ion/LiPo essentials:** Require dedicated charge IC with JEITA/NTC thermal sensing, independent pack protection (OV/UV/OC/SC), and clear separation of battery charging vs. system load (power-path).
- **Thermal & derating:** Derate capacitor voltage (2× for MLCCs), resistor power (<=50% rated), and MOSFET/regulator junction temperature (`Tj < 105 °C` target at max ambient).

## 3. Headless SPICE Verification (`ngspice`)
Simulate critical analog, filter, power-stage, and timing subcircuits before layout:
1. Write a clean, self-contained `.cir` netlist with explicit units (`10k`, `100n`, `3.3`) and realistic parasitics (inductor DCR, cap ESR, source impedance).
2. Run headless batch mode: `ngspice -b circuit.cir -o sim.log`.
3. Verify the right analyses for the block:
   - `.op` — DC operating points, bias currents, regulator feedback divider ratios.
   - `.dc` — transfer curves, comparator thresholds, hysteresis.
   - `.ac` — filter cutoff (`-3 dB`), phase/gain margin, PSRR.
   - `.tran` — startup/inrush, switching ripple, step-load recovery, RC/reset timing.
4. Summarize numeric pass/fail margins (measured vs. target) in the engineering review note—never claim "looks good" without numbers.
