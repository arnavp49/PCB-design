# 5 V Single-Channel Relay Module

| Front · Component side | Back · Solder side |
| --- | --- |
| ![Front of the relay module](exports/pcb-front.png) | ![Back of the relay module](exports/pcb-back.png) |

| Project details | |
| --- | --- |
| Hardware revision | A |
| Design tool | KiCad 10 |
| Build status | PCB design complete. Hardware testing undocumented. |

## Overview

The MMBT2222A transistor switches the 5 V relay coil when the control signal is high. A flyback diode limits the coil voltage spike at turn-off, and an LED shows when the relay is energized. The two-layer PCB routes the three relay contacts on the back and uses a right-angle header for power and control.

## Connector pinout

| Pin | J1 · Power and control | J2 · Relay contacts |
| --- | --- | --- |
| 1 | GND | NO · Normally open |
| 2 | SIG | COM · Common |
| 3 | VCC · +5 V | NC · Normally closed |

This project is intended for low-voltage bench loads.

## Design files and exports

| File | Contents |
| --- | --- |
| [KiCad project](Single%20Channel%20relay.kicad_pro) | Open in KiCad 10 |
| [Editable schematic](Single%20Channel%20relay.kicad_sch) · [Schematic PDF](exports/schematic.pdf) | Circuit and component values |
| [Editable PCB](Single%20Channel%20relay.kicad_pcb) · [Layout PDF](exports/pcb-layout.pdf) | Placement, routing, and board outline |
| [BOM](exports/bom.csv) · [3D model](exports/model.glb) · [3D preview](exports/pcb-3d-render.png) | Parts list and board previews |
| [Gerber and drill files](exports/gerbers/) · [Fabrication ZIP](exports/gerbers.zip) | Individual exports and packaged download |

## Reference

Based on [Ampnics’ relay module tutorial](https://youtu.be/bdG45hS7gh4). This revision has its own placement, routing, and silkscreen.
