# ESP32-WROOM-32 Dev Board

**USB-to-UART bridge: WCH CH340C (U2). The ESP32-WROOM-32 (U1) is the microcontroller module.**

The CH340C is the smaller SOIC-16 chip near the USB-C port. It converts USB data to the ESP32's 3.3 V UART for firmware uploads and serial logs. Its integrated clock saves a crystal and two load capacitors compared with the CH340G. DTR and RTS drive the transistor circuit that controls EN and GPIO0 for automatic bootloader entry. [WCH CH340 datasheet](https://datasheet.lcsc.com/lcsc/2304140030_WCH-Jiangsu-Qin-Heng-CH340C_C84681.pdf)

| Front | Back |
| :---: | :---: |
| <img src="exports/pcb-front.png" alt="Front of the assembled ESP32 PCB" width="440"> | <img src="exports/pcb-back.png" alt="Back of the ESP32 PCB with pin labels" width="440"> |

## Hardware

| Block | What it does |
| --- | --- |
| ESP32-WROOM-32 | Runs the firmware and provides Wi-Fi, Bluetooth, and GPIO. |
| USB-C | Supplies USB VBUS and carries USB 2.0 data to the CH340C. Individual CC pull-downs support either plug orientation. |
| AMS1117-3.3 | Regulates the board's USB-derived supply to 3.3 V. |
| EN and BOOT | EN resets the module. Holding BOOT while toggling EN selects the serial bootloader. |
| LEDs | Power indicator and a GPIO2 user LED. |
| PCB | 52 × 29 mm, two copper layers, black solder mask, two 15-pin 2.54 mm headers and an ESP32 antenna keepout. |

### Header pinout

| Pin | J2 | J3 |
| ---: | --- | --- |
| 1 | +5V | +3.3V |
| 2 | GND | GND |
| 3 | D13 | D15 |
| 4 | D12 | D2 |
| 5 | D14 | D4 |
| 6 | D27 | RXD2 |
| 7 | D26 | TXD2 |
| 8 | D25 | D5 |
| 9 | D33 | D18 |
| 10 | D32 | D19 |
| 11 | D35 | D21 |
| 12 | D34 | RXD |
| 13 | VN | TXD |
| 14 | VP | D22 |
| 15 | EN | D23 |

## Design files

| File | Format |
| --- | --- |
| [KiCad project](ESP32%20Wroom%2032%20dev%20board.kicad_pro) | Editable project |
| [Schematic](ESP32%20Wroom%2032%20dev%20board.kicad_sch) · [PDF](exports/schematic.pdf) | Editable schematic and printout |
| [PCB](ESP32%20Wroom%2032%20dev%20board.kicad_pcb) · [Layout PDF](exports/pcb-layout.pdf) | Editable layout and copper overview |
| [BOM](exports/bom.csv) | Schematic parts list |
| [3D render](exports/pcb-3d-render.png) · [GLB model](exports/model.glb) | Assembled views |
| [Gerber and drill files](exports/gerbers/) · [Fabrication ZIP](exports/gerbers.zip) | Copper, mask, paste, silk, board outline and drill data |
| [DRC report](exports/drc.json) | Checks on the exported revision |

**Status:** Design and routing complete. Hardware bring-up and USB flashing tests pending.

Built as a practice project following this [ESP32 board design tutorial](https://youtu.be/RYvpsIkfbHo).
