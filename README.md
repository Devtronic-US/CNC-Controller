# Devtronic CNC Controller

A compact 5 axis **grblHAL** controller with all connectors in two rows along one edge, so it stacks next to your stepper drivers and keeps the wiring short and neat.

**[Buy assembled (US)](https://devtronic.square.site/)** · **[Matching pendant: SmartPendant](https://github.com/nickshl/SmartPendant)** · **[Video](https://youtu.be/ymp-Gi2CQ_w)** · **[Support the project](#support)**

Why one more controller? Most controllers have connectors all over the PCB, so neat wiring takes a lot of space. Stepper motor drivers have connectors on one side only, which lets you stack them like a "sandwich". Why not design a CNC controller like that? That is exactly what the Devtronic CNC Controller is:

![Image](Media/Devtronic_Controller_1.png "Devtronic CNC Controller V2")

This board is everything you need to build a high functioning CNC machine.

[![CNC controller for grblHAL - second version!](https://img.youtube.com/vi/ymp-Gi2CQ_w/0.jpg)](https://youtu.be/ymp-Gi2CQ_w)

## The key features of the Devtronic CNC controller

* Support [grblHAL](https://github.com/grblHAL)
* 5 axes of step/direction motor control: 5V, external stepper driver required(closed-loop recommended)
* Optocouplers used on all inputs
* Onboard 32KB FRAM to store settings
* Input voltage up to 48V, which allows powering CNC controller directly from power supply for NEMA23/24 stepper motors
* UART to control the CNC machine from another device ([SmartPendant](https://github.com/nickshl/SmartPendant) recommended)

**Note:** [Devtronic CNC Controller V1](CNC-Controller-V1/README.md) is obsolete.

## Repository contents

| Folder | Content |
|---|---|
| [PCB](PCB) | Gerber files, BOM and Pick&Place files to order the V2 boards |
| [3D_Print](3D_Print) | Case for the V2 controller with optional DIN rail mount: OpenSCAD source and ready to print STL files |
| [Media](Media) | Photos, pinout and schematic images used in this README |
| [CNC-Controller-V1](CNC-Controller-V1/README.md) | Documentation for the obsolete V1 controller |

## Firmware

[grblHAL Web Builder](http://svn.io-engineering.com:8080/)

Configuration:

* Driver: **STM32F4xx**
* Board:  **Devtronic CNC Controller V2 (BlackPill F411)**
* Plugins -> MPG & DRO mode:  **Real time command switchover**
* Plugins -> Settings EEPROM: **24x256(32k)**
* Plugins -> EEPROM is FRAM:  **Should be set** 

To load new firmware [STM32CubeProgrammer](https://www.st.com/en/development-tools/stm32cubeprog.html) is used.
Connect CNC controller to PC using USB-C cable. Press and hold BOOT0 button, then short press NRST button, couple seconds later BOOT0 button can be released.
Open STM32CubeProgrammer. In top right corner choose "USB" from drop down list.
If field "Port" in "USB Configuration" show "No DFU detected" click update button near it.
Click "Connect" button - STM32CubeProgrammer should establish connection and show current device memory content.
Click "Open File" in left to corner, select firmware HEX file, then click "Download" button in top left corner.
When flashing is done, close STM32CubeProgrammer and short press NRST button on the Controller to restart it. 

**Note:** if flashing is successful, but firmware isn't work, check STM32CubeProgrammer log. If it says "sector 0000 does not exist" erasing operation wasn't successful and new firmware "merged"(write operation can only flip bits from 1 to 0) with old one. To fix this issue, press "eraser" button in bottom right corner and click "Ok" button in pop up window. After erasing is finished "Device memory" should show only FFFFFFFF. Flash new firmware after that. 

## Dimensions

**120** mm x **66** mm x **24** mm
Approx. 4-3/4" x 2-5/8" x 1"

## Pinout

![Image](Media/Devtronic_Controller_2.png "Devtronic CNC Controller")

### Connectors on bottom row

* Power connector: configurable between 7-12V and 12-48V by jumper (-, +)
* X motor (Direction-, Direction+, Step-, Step+)
* Y motor (Direction-, Direction+, Step-, Step+)
* Z motor (Direction-, Direction+, Step-, Step+)
* Motor Enable output (Ground, Signal, Voltage)
* Spindle control (Ground, Enable, Direction, Speed, Voltage)
* Flood Coolant output (Ground, Signal, Voltage)
* Encoder input (Ground, A, B, Z, Voltage)
* Probe input (Ground, Signal, Voltage)
* UART (Ground, RX, TX, +5V)
* Fault input (Ground, Signal, Voltage)

###  Connectors on top row

* B motor (Direction-, Direction+, Step-, Step+)
* A motor (Direction-, Direction+, Step-, Step+)
* Flood Mist output(Ground, Signal, Voltage)
* X Limit input (Ground, Signal, Voltage)
* Y Limit input (Ground, Signal, Voltage)
* Z Limit input (Ground, Signal, Voltage)
* A Limit input (Ground, Signal, Voltage)
* Door input (Ground, Signal, Voltage)
* USB

## Inputs

Optocouplers are used on all inputs. The voltage that lights up the LED inside the optocouplers depends on the output voltage configuration. If +12V is selected, optocouplers will be connected to +12V and current through the LED will be about 20mA. In case of 5V current will be about 7 mA.

Because of schematic, only **NPN sensors is recommended**. Sensors can have internal pull-up resistor.
If mechanical switch used as endstop it should connect input terminal to GND, not to +V.

On MCU side optocoupler outputs pulled up to +3.3V: 10k for limit, probe, door and button inputs, 1k for encoder inputs (ENC_A, ENC_B, ENC_Z) to get faster signal edges.

**Note:** encoder input isn't tested yet.

## Configuration

![Image](Media/Devtronic_Controller_3.png "Devtronic CNC Controller")

There are three configuration blocks of jumpers.

### Power control

This controller can be powered in two ways:

1. +7-12V applied to PWR connector: Spindle analog control(0-10V) will work only if +12V applied.
2. +12-48V applied to PWR connector: Input voltage reduced to +12V via integrated DC-DC Step-Down converter.

**Note:** when USB cable connected to controller, it powers BlackPill only, it is possible to communicate with controller from PC, but any functions that require more than +3.3V will be unavailable.

There are two jumpers to control power:

* **VIN**: input voltage selector, two jumpers, should be switched as pair. PWR for input voltage +7-12V and REG for input voltage +12-48V. One jumper does actual selection, another jumper disconnects power from DC-DC converter in case if PWR used directly. Default is REG.
* **VOUT**: output voltage selector. Output voltage applied to all screw terminal marked as +V and optocouplers. It may be +12V voltage or +5V from linear regulator. UART connector always has +5V regardless of this jumper position. Default is +5V.

Note: default position when delivered to prevent damage in case of power up without checking settings. Those jumpers should be configured for particular build.

### Output control

Some outputs can be configured between Push-Pull(PP) or Open Collector(OC):

* **EN**: enable signal for steppers, default is PP.
* **COOLANT MIST**: default is OC.
* **COOLANT FLOOD**: default is OC.
* **SPINDLE EN**: spindle enable signal, default is PP.
* **SPINDLE DIR**: spindle direction signal, default is PP.
* **SPINDLE PWM**: spindle PWM signal, default is PP.
* **SPINDLE SPD**: spindle speed control method. Can be set between PWM or 0-10V. Default is 0-10V.
 
Push-Pull means that the output pin will have either GND(inactive) or +5V(active) generated by buffer IC. This option is suitable for external controllers.
Open Collector means that the output pin will have either Hi-Z state(inactive) or GND(active) via darlington array IC. This option suitable for relays.

### 5th Axis/Debug control

Most users don't need to touch these jumpers. If you plan to build and debug firmware yourself, then you need Serial Wire Debugger(SWD). In this case flip those jumpers into SWD position to pass SWCLK and SWDIO signals directly to BD+ and BS+. Then you can connect debug probe to those terminals. Connect debug probe GND signal to BD- or BS-.

## Schematic

![Image](Media/GRBL_Controller.png "Devtronic CNC Controller")
![Image](Media/GRBL_Contrller_Inputs.png "Devtronic CNC Controller")
![Image](Media/GRBL_Controller_Extension.png "Devtronic CNC Controller")

## PCB

Files to manufacture the controller are in the [PCB](PCB) folder. They were exported from EasyEDA and can be uploaded directly to JLCPCB or another PCB manufacturer. Part numbers in the BOM are LCSC part numbers.

* [CNC_Controller_V2_Gerber.zip](PCB/CNC_Controller_V2_Gerber.zip): Gerber files for the main board
* [CNC_Controller_V2_Extension_Gerber.zip](PCB/CNC_Controller_V2_Extension_Gerber.zip): Gerber files for the extension board (top row of terminals)
* [CNC_Controller_V2_BOM.csv](PCB/CNC_Controller_V2_BOM.csv): Bill of Materials for the main board
* [CNC_Controller_V2_PickAndPlace.csv](PCB/CNC_Controller_V2_PickAndPlace.csv): component placement file for PCB assembly

BlackPill F411 (WeAct V3.1) module isn't part of the BOM and should be bought separately.

## Case

3D printable case is in the [3D_Print](3D_Print) folder. It consists of three parts:

* [CNC_Controller_V2_Case_Bottom.stl](3D_Print/CNC_Controller_V2_Case_Bottom.stl): tray the board drops into
* [CNC_Controller_V2_Case_Top.stl](3D_Print/CNC_Controller_V2_Case_Top.stl): lid with light pipes for the power LEDs and BlackPill LEDs, push buttons for NRST and BOOT0 and an opening for the USB-C connector
* [CNC_Controller_V2_Case_DIN_Mount.stl](3D_Print/CNC_Controller_V2_Case_DIN_Mount.stl): optional clip for TS35 DIN rail, printed in place with a built-in spring

Outside dimensions of the assembled case: **122.8** mm x **70** mm x **24.6** mm. Both rows of screw terminals stay accessible with the lid on.

All parts are already in print orientation. PETG is recommended, especially for the DIN mount, because the spring of the clip bends more than PLA can reliably handle.

Hardware:

* 4 x M3 countersunk screws (M3x10 recommended): inserted from underneath, through the bottom, the board mounting holes and into the lid posts
* 2 x M3x6 countersunk screws: only for the DIN mount, inserted from inside the case through the back wall into the mount plate

Assembly order: if DIN mount is used, screw it to the empty bottom part first, then put the board in, then the lid. Lid's inner back wall covers DIN mount screw heads.

[CNC_Controller_V2_Case.scad](3D_Print/CNC_Controller_V2_Case.scad) is the OpenSCAD source of all three parts. Select a part with the `part` parameter (`assembly`, `bottom`, `top`, `din_mount`) in the OpenSCAD Customizer. Wall thickness, clearances, screw holes and other dimensions can be adjusted there too, for example to use heat-set inserts instead of screwing directly into plastic.

## Support

The Devtronic CNC Controller hardware files are free for personal use. If you like what I do and want to support my effort, you can do it using these links:

* [GitHub Sponsors](https://github.com/sponsors/nickshl)
* [Buy Me a Coffee](https://www.buymeacoffee.com/nickshl)
* [PayPal](https://paypal.me/nickshl)

## License

The hardware files in this repository are licensed under **[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)**, see [LICENSE](LICENSE). You are welcome to build a controller for yourself, change the design and share your changes under the same license, but not to sell boards or controllers made from these files. grblHAL firmware has its own license, see [grblHAL](https://github.com/grblHAL).

Want to manufacture the controller for sale? Contact me through the contact form in the [store](https://devtronic.square.site/).
