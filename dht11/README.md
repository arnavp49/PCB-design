# DHT11 Temperature and Humidity Module

| Front · Component side | Back · Solder side |
| --- | --- |
| ![DHT11 Temperature and Humidity Module, front view](exports/pcb-front.png) | ![DHT11 Temperature and Humidity Module, back view](exports/pcb-back.png) |

| Project details | |
| --- | --- |
| Design tool | KiCad 10 |
| Hardware | Revision A |
| Build status | Design published. Fabrication and testing undocumented. |

## Overview

The DHT11 measures temperature and relative humidity and sends both readings over its digital data pin. A 10 kΩ pull-up holds `DATA` high when the line is idle. An LED and its 2.2 kΩ series resistor indicate power.

## J1 pinout

| Pin | Signal |
| --- | --- |
| 1 | GND |
| 2 | DATA |
| 3 | +5 V |

## Design files and exports

| File | Contents |
| --- | --- |
| [KiCad project](dht11.kicad_pro) | Open this file in KiCad 10 |
| [Editable schematic](dht11.kicad_sch) · [Schematic PDF](exports/schematic.pdf) | Circuit diagram |
| [Editable PCB](dht11.kicad_pcb) · [Layout PDF](exports/pcb-layout.pdf) | Placement and routing |
| [BOM](exports/bom.csv) · [3D model](exports/model.glb) | Parts list and board model |
| [Fabrication ZIP](exports/gerbers.zip) | Gerbers and drill files |

## Reference

Based on the [Ampnics DHT11 module tutorial](https://youtu.be/xD-AGrc6yVU).
