# ACS712 Current Sensor Module

| Front | Back |
| --- | --- |
| ![Component side of the ACS712 board](exports/pcb-front.png) | ![Back of the ACS712 board](exports/pcb-back.png) |

Designed in KiCad 10. Hardware testing is pending.

## Overview

The ACS712 measures current flowing between the two screw terminals and sends an analog voltage to the signal header. The board uses separate copper pours for IP+ and IP−, a 100 nF supply bypass capacitor, and a 1 nF filter capacitor. An onboard LED indicates power.

## Pinout

| Connector | Pin 1 | Pin 2 | Pin 3 |
| --- | --- | --- | --- |
| J1 · Current path | IP− | IP+ | — |
| J2 · Power and signal | GND | OUT | +5 V |

## Design files

- [KiCad project](Current%20Sensor%20module.kicad_pro) · [Editable schematic](Current%20Sensor%20module.kicad_sch) · [Editable PCB](Current%20Sensor%20module.kicad_pcb)
- [Schematic PDF](exports/schematic.pdf) · [Layout PDF](exports/pcb-layout.pdf) · [BOM](exports/bom.csv)
- [3D model](exports/model.glb) · [3D preview](exports/pcb-3d-render.png)
- [Gerber and drill files](exports/gerbers/) · [Fabrication ZIP](exports/gerbers.zip)

The renders use a Phoenix screw-terminal model to represent the MaiXu footprint.
