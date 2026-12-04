# AC-to-DC Rectifier Board

| Front · Component side | Back · Solder side |
| --- | --- |
| ![AC-to-DC Rectifier Board, front view](pcb-front.png) | ![AC-to-DC Rectifier Board, back view](pcb-back.png) |

| Project details | |
| --- | --- |
| Design tool | KiCad 10 |
| Hardware | Through-hole bridge rectifier |
| Build status | Designed, fabrication pending |

## Overview

Four 1N4007 diodes form a full-wave bridge. A 1,000 µF capacitor smooths the rectified waveform, and an onboard LED indicates voltage on the output. The output is unregulated DC.

## Design files and exports

| File | Contents |
| --- | --- |
| [KiCad project](AC%20to%20DC%20converter.kicad_pro) | Open this file in KiCad 10 |
| [Editable schematic](AC%20to%20DC%20converter.kicad_sch) · [Schematic PDF](schematic.pdf) | Circuit diagram |
| [Editable PCB](AC%20to%20DC%20converter.kicad_pcb) · [Layout PDF](pcb-layout.pdf) | Placement and routing |
| [BOM](bom.csv) · [3D model](model.glb) | Parts list and board model |
| [Gerber folder](gerbers/) · [Gerber ZIP](gerbers.zip) | Board layer exports. The ZIP contains Gerbers only. |
