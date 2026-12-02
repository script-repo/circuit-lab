---
name: firmware-and-board-bringup
description: Use when planning debug headers/test points for a PCB or writing a safe power-on smoke test and incremental firmware bring-up plan for a new board.
---

# Firmware & Hardware Board Bring-Up

Use this skill when designing debug/bring-up hooks into a board and when writing a safe, step-by-step power-on and firmware bring-up plan for a freshly assembled PCB.

## 1. Design-for-Bring-Up Hooks (Before Layout Freeze)
- **Debug & programming headers:** Always expose standard SWD/JTAG (`SWDIO`, `SWCLK`, `NRST`, `GND`, `VREF`) and a dedicated debug UART (`TX`, `RX`, `GND`) on a keyed or clearly labeled header/Tag-Connect footprint.
- **Test points & isolation:** Add labeled test points on every power rail, GND (near probe locations), reset, clock/enable, and key analog nodes. Consider 0 Ω jumper resistors to isolate power rails from downstream loads during first bring-up.
- **Status indicators:** At least one power-good LED (on a regulated rail) and one user-controllable GPIO LED for fast heartbeat/fault-code confirmation.
- **Boot & recovery:** Expose boot-mode strap/button cleanly so a bricked firmware image can always enter bootloader/DFU mode.

## 2. Safe Power-On Smoke-Test Sequence
Never plug a fresh board straight into an unlimited power supply or laptop USB port:
1. **Visual inspection:** Check under magnification for solder bridges, tombstoned passives, shifted QFNs, and IC/diode/cap orientation against the BOM/CPL.
2. **Cold continuity checks (power OFF):** Measure resistance from every rail (`VIN`, `5V`, `3V3`, `1V8`, `VBAT`) to `GND` and rail-to-rail. Investigate any dead short (<10 Ω on low-current rails) before applying power.
3. **Current-limited power-up:** Use a bench supply set to nominal `VIN` with current limit set just above expected idle draw (e.g., 50–150 mA for a small MCU board). Watch for immediate current-limit trip or hot spots (thermal camera / careful check).
4. **Rail-by-rail verification:** Measure each regulator output voltage, tolerance, and ripple with a multimeter/scope before enabling downstream loads or connecting a debugger.
5. **High-voltage / Li-ion caution:** For mains or battery-pack designs, require qualified human review, isolation transformer / proper safety gear, and verified protection thresholds before connecting live cells or mains.

## 3. Incremental Firmware Bring-Up Order
Bring up peripherals one subsystem at a time, recording pass/fail evidence:
1. **Debugger attach & flash:** Confirm SWD/JTAG IDCODE, flash minimal blinky, verify system clock frequency (HSE/PLL vs HSI).
2. **Debug UART / RTT log:** Print chip ID, reset cause, and firmware build hash.
3. **Bus scan:** Probe I2C/SPI devices (read WHO_AM_I / JEDEC ID registers) and log detected addresses.
4. **Analog & actuators:** Verify ADC reference/readings against known voltages; test PWM/drivers at low duty cycle first.
5. **Comms & stress:** Bring up USB/CAN/Ethernet/RF last, then run a thermal and idle/load current log against the original power budget.
