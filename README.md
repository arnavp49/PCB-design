# PCB Design Portfolio

My KiCad 10 projects cover sensors, relay control, and power conversion. Open a board below for its schematic, editable layout, front and back views, and available fabrication files.

## Featured project · USB-to-UART converter

![Annotated PCB showing the USB-C input, CP2102N bridge, and UART header with target reset](USB%20to%20UART%20converter/exports/pcb-callouts.png)

A resistor divider scales the 5 V USB bus voltage for the CP2102N's VBUS sense pin.

**[Explore the PCB in KiCanvas](https://kicanvas.org/?github=https%3A%2F%2Fgithub.com%2Farnavp49%2FPCB-design%2Fblob%2Fmain%2FUSB%2520to%2520UART%2520converter%2FUSB%2520to%2520UART%2520converter.kicad_pcb)** · [Schematic PDF](USB%20to%20UART%20converter/exports/schematic.pdf) · [Project files](USB%20to%20UART%20converter/README.md)

KiCanvas opens on the full drawing sheet. Hover over the small PCB near the center-left and scroll up to zoom in. Choose **Front** or **Back** under **Layers > Presets** to inspect one side at a time.

## PCB gallery

| Project | Front | Back |
| --- | :---: | :---: |
| **[USB to UART Converter](USB%20to%20UART%20converter/README.md)**<br>CP2102N USB-C bridge with<br>3.3 V UART and a target reset output.<br>Designed / Hardware testing pending | <a href="USB%20to%20UART%20converter/README.md"><img src="USB%20to%20UART%20converter/exports/pcb-front.png" alt="Front PCB view" width="330"></a> | <a href="USB%20to%20UART%20converter/README.md"><img src="USB%20to%20UART%20converter/exports/pcb-back.png" alt="Back PCB view" width="330"></a> |
| **[TB6612FNG Dual DC Motor Driver](DC%20motor%20driver/README.md)**<br>Two brushed DC motor channels<br>with separate logic and motor supplies.<br>Designed / Hardware testing pending | <a href="DC%20motor%20driver/README.md"><img src="DC%20motor%20driver/exports/pcb-front.png" alt="Front PCB view" width="330"></a> | <a href="DC%20motor%20driver/README.md"><img src="DC%20motor%20driver/exports/pcb-back.png" alt="Back PCB view" width="330"></a> |
| **[ACS712 Current Sensor](Current%20Sensor%20module/README.md)**<br>Analog current measurement<br>with a Hall-effect sensor.<br>Designed · Hardware testing pending | <a href="Current%20Sensor%20module/README.md"><img src="Current%20Sensor%20module/exports/pcb-front.png" alt="Front PCB view" width="330"></a> | <a href="Current%20Sensor%20module/README.md"><img src="Current%20Sensor%20module/exports/pcb-back.png" alt="Back PCB view" width="330"></a> |
| **[5 V Relay Module](Single%20Channel%20relay/README.md)**<br>Transistor-driven relay<br>with flyback protection.<br>Designed · Hardware testing<br>undocumented | <a href="Single%20Channel%20relay/README.md"><img src="Single%20Channel%20relay/exports/pcb-front.png" alt="Front PCB view" width="330"></a> | <a href="Single%20Channel%20relay/README.md"><img src="Single%20Channel%20relay/exports/pcb-back.png" alt="Back PCB view" width="330"></a> |
| **[IR Reflective Sensor](IR%20sensor/README.md)**<br>Adjustable threshold for<br>detecting nearby objects.<br>Designed · Hardware testing<br>undocumented | <a href="IR%20sensor/README.md"><img src="IR%20sensor/exports/pcb-front.png" alt="Front PCB view" width="330"></a> | <a href="IR%20sensor/README.md"><img src="IR%20sensor/exports/pcb-back.png" alt="Back PCB view" width="330"></a> |
| **[DHT11 Temperature &amp;<br>Humidity Module](dht11/README.md)**<br>Digital temperature and humidity<br>readings over one data line.<br>Designed · Hardware testing<br>undocumented | <a href="dht11/README.md"><img src="dht11/exports/pcb-front.png" alt="Front PCB view" width="330"></a> | <a href="dht11/README.md"><img src="dht11/exports/pcb-back.png" alt="Back PCB view" width="330"></a> |
| **[AC-to-DC Rectifier](ac-dc-converter/README.md)**<br>Full-wave rectification<br>and capacitor filtering.<br>Designed · Fabrication pending | <a href="ac-dc-converter/README.md"><img src="ac-dc-converter/pcb-front.png" alt="Front PCB view" width="330"></a> | <a href="ac-dc-converter/README.md"><img src="ac-dc-converter/pcb-back.png" alt="Back PCB view" width="330"></a> |

## Design decisions

- **USB-to-UART converter.** I routed the CP2102N with ground pours on both layers and used a voltage divider for its VBUS sense pin. [PCB layout](USB%20to%20UART%20converter/exports/pcb-layout.pdf)
- **TB6612FNG motor driver.** I used ground pours on both layers, with stitching vias beside the driver and its bypass capacitors. [PCB layout](DC%20motor%20driver/exports/pcb-layout.pdf)
- **ACS712 current sensor.** I used two separate copper pours to connect each screw terminal to its matching pair of IC pads. I checked the mapping against the schematic: J1 pin 1 goes to U1 pads 3 and 4, and J1 pin 2 goes to U1 pads 1 and 2. [PCB layout](Current%20Sensor%20module/exports/pcb-layout.pdf)
- **5 V relay module.** I moved two vias off the small LED and transistor solder pads, then connected them with short front-copper traces. This kept the back-layer route and moved the open drill holes away from the solder joints. [PCB layout](Single%20Channel%20relay/exports/pcb-layout.pdf)
- **IR reflective sensor.** I routed the trimmer signal on the back between its plated through-hole pad and a via near the LM358 input. That gave the signal a direct path past the front-layer routing. [PCB layout](IR%20sensor/exports/pcb-layout.pdf)
- **DHT11 module.** I used a 10 kΩ pull-up on the DATA line so it stays high when idle. The power LED has its own series resistor and branch. [Schematic](dht11/exports/schematic.pdf)
- **AC-to-DC rectifier.** I used four diodes for full-wave rectification and a 1,000 µF capacitor across the output to smooth the rectified waveform. [Schematic](ac-dc-converter/schematic.pdf)
