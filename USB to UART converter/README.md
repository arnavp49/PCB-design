# USB to UART Converter

| Front | Back |
| --- | --- |
| ![Component side with the USB-C port and AP49 mark](exports/pcb-front.png) | ![Back with the UART pin labels and KiCad logo](exports/pcb-back.png) |

This two-layer KiCad board converts USB-C to 3.3 V UART with a Silicon Labs CP2102N. It has a USB-C input, ESD protection, two activity LEDs, and a right-angle UART header.

## Header pinout

| J2 pad | Signal | Function |
| --- | --- | --- |
| 1 (square) | GND | Common ground |
| 2 | 5V | USB bus power |
| 3 | RX | Adapter receive. Connect to target TX. |
| 4 | TX | Adapter transmit. Connect to target RX. |
| 5 | RST | DTR-derived reset pulse for the target |

## Circuit and layout

USB 5 V feeds the regulator input. A 22.1 kOhm and 47.5 kOhm divider feeds VBUS sense. Each supply rail has local bypass capacitors. Ground pours on both copper layers provide return paths.

## Design files

- [KiCad project](USB%20to%20UART%20converter.kicad_pro) / [Editable schematic](USB%20to%20UART%20converter.kicad_sch) / [Editable PCB](USB%20to%20UART%20converter.kicad_pcb)
- [Schematic PDF](exports/schematic.pdf) / [Layout PDF](exports/pcb-layout.pdf) / [BOM](exports/bom.csv)
- [GLB assembly](exports/model.glb) / [3D render](exports/pcb-3d-render.png) / [USB-C STEP model](3dmodels/HRO_TYPE-C-31-M-12.step)
- [Gerber and drill files](exports/gerbers/) / [Fabrication ZIP](exports/gerbers.zip)

## Verification

The reviewed board had zero unrouted connections and zero DRC errors. KiCad flagged a small dangling CC2 track and a library mismatch from the intentional J2 silkscreen edit. Hardware testing is pending.

Layout study based on [Ampnics Project 05](https://github.com/ampnics/Project-05). The VBUS sense circuit follows [Silicon Labs' CP2102N datasheet](https://www.silabs.com/documents/public/data-sheets/cp2102n-datasheet.pdf#page=8).
