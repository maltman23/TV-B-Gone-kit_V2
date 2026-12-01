# Blink ESP32-C3 Super Mini — Arduino Firmware

Simple sketch for making sure you can program your **ESP32-C3 Super Mini** board with the Arduino software.

## Overview

This sketch blinks the built-in Blue LED on the ESP32-C3 Super Mini board — 0.1 second On, 1 second Off, and repeat…

## Hardware

The firmware targets the **ESP32-C3 Super Mini** board with the following wiring:

| Signal | GPIO Pin | Description |
|--------|----------|-------------|
| Visible LED | GPIO 8 | Built-in Blue LED on the ESP32-C3 Super Mini |

**Power:** 3×AA battery pack connected to the 5V and GND pins (Vcc ≈ 4.5V) on the ESP32-C3 Super Mini — or USB powered.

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
| `Blink_ESP32C3_supermini-Arduino.ino` | Main sketch — setup, loop |

## Programming & Usage

1. Open `Blink_ESP32C3_supermini-Arduino.ino` in the Arduino IDE (V2.0 or later).
2. Configure the board settings as shown above.
3. Compile and upload to the ESP32-C3 Super Mini.
4. After a successful upload,the built-in Blue LED on the ESP32-C3 Super Mini will continuously blip once per second.

## License

This example code is in the public domain.  
https://docs.arduino.cc/built-in-examples/basics/Blink/  
Modified by Scott Fitzgerald, Arturo Guadalupi, Colby Newman.  
Modified by Mitch Altman for ESP32-C3 Super Mini
