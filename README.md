# TV-B-Gone Kit V2

The original (V1.2) <a href="http://www.adafruit.com/products/73">TV-B-Gone kit</a> is still available at Adafruit.  
  
I am currently working on a new (V2) TV-B-Gone kit. I am now on the fifth iteration, using a small-form ESP32 board, making it easier to solder, and easier to re-program for total beginners. This new version also uses a MOSFET, which allows for fewer parts, and allows for a longer range for turning off TVs in public places! 

This r5 version of the kit includes an IR Receiver for learning new IR codes -- but the firmware is not yet implemented.  Once it is implemented, it will be included here on Github, and everyone who wants to can update their kit to add this feature.
  
Photo of a completed current (fifth) draft of the kit, for giving workshops:  
<img width="2021" height="1636" alt="33_Done" src="https://github.com/user-attachments/assets/82052aa2-2336-4781-bfeb-64ecf5141bd1" />

## Project Info  
  
Imagine a dystopian future, filled with monitors, marketing at us everywhere we go. Sadly, we are living that future now. This kit is super useful, not only for yourself, but for everyone! And while maybe that's dramatic, the TV-B-Gone is perfect for playing pranks on your friends during the Super Bowl or getting some peace and quiet during dinner.  
  
The TV-B-Gone is a kit that, when soldered together, allows you to turn off almost any television within 50 meters or more.  It works on 285 total power codes - 143 American/Asian and another 142 European/African codes.  You can select which zone with a slide push.  The codes are up to date, and very well tested!  
<img width="1800" height="1350" alt="TV-B-Gone_turning_TVs_off_graphic" src="https://github.com/user-attachments/assets/e1758c44-abcb-499a-b5c6-1da04a4d4314" />  
  
This is an unassembled kit which means that soldering is required - but it's very easy and a great introduction to soldering in general.  The kit is powered by 3x AA batteries - that aren't included - and the output comes from 2x narrow beam IR LEDs and 2x wide-beam IR LEDs.  
  
The TV-B-Gone covers almost any television from the brands listed below, including the latest LCDs -- almost every TV that you will see in public places!  
  
Here is a (partial) list of the brands of monitors that the TV-B-Gone kit V2 will turn off!  
  
Acer, Admiral, Aiko, Alleron, Anam National, AOC, Apex, Baur, Bell&Howell, Brillian, Bush, Candle, Citizen, Contec, Cony, Crown, Curtis Mathes, Daiwoo, Dimensia, Electrograph, Electrohome, Emerson, Fisher, Fujitsu, Funai, Gateway, GE, Goldstar, Grundig, Grunpy, Hisense, Hitachi, Infinity, JBL, JC Penney, JVC, LG, Logik, Loewe, LXI, Majestic, Magnavox, Marantz, Maxent, Memorex, Mitsubishi, MGA, Montgomery Ward, Motorola, MTC, NEC, Neckermann, NetTV, Nikko, NTC, Otto Versand, Palladium, Panasonic, Philco, Philips, Pioneer, Portland, Proscan, Proton, Pulsar, Pye, Quasar, Quelle, Radio Shack, Realistic, RCA, Samsung, Sampo, Sansui, Sanyo, Scott, Sears, SEI, Sharp, Signature, Simpson, Sinudyne, Sonolor, Sony, Soundesign, Sylviana, Tatung, TCL, Teknika, Thompson, Toshiba, Universum, Viewsonic, Wards, White Westinghouse, Zenith  
  
## MicroPython firmware

A [MicroPython module and installation guide](firmware/micropython/README.md)
are available for the ESP32-C3 Super Mini kit, with the same NA/EU code database,
button controls and hardware-timed IR transmission.

From this directory, run `just setup` once and `just devices` to find the board.
Follow the installation guide to download MicroPython v1.29.0, then run
`just flash PORT IMAGE.bin` to erase the board and install it. Run
`just upload PORT` to build, copy the application files and restart the board.
For later application updates, run `just upload PORT` again. Run `just` to list
all commands.

## Future Ideas/Plans  
  
* Implement firmware for making use of the included IR receiver for learning new OFF-Codes
* Implement my own IR receiver hardware for better characterizing all IR remote control codes
* Add Espressif-IDF support, with a button that works on any browser that supports WebUSB  
* Use the ESP32 web-browser interface for TV-B-Gone users to share new OFF-Codes  
* Maybe make use of the ESP32's BLE abilities and create an app for smartphones to use (though, at this point I'm not sure what for)  
  
