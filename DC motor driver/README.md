# TB6612FNG Dual DC Motor Driver

| Front | Back |
| --- | --- |
| ![Front of the motor driver](exports/pcb-front.png) | ![Back of the motor driver](exports/pcb-back.png) |

## Overview

The TB6612FNG drives two brushed DC motors. The board brings out control signals on J1 and motor outputs and power on J2. The logic supply (VCC) and motor supply (VM) are separate and share GND.

C1 bypasses VCC. C2 and C3 bypass VM. Ground pours on both layers, joined by stitching vias, provide return paths near the driver and capacitors.

## Pinout

| Pin | J1 control | J2 power and motor outputs |
| --- | --- | --- |
| 1 | PWMA | GND |
| 2 | AIN2 | BO1 |
| 3 | AIN1 | BO2 |
| 4 | STBY | AO2 |
| 5 | BIN1 | AO1 |
| 6 | BIN2 | GND |
| 7 | PWMB | VCC |
| 8 | GND | VM |

## Design files

- [KiCad project](DC%20motor%20driver.kicad_pro) / [Editable schematic](DC%20motor%20driver.kicad_sch) / [Editable PCB](DC%20motor%20driver.kicad_pcb)
- [Schematic PDF](exports/schematic.pdf) / [Layout PDF](exports/pcb-layout.pdf) / [BOM](exports/bom.csv)
- [3D model](exports/model.glb) / [3D render](exports/pcb-3d-render.png)
- [Gerber and drill files](exports/gerbers/) / [Fabrication ZIP](exports/gerbers.zip)

## Verification

KiCad 10 reported zero DRC violations, zero unrouted connections, zero schematic parity discrepancies, and zero ERC violations. Hardware testing is pending.
