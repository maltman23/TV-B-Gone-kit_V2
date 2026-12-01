# TV-B-Gone Kit V2 r5 — ESP-IDF Firmware

ESP-IDF firmware for the TV-B-Gone Kit V2, targeting the **ESP32-C3 Super Mini** board. The project uses the external Component Manager packages `pedrominatel/tv-b-gone` for the TV-B-Gone core logic and `espressif/button` for button click handling, while keeping this application as a thin board-specific wrapper.

**_NOTE:  THE FIRMWARE FOR ESPRESSIF-IDF IS FOR THE V2 r2 PCB, AND ALSO DOES NOT HAVE THE LATEST POWER-CODE DATABASE_**

## Overview

This application transmits IR power-off codes for a wide range of television/monitor brands.  
It supports two regional databases:

- **EU** — Europe, Middle East, Australia, New Zealand, and parts of Africa (~140 codes)
- **NA** — North America, Asia, South America, and the rest of the world not covered by EU (~140 codes)  

Choose either NA or EU with the **Zone** switch.

Press the **”Do It !”** pushbutton to start transmitting the corresponding code database. Double-press the button to stop an active transmission. The reusable `tvbgone_core` component owns IR transmission, while this project keeps the board-specific button handling and visible LED behavior.

## Requirements

- **ESP-IDF v6.1** or later
- **Target:** `esp32c3`

## Hardware

The firmware targets the **ESP32-C3 Super Mini** board with the following wiring:

| Signal | GPIO Pin | Description |
|--------|----------|-------------|
| Visible LED | GPIO 8 | Built-in Blue LED on the ESP32-C3 Super Mini |
| IR LED | GPIO 4 | IR LEDs driven by IRLU024NPBF N-channel MOSFET amplifier<br>(see below for more info)|
| “Do It !” Button | GPIO 9 | pushbutton to GND (internal pull-up) |
| Zone slide-switch | GPIO 10 | EU side of switch to GND, NA side of switch NC (internal pull-up) |
| IR Receiver | GPIO3 | TSOP28238 or similar (OUT pin to GPIO3, GND pin to GND, <br>Vs pin to 3.3V on the ESP32-C3 Super Mini)

> GPIO assignments are configurable via `idf.py menuconfig` — see [Configuration](#configuration).

**Power:** 3×AA battery pack connected to the 5V and GND pins (Vcc ≈ 4.5V) on the ESP32-C3 Super Mini — or USB powered.

**IR LED circuit:**
- MOSFET Source → GND
- MOSFET Gate → 56 Ω resistor → GPIO 4 (with 47 kΩ pull-down to GND)
- MOSFET Drain → 39 Ω (½W) resistor → IR333 LED (cathode) → +4.5V (anode)
- Multiple IR LED/resistor pairs can be connected in parallel for longer range

*NOTE: The **Learn Mode** with the IR Reveiver is not yet implemented (but the hardware is ready).*

## Build and Flash

```bash
# Set the target
idf.py set-target esp32c3

# Build
idf.py build

# Flash and monitor
idf.py -p <PORT> flash monitor
```

Default monitor baud rate: **115200**.

## Configuration

GPIO pins can be changed without editing source code:

```bash
idf.py menuconfig
```

Navigate to **TV-B-Gone Configuration**:

| Option | Default | Description |
|--------|---------|-------------|
| `TVBGONE_VISLED_GPIO` | 8 | Visible status LED GPIO |
| `TVBGONE_IRLED_GPIO` | 4 | IR LED output GPIO |
| `TVBGONE_ZONE_SWITCH_GPIO` | 10 | Zone select switch GPIO |
| `TVBGONE_DO_IT_BUTTON_GPIO` | 9 | “Do It !” button GPIO |
| `TVBGONE_IR_RECEIVER_GPIO` | 3 | IR Receiver GPIO |

*NOTE: The **Learn Mode** with the IR Reveiver is not yet implemented (but the hardware is ready).*

## Files

| File | Description |
|------|-------------|
| `main/main.c` | Application entry point that configures `tvbgone_core` and button click handlers |
| `main/idf_component.yml` | ESP Component Manager manifest for `pedrominatel/tv-b-gone` and `espressif/button` |
| `main/Kconfig.projbuild` | Menuconfig options for GPIO assignments |
| `main/CMakeLists.txt` | Component registration |
| `CMakeLists.txt` | Project CMake file |

## Usage

1. Choose either **EU** or **NA** with the **Zone** slide switch.  
2. Single-click the **”Do It !”** button to begin transmitting codes.
3. Double-click the **”Do It !”** button to stop an active transmission.
4. The visible Blue LED on the ESP32-C3 board blinks briefly before each code is sent.
5. The visible LED blinks **3 times** for NA or **6 times** for EU at the start and end of each run, and blips briefly before each code is sent.

*NOTE: The **Learn Mode** with the IR Reveiver is not yet implemented (but the hardware is ready).*

## License

Creative Commons **CC BY-SA 4.0** — you are free to distribute, remix, adapt, and build upon this work, including for commercial use, as long as attribution is given and adaptations are shared under the same terms.

Original firmware by Mitch Altman and Limor Fried (2009). Ported to Arduino by Ken Shirriff (2009). Rewritten for ESP-IDF by Mitch Altman (2026).
