# [SCREEN]

> {The brain you can see.} Screen is the one part that thinks and speaks. Everything else in the system is a body it plugs into.

*Tech project. Started 2026-12-08 from JA's system write-up. Status: **Concept**. Nothing bought, built or changed.*
*Sibling projects (separate threads, separate folders): //CONNECTION SYSTEM//, [LIGHT], software.*

> **Update 2026-12-08 (11:50 UTC), [LIGHT] v3:** Light is now an A5 **HUB75 P2 64x64 panel with its own ESP32-S3** (v3 in /mnt/project-files/light/light.md). It works standalone as a white light box.
> - **Screen no longer drives LEDs.** // pin 3 is unused. The 330 ohm on GPIO 13 and the FastLED power cap are no longer needed.
> - **Screen sends commands over I2C** on // pins 4/5 (Screen is master, Light's S3 is the slave): fill colour, draw shape/frame. Light renders them.
> - Screen still docks top left and gets 5 V on pin 1.
> - The WS2812B section below is history (option B), kept for reference.
> - The command format belongs to the software project. Screen only needs to be the master with pull-ups (already in the GPIO map).

---

## 1. What [SCREEN] is

{PRODUCT DESCRIPTION}/
{e-ink esp-32 comms device}
{HOUSES COMMUNICATION SOFTWARE}
{connection comms} {wifi comms} {offline comms}

{FEELING}/ {ADAPTIVE}

