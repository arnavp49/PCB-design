# IP5306 2×18650 5 V Power Bank

**Power management SoC: Injoinic IP5306 (U1, eSOP8).**

The IP5306 integrates a 2.1 A synchronous switching charger, a 5 V / 2.4 A boost converter, and a 4-LED state-of-charge controller in a single eSOP8 package with an exposed thermal ground pad. A single `1 µH` power inductor (`L1`) handles both buck charging and boost discharging for two parallel 18650 Li-ion cells (`BT1`). [Injoinic IP5306 datasheet](https://www.injoinic.com/api//static/uploads/20250528/20250528180816_6836e090f07c9.pdf)

| Front | Back |
| :---: | :---: |
| <img src="exports/pcb-front.png?v=2" alt="Front of the IP5306 2x18650 Power Bank PCB" width="440"> | <img src="exports/pcb-back.png?v=2" alt="Back of the IP5306 2x18650 Power Bank PCB" width="440"> |

## Hardware

| Block | What it does |
| --- | --- |
| IP5306 (U1) | Bi-directional charger (4.2 V, up to 2.1 A) and 5 V / 2.4 A boost converter with 5 thermal vias under Pad 9 into the bottom ground plane. |
| USB-C Input (J1) | 6-pin power-only USB-C receptacle (`GCT USB4125`) with dedicated `5.1 kΩ` pull-downs (`R1`, `R2`) on `CC1`/`CC2` and a `2 Ω` + `10 µF` (`R3`/`C2`) hot-plug damping network. |
| Battery Stage (BT1) | Dual PCB-mounted 18650 holder (`BK-18650-PC4`) wired in 2P parallel, with `0.5 Ω` + `22 µF` (`R5`/`C7`) Kelvin filtering on `U1.6 (BAT)` and `22 µF` (`C8`) on `VBAT`. |
| 5 V Output (J2, J3) | Horizontal USB-A port (`J2`, `D+` shorted to `D-` for BC 1.2 DCP) plus a 2-pin `5 V` / `GND` expansion header (`J3`), decoupled by 4× `22 µF` + 1× `1 µF`. |
| Controls & SOC (SW1, D1–D4) | Right-angle wake/shutdown button (`SW1` + `10 kΩ` `R4` routed on `B.Cu`) and 4 charlieplexed `0805` LEDs (`D4` = 25%, `D3` = 50%, `D2` = 75%, `D1` = 100%). |
| PCB | `104 × 42 mm`, two copper layers (`1 oz`), green solder mask, local `F.Cu` power copper zones for `VBUS`, `SW`, `BAT`, `VBAT`, and `PWR_VOUT`, with `GND` pours on both layers. |

### Expansion header (`J3`) & LED bar (`D4–D1`)

| Connector / Bar | Pin / Ref | Function |
| --- | --- | --- |
| `J3` (left → right) | Pin 2 (`G`) / Pin 1 (`5V`) | `GND` / regulated `5 V` (`PWR_VOUT`) |
| `D4` → `D3` → `D2` → `D1` | Left → Right along bottom edge | `25%` → `50%` → `75%` → `100%` SOC |

## Design files

| File | Format |
| --- | --- |
| [KiCad project](Powerbank.kicad_pro) | Editable project (KiCad 10) |
| [Schematic](Powerbank.kicad_sch) · [PDF](exports/schematic.pdf) | Editable schematic and printout |
| [PCB](Powerbank.kicad_pcb) · [Layout PDF](exports/pcb-layout.pdf) | Editable layout and copper overview |
| [BOM](exports/bom.csv) | Schematic parts list |
| [3D render](exports/pcb-3d-render.png) · [GLB model](exports/model.glb) | Assembled 3D views |
| [Gerber and drill files](exports/gerbers/) · [Fabrication ZIP](exports/gerbers.zip) | Copper, mask, paste, silk, board outline, and PTH/NPTH drill data |
| [DRC report](exports/drc-report.txt) | KiCad 10 DRC & schematic parity report (`0` errors, `0` unconnected) |

> **Safety note:** The IP5306 does not include battery NTC temperature sensing or reverse-polarity protection. Use only genuine, protected, voltage-matched 18650 cells if assembling hardware.

**Status:** Design, routing, and DRC (`0` errors) complete. Hardware fabrication and testing pending.

Built as a practice project following the [Ampnics BattDock-2p Powerbank tutorial](https://youtu.be/pj8YI9WKIqs) ([reference repository](https://github.com/ampnics/AmpBatt-Dock-2p)).
