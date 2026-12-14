# XL6009 DC-DC Boost Converter

**Switching boost regulator: XLSEMI XL6009 (VR1, TO-263-5L).**

The XL6009 is a 400 kHz, 4 A fixed-frequency PWM boost converter supporting `5–32 V` input with an internal `1.25 V` feedback reference. A `33 µH` shielded power inductor (`L1`), `SS34` Schottky catch diode (`D1`), and `50 kΩ` multi-turn trimmer (`RV1`) step the input voltage up to an adjustable output voltage set by $V_{\text{out}} = 1.25 \times (1 + R_{V1} / R_1)$. [XLSEMI XL6009 datasheet](https://www.haoyuelectronics.com/Attachment/XL6009/XL6009-DC-DC-Converter-Datasheet.pdf)

| Front | Back |
| :---: | :---: |
| <img src="exports/pcb-front.png" alt="Front of the XL6009 DC-DC Boost Converter PCB" width="440"> | <img src="exports/pcb-back.png" alt="Back of the XL6009 DC-DC Boost Converter PCB" width="440"> |

## Hardware

| Block | What it does |
| --- | --- |
| XL6009 (VR1) | 400 kHz, 4 A switching boost IC (`TO-263-5_TabPin6`) with its metal tab (Pin 6) tied to `SW` and thermal vias into the tab. |
| Power Stage (L1, D1) | `33 µH` shielded `12×12 mm` inductor (`L1`) and `SS34` `3 A / 40 V` Schottky diode (`D1`) forming the boost switching stage. |
| Input / Output Filtering (C1–C4) | `47 µF / 50 V` + `1 µF` (`C1`, `C2`) on `IN+` and `220 µF / 50 V` + `1 µF` (`C4`, `C3`) on `OUT+`. |
| Feedback Divider (R1, RV1) | `1 kΩ` lower resistor (`R1`) and `50 kΩ` Bourns `3296W` trimmer (`RV1`) setting `Vout` via `VR1` Pin 5 (`FB`). |
| Corner I/O Pads (J1–J4) | `IN+` (`J1`) / `IN-` (`J2`) on the left corners and `OUT+` (`J4`) / `OUT-` (`J3`) on the right corners. |
| PCB | `45 × 21 mm`, two copper layers (`1 oz`), green solder mask, `1.0 mm` power traces (`VIN`, `SW`, `VOUT`), `0.5 mm` `FB` trace, and full `F.Cu` / `B.Cu` `GND` pours. |

## Design files

| File | Format |
| --- | --- |
| [KiCad project](DC-DC%20Boost%20converter.kicad_pro) | Editable project (KiCad 10) |
| [Schematic](DC-DC%20Boost%20converter.kicad_sch) · [PDF](exports/schematic.pdf) | Editable schematic and printout |
| [PCB](DC-DC%20Boost%20converter.kicad_pcb) · [Layout PDF](exports/pcb-layout.pdf) | Editable layout and copper overview |
| [BOM](exports/bom.csv) | Schematic parts list |
| [3D render](exports/pcb-3d-render.png) · [GLB model](exports/model.glb) | Assembled 3D views |
| [Gerber and drill files](exports/gerbers/) · [Fabrication ZIP](exports/gerbers.zip) | Copper, mask, paste, silk, board outline, and PTH/NPTH drill data |
| [DRC report](exports/drc-report.txt) | KiCad 10 DRC & schematic parity report (`0` errors, `0` unconnected) |

> **Operating note:** Keep `RV1` trimmed so `Vout` stays below `35 V` to preserve margin under `D1` (`SS34`, `40 V` max) and `C4` (`50 V` max).

**Status:** Design, routing, and DRC (`0` errors) complete. Hardware fabrication and testing pending.

Built as a practice project following the [Ampnics Project 06 DC-DC Boost Converter tutorial](https://youtu.be/JY5jQnJc5Es) ([reference repository](https://github.com/ampnics/Project-06)).
