# PCB Design Portfolio

My KiCad 10 projects cover sensors, relay control, and power conversion. Open a board below for its schematic, editable layout, front and back views, and available fabrication files.

## PCB gallery

| **[USB to UART Converter](USB%20to%20UART%20converter/README.md)** |
| :---: |
| [![Front of the USB-C to UART converter](USB%20to%20UART%20converter/exports/pcb-front.png)](USB%20to%20UART%20converter/README.md) |
| CP2102N USB-C bridge with 3.3 V UART and a target reset output. |
| Designed / Hardware testing pending |

| **[TB6612FNG Dual DC Motor Driver](DC%20motor%20driver/README.md)** |
| :---: |
| [![Front of the TB6612FNG motor driver](DC%20motor%20driver/exports/pcb-front.png)](DC%20motor%20driver/README.md) |
| Two brushed DC motor channels with separate logic and motor supplies. |
| Designed / Hardware testing pending |

| **[ACS712 Current Sensor](Current%20Sensor%20module/README.md)** | **[5 V Relay Module](Single%20Channel%20relay/README.md)** |
| :---: | :---: |
| [![Front of the ACS712 board with its screw terminal](Current%20Sensor%20module/exports/pcb-front.png)](Current%20Sensor%20module/README.md) | [![Front of the relay board with its relay and screw terminal](Single%20Channel%20relay/exports/pcb-front.png)](Single%20Channel%20relay/README.md) |
| Analog current measurement with a Hall-effect sensor. | Transistor-driven relay with flyback protection. |
| Designed · Hardware testing pending | Designed · Hardware testing undocumented |

| **[IR Reflective Sensor](IR%20sensor/README.md)** | **[DHT11 Temperature & Humidity Module](dht11/README.md)** |
| :---: | :---: |
| [![Front of the IR board with two edge-mounted optical parts](IR%20sensor/exports/pcb-front.png)](IR%20sensor/README.md) | [![Front of the DHT11 board with its sensor and header](dht11/exports/pcb-front.png)](dht11/README.md) |
| Adjustable threshold for detecting nearby objects. | Digital temperature and humidity readings over one data line. |
| Designed · Hardware testing undocumented | Designed · Hardware testing undocumented |

| **[AC-to-DC Rectifier](ac-dc-converter/README.md)** |
| :---: |
| [![Front of the rectifier board with its diode bridge and filter capacitor](ac-dc-converter/pcb-front.png)](ac-dc-converter/README.md) |
| Full-wave rectification and capacitor filtering. |
| Designed · Fabrication pending |

## Design decisions

- **USB-to-UART converter.** I routed the CP2102N with ground pours on both layers and used a voltage divider for its VBUS sense pin. [PCB layout](USB%20to%20UART%20converter/exports/pcb-layout.pdf)
- **TB6612FNG motor driver.** I used ground pours on both layers, with stitching vias beside the driver and its bypass capacitors. [PCB layout](DC%20motor%20driver/exports/pcb-layout.pdf)
- **ACS712 current sensor.** I used two separate copper pours to connect each screw terminal to its matching pair of IC pads. I checked the mapping against the schematic: J1 pin 1 goes to U1 pads 3 and 4, and J1 pin 2 goes to U1 pads 1 and 2. [PCB layout](Current%20Sensor%20module/exports/pcb-layout.pdf)
- **5 V relay module.** I moved two vias off the small LED and transistor solder pads, then connected them with short front-copper traces. This kept the back-layer route and moved the open drill holes away from the solder joints. [PCB layout](Single%20Channel%20relay/exports/pcb-layout.pdf)
- **IR reflective sensor.** I routed the trimmer signal on the back between its plated through-hole pad and a via near the LM358 input. That gave the signal a direct path past the front-layer routing. [PCB layout](IR%20sensor/exports/pcb-layout.pdf)
- **DHT11 module.** I used a 10 kΩ pull-up on the DATA line so it stays high when idle. The power LED has its own series resistor and branch. [Schematic](dht11/exports/schematic.pdf)
- **AC-to-DC rectifier.** I used four diodes for full-wave rectification and a 1,000 µF capacitor across the output to smooth the rectified waveform. [Schematic](ac-dc-converter/schematic.pdf)

### Relay module close-up

| Front · Driver and flyback diode | Back · Relay contact routing |
| :---: | :---: |
| ![Front render of the 5 V relay module](Single%20Channel%20relay/exports/pcb-front.png) | ![Back render showing the three wide relay contact traces](Single%20Channel%20relay/exports/pcb-back.png) |
