# IR Reflective Sensor Module

| Front · Component side | Back · Solder side |
| --- | --- |
| ![IR Reflective Sensor Module, front view](exports/pcb-front.png) | ![IR Reflective Sensor Module, back view](exports/pcb-back.png) |

| Project details | |
| --- | --- |
| Design tool | KiCad 10 |
| Hardware | Revision A |
| Build status | Design published. Fabrication and testing undocumented. |

## Overview

An IR emitter points outward alongside a receiver. The LM358 compares the receiver signal with the threshold set by a 10 kΩ trimmer. The output goes to the three-pin header and an onboard indicator LED.

The optical parts and right-angle header overhang the board edge. The layout uses a 0.50 mm power rail and vias where traces switch copper layers.

## J1 pinout

| Pin | Signal |
| --- | --- |
| 1 | +5 V |
| 2 | GND |
| 3 | OUT |

## Design files and exports

| File | Contents |
| --- | --- |
| [KiCad project](IR%20sensor.kicad_pro) | Open this file in KiCad 10 |
| [Editable schematic](IR%20sensor.kicad_sch) · [Schematic PDF](exports/schematic.pdf) | Circuit diagram |
| [Editable PCB](IR%20sensor.kicad_pcb) · [Layout PDF](exports/pcb-layout.pdf) | Placement and routing |
| [BOM](exports/bom.csv) · [3D model](exports/model.glb) | Parts list and board model |
| [Gerber and drill folder](exports/gerbers/) · [Fabrication ZIP](exports/gerbers.zip) | Individual files and packaged download |

## Reference

Based on the [ElectroTech CC IR sensor tutorial](https://youtu.be/rHwkqxUNwRY). The PCB was routed independently.