**Full vision** (JA's feature list)/
- ON/OFF button
- Internal battery
- 'usb out'/ charge in and 'data in/out'
- 2 buttons
- 1 LIDAR *(JA wrote "IDAR"; I read it as LIDAR)*
- Desktop app link/ offline features, online features, temporary files sent to the ESP

**Proof of concept** (what we build first)/
- Locks onto the **top left of the [LIGHT] tablet**.
- **Only works connected.** Power comes in through //, so no battery, no on/off, no USB on Screen yet.
- // in the PoC is an exposed connection poking through the lock, held with electrical tape.
- Screen's job: be the **brain and readout** for [LIGHT]. It holds the ESP32, shows state on the e-ink, and takes input from the 2 buttons.

### Readings I took (where JA's words could go two ways)

| Question | Reading I took | Why |
|---|---|---|
| Is Screen the brain of [LIGHT], or does [LIGHT] have its own chip? | **Screen is the brain.** One ESP32 in the whole PoC. | "Screen only works connected" + "minimum soldering". One chip = one program, fewer parts. |
| What is "the tablet"? | The [LIGHT] light box (the animator's drawing surface). | Screen "connects to the top left of the tablet". |
| "LIDAR left or right side, 6, detachable" | Belongs to [TOUCH] later (6 sensors?), not to Screen's PoC. | Unclear. **Asking JA.** |
| What does Screen's 1 LIDAR do? | Parked for the PoC. | Nothing in the PoC needs it. **Asking JA.** |

---

## 2. Honest limits (facts that shape the design)

1. **E-ink is slow on purpose.** A Waveshare 2.9" black/white panel lists a ~3 s refresh; partial refresh is faster and flicker-free but needs a full refresh every few updates ([Waveshare manual](https://waveshare.com/wiki/2.9inch_e-Paper_Module_Manual)). Three-colour (red/yellow) panels are typically much slower and often have no partial refresh: check which one you have. **So Screen is a readout (mode, colour, shape, status), not a live preview.** Instant feedback has to come from [LIGHT] itself. That fits the system: Screen tells you, Light shows you.
2. **E-ink keeps its image with no power.** Unplug Screen and the last frame stays. Good: it can show "DISCONNECTED" or the last state as it's pulled off.
3. **The e-ink uses 6 signal pins + power** (SPI: DIN, CLK, CS, DC, RST, BUSY). Buttons use 2 more. Leaves plenty of ESP32 pins.
4. **Screen must never carry LED power.** A panel of LEDs can draw amps. Only logic power (a few hundred mA at most) and data cross into Screen. LED power stays inside [LIGHT].
5. **Tape is fine for a PoC, not for anything that moves.** A taped joint will work on a bench and fail when you snap Screen on and off. Expected; the magnetic // comes later.
6. **ESP32 gotcha for later:** if any pot/analog input is added, put it on ADC1 pins. ADC2 pins stop reading while WiFi is on ([Adafruit ESP32 FAQ](https://learn.adafruit.com/adafruit-huzzah32-esp32-feather/esp32-faq)).

---

## 3. What [SCREEN] needs from the other projects

Stated as needs, not designs. Each sibling owns its own answer.

**From //CONNECTION SYSTEM//**: *agreed v0 (2026-12-08). Source of truth: [connection-system.md](../connection-system/connection-system.md)*
- 5-pin magnetic pogo pair, 0.1" pitch (reference: Adafruit 5359; its magnets repel if reversed).
- Pins, left to right looking at Light's side:
  1. **5V**: Light to Screen, logic power only. Screen adds a **1N5819 Schottky diode** on its 5V input so USB can't back-feed Light.
  2. **GND**
  3. **LED data**: Screen to Light, 3.3 V, with a **330 ohm series resistor on Screen's side**. The level shifter sits on Light's side.
  4. **SDA** and 5. **SCL**: I2C, Screen is master, 100 kHz, **4.7k pull-ups on Screen**. Not used in the PoC.
- Lock: a printed corner dock at Light's top left (a pocket with a lip, the connector half in the pocket wall, two 10x3 mm disc magnets). Screen drops in and snaps down. **Screen's shell must match the dock.**
- Screen's extra parts list, from this: 1x 1N5819, 1x 330 ohm, 2x 4.7k, the Screen half of the pogo pair.

**From [LIGHT]**: *option B, parked pending JA (see update at top). Agreed 2026-12-08. Source: /mnt/project-files/light/light.md*
- Screen's ESP32 drives Light's LEDs directly over pin 3 (one data pin, about 15 ms per frame).
- **WS2812B, GRB order, 512 LEDs**: two 8x32 flexible panels chained into a **32 x 16 grid** (320 x 160 mm, 10 mm pitch), serpentine wiring. Firmware maps xz to an LED index.
- LED power comes from Light's battery and never passes through the plug. Firmware **must** cap it: `FastLED.setMaxPowerInVoltsAndMilliamps(5, 2500)`. Uncapped all-white is 17 to 27 A.
- Light's side of pin 3: 74AHCT125, 330 ohm, 10k pull-down. *Note: the connection spec also puts a 330 ohm on Screen's side. Two in series is harmless at this length; drop one when the final solder happens.*
- Full size (120 x 67 at 1 cm, 8,040 LEDs) is parked: needs mains power and parallel outputs.

**From software**
- PoC firmware lives on Screen's ESP32: read 2 buttons → change mode/colour → draw on e-ink → drive LEDs.
- Later: desktop app sends temporary files (shapes, palettes) to Screen over USB or WiFi. Screen needs a place to store them (ESP32 flash holds a few MB).

### GPIO map: provisional (assumes a classic ESP32-WROOM-32 DevKit; confirm once JA names the board)

| Use | GPIO | Note |
|---|---|---|
| e-ink CLK | 18 | VSPI |
| e-ink DIN (MOSI) | 23 | VSPI |
| e-ink CS | 5 | the usual GxEPD2 wiring |
| e-ink DC | 17 | not free on WROVER boards (PSRAM) |
| e-ink RST | 16 | not free on WROVER boards (PSRAM) |
| e-ink BUSY | 4 | |
| Button A | 32 | INPUT_PULLUP, press = LOW |
| Button B | 33 | INPUT_PULLUP, press = LOW |
| // pin 3 LED data | 13 | through 330 ohm |
| // pin 4 SDA | 21 | 4.7k pull-up to 3.3 V |
| // pin 5 SCL | 22 | 4.7k pull-up to 3.3 V |
| Dock sense (// pin 1, 5V) | 35 | input only, ADC1 (works with WiFi). Divider 10k top / 20k bottom: 5 V in gives 3.3 V. Under about 1 V means undocked |

On an S3, C3 or an e-ink combo board, this table changes.

---

## 4. Steps for beginning (JA's pipeline, Screen only)

| CONCEPT | AQUIRE ITEMS | FRAME CONCEPT | ASSEMBLE AND SOLDER | FINAL FRAME | FINAL SOLDER |
|---|---|---|---|---|---|
| WORDS: mostly done (JA's write-up) | Esp-32 ✓ on hand | Print a rough shell sized to the real e-ink + board | Wire e-ink + 2 buttons to ESP32 | Lock shape that fits the tablet's top left | Neat wiring, // contacts |
| MOODBOARD: **JA** | E-ink ✓ on hand | Test fit on the tablet's top left corner | Run PoC firmware: buttons change a colour, e-ink shows it | | |
| SKETCH: **JA** | Buttons ✓ on hand | Hole/slot for // to poke through | Tape // to [LIGHT], drive real LEDs | | |
| MODEL ROUGH: box around the measured parts | LIDAR ✓ (parked) | | | | |
| | **Bench test:** each part works on its own | | | | |

Words, moodboard and sketch are creative calls: JA's, never AI's.

**The one next action:** plug the ESP32 into your computer by USB and tell me the name printed on the board (or send a photo of both sides of the ESP32 and the e-ink). With that I write the bench-test code, and the e-ink shows its first words.

### Bench test (inside AQUIRE ITEMS: you only "have" a part once it works)
1. ESP32 alone: blink its LED from Arduino IDE. Proves board, cable, driver.
2. E-ink: draw "SCREEN" on it. Proves wiring + library (GxEPD2, GPL-3.0, standard for these panels).
3. 2 buttons: each press prints to the computer.
4. Measure the e-ink module and the ESP32 board with calipers → those numbers are the rough model.

---

## 5. What I need from JA

1. **ESP32 board name** (printed on it, or a photo). DevKit, S3, C3 and e-ink-combo boards all wire differently.
2. **E-ink model**: size and colours (sticker on the back or the listing). Black/white or three-colour changes everything in §2.1.
3. **LIDAR model**, and what you picture Screen's LIDAR doing.
4. **What should Screen show** in the PoC? (Your call: mode, current colour, shape name, connection status...)

---

## 6. Later, not now
- Battery, on/off, USB-C charge/data (full vision): needs a charge board (e.g. TP4056-type for one Li-ion cell) and a power switch. Adds weight and heat inside a printed shell.
- WiFi/offline split, desktop app link (software project).
- [TOUCH] + [SCREEN] stack, [XYZ] + [TOUCH].
