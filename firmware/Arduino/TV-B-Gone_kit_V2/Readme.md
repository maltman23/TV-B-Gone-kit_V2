# TV-B-Gone Kit V2 r5 — Arduino Firmware

Arduino firmware for the TV-B-Gone Kit V2 r5, targeting the **ESP32-C3 Super Mini** board.

## Overview

This sketch transmits IR power-off codes for a wide range of television/monitor brands.  
It supports two regional databases:

- **EU** — Europe, Middle East, Australia, New Zealand, and parts of Africa (~140 codes)
- **NA** — North America, Asia, South America, and the rest of the world not covered by EU (~140 codes)  

Choose either NA or EU with the **Zone** switch.

Press the **”Do It !”** pushbutton to start transmitting the corresponding code database. The visible Blue LED on the ESP32-C3 Super Mini board blinks 3 times for NA and 6 times for EU at the start and end of each transmission sequence.

## Hardware

The firmware targets the **ESP32-C3 Super Mini** board with the following wiring:

| Signal | GPIO Pin | Description |
|--------|----------|-------------|
| Visible LED | GPIO 8 | Built-in Blue LED on the ESP32-C3 Super Mini |
| IR LED | GPIO 4 | IR LEDs driven by IRLU024NPBF N-channel MOSFET amplifier<br>(see below for more info)|
| “Do It !” Button | GPIO 9 | pushbutton to GND (internal pull-up) |
| Zone slide-switch | GPIO 10 | EU side of switch to GND, NA side of switch NC (internal pull-up) |
| IR Receiver | GPIO3 | TSOP28238 or similar (OUT pin to GPIO3, GND pin to GND, <br>Vs pin to 3.3V on the ESP32-C3 Super Mini)

**Power:** 3×AA battery pack connected to the 5V and GND pins (Vcc ≈ 4.5V) on the ESP32-C3 Super Mini — or USB powered.

**IR LED circuit:**
- MOSFET Source → GND
- MOSFET Gate → 56 Ω resistor → GPIO 4 (with 47 kΩ pull-down to GND)
- MOSFET Drain → 39 Ω (½W) resistor → IR333 LED (cathode) → +4.5V (anode)
- Multiple IR LED/resistor pairs can be connected in parallel for longer range

*NOTE: The **Learn Mode** with the IR Reveiver is not yet implemented (but the hardware is ready).*

## Arduino IDE Configuration

| Setting | Value |
|---------|-------|
| Board | ESP32C3 Dev Module |
| USB CDC on Boot | Enabled |
| CPU Frequency | 160 MHz (WiFi) |
| Flash Frequency | 80 MHz |
| Flash Mode | DIO |
| Flash Size | 4MB (32Mb) |
| Partition Scheme | Default 4MB with spiffs (1.2MB APP/1.5MB SPIFFS) |
| Upload Speed | 921600 |

## Files

| File | Description |
|------|-------------|
| `TV-B-Gone_kit_V2.ino` | Main sketch — setup, loop, and IR transmission logic |
| `main.h` | Pin definitions, region constants, and macro definitions |
| `WORLDcodes.cpp` | NA and EU IR power-code databases |

## Programming

1. Open `TV-B-Gone_kit_V2.ino` in the Arduino IDE (V2.0 or later).
2. Configure the board settings as shown above.
3. Compile and upload to the ESP32-C3 Super Mini.

## Usage

1. Choose either **EU** or **NA** with the **Zone** slide switch.
2. Press the **”Do It !”** button to begin transmitting codes.
3. The visible Blue LED on the ESP32-C3 board blinks briefly before each code is sent.
4. Press the **”Do It !”** button again during transmission to restart from the beginning.
5. The visible LED blinks **3 times** for NA or **6 times** for EU at the start and end of each run, and blips briefly before each code is sent.

Serial output is available at **9600 baud** for debugging.

*NOTE: The **Learn Mode** with the IR Reveiver is not yet implemented (but the hardware is ready).*

## License

Creative Commons **CC BY-SA 4.0** — you are free to distribute, remix, adapt, and build upon this work, including for commercial use, as long as attribution is given and adaptations are shared under the same terms.

Original firmware by Mitch Altman and Limor Fried (2009). Ported to Arduino by Ken Shirriff (2009). Updated for ESP32-C3 Super Mini by Mitch Altman (2026).
