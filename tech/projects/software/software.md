# [SOFTWARE]

> {One language, three ways to deliver it.}
> The software is a single small message language that every device speaks. {connection comms}, {wifi comms} and {offline comms} are not three systems: they are three ways of carrying the same messages (a cable, the air, a file saved on the device).

*Tech project. Started 2026-12-08 from JA's system write-up. Status: **Concept**. No code written. Nothing gets built until JA has reviewed this (Tech rule 6).*
*Sibling projects (separate threads, separate folders): [//CONNECTION SYSTEM//](../connection-system/connection-system.md), [SCREEN](../screen/screen.md), [LIGHT](../../light/light.md). Notation: [FORMAT.md](../FORMAT.md).*

---

> **Update 2026-12-08, [LIGHT] v2:** the [LIGHT] thread now recommends a bought, plain USB light pad with its own dimmer (JA: "the [light is just a light box]"). Pin 3 goes unused. The addressable 32 × 16 grid is **option B**, and JA is choosing.
> **What that means for software:** with a plain pad, the software can't set colour, shapes or brightness on [LIGHT]. The proof of concept shrinks to [SCREEN] status, the buttons, and the node map showing [LIGHT] as `docked · manual`. Everything below about `fill`, `frame`, scenes on the light and the power cap applies **only if JA picks option B**. Nothing else in the plan changes.

## 1. The whole/

```
 [COMPUTER APP]  ......USB (later wifi)......  [SCREEN]  //  [LIGHT]
 paint colours/shapes                          esp32       pin 1-2  5V, GND  (power UP from Light)
 save scenes                                   e-ink       pin 3    LED data (data DOWN to Light)
 send temp files                               2 buttons   pin 4-5  I2C      (spare: TOUCH, XYZ)
```

Two pieces of software and one shared language:

| Piece | Runs on | Job |
|---|---|---|
| **Firmware** | the ESP32 inside [SCREEN] (the only chip in the proof of concept) | Drives [LIGHT]'s LEDs on pin 3, shows state on the e-ink, reads the 2 buttons, stores temp files, talks to the app |
| **App** | your computer | Where you paint colour zones, save scenes and send them down |
| **The language** | both | A short list of messages: `hello`, `fill`, `frame`, `save`, `play`, `ping` (§6) |

[TOUCH] and [XYZ] are not built now. They join later as new message types and as devices found on the I2C pins, without rewriting what exists.

## 2. Readings I took/

Shared with the sibling projects, so all four read JA the same way:

- **"screen only works connected"** → [SCREEN] runs only when docked on [LIGHT]: it has no battery yet and takes its power from pin 1. (The battery and ON/OFF in [SCREEN]'s full feature list come later.)
- **The computer is optional in the proof of concept.** Docked, [SCREEN] works on its own with the 2 buttons and a built-in colour palette. Plug the ESP32 board's own USB port into the computer and the app adds painting and saved scenes. That USB port is on the ESP32 board already and is needed anyway to load the firmware.
- **{offline comms}** → playing back files saved on the device. **{wifi comms}** → the app talks to [SCREEN] over home wifi. **{connection comms}** → USB and the //.
- **"online / offline features" of the app** → offline = works with no internet (everything the light box needs). Online = only the wifi link to the device for now. No cloud account or internet service is planned.
- **Panel size** → the proof of concept is **not** the 120/67.5 panel. Per [LIGHT]: two flexible 8×32 WS2812B panels chained = **512 LEDs, a 32 × 16 grid** (320 × 160 mm, 10 mm pitch, GRB order). The full 120/67.5 panel is parked (it needs mains power and parallel outputs).

## 3. What the software has to do/

### [SCREEN] firmware/
- On boot (= docking): show `[SCREEN] // [LIGHT]` on the e-ink and light the panel with the last colour.
- 2 buttons: **A** = next colour or scene, **B** = brightness. Final mapping is JA's call.
- Drive [LIGHT] on pin 3: a full colour, or a low-res picture of colour zones.
- **Cap LED brightness in software** to what [LIGHT]'s battery and wiring can give (§5.3).
- Scan the I2C pins (4, 5) on boot and list what it finds. Empty in the proof of concept; this is where {ADAPTIVE} starts.
- I2C rules (// v0 decisions 11–15): known addresses **0x30 = [TOUCH], 0x31 = [XYZ], 0x32 = a future [LIGHT] chip**; 0x29 is never used. Bus at 100 kHz by default, 400 kHz allowed.
- Hot-plug: **bus recovery** (clock out a stuck bus) and a **re-scan whenever a device appears or disappears**. Pin 3 belongs to [LIGHT] only; later devices daisy-chain all 5 pins and are found by address.
- Talk to the app over USB when one is plugged in; heartbeat shows `APP CONNECTED` / no app.
- Store scenes (the "temporary files") in flash, so buttons can play them without the computer.

### [COMPUTER APP]/
- Connect to [SCREEN] with one click.
- A **grid the shape of the LED panel**: pick a colour, fill zones, rough shapes, or drop in an image that's shrunk to the grid.
- Live: what you paint appears on [LIGHT] straight away.
- Save scenes and send them down.
- Later: update the firmware from the same page ("easily updated").

## 4. The proof of concept/ ([SCREEN] // [LIGHT])

**Done looks like:** dock [SCREEN] on [LIGHT]; the e-ink wakes; press A and the light box goes from warm orange to cool blue under your paper. Plug in the laptop, open the app, paint a blue zone top-left: a soft blue glow appears there. Unplug the laptop and the scene stays, ready on button A.

**In:** colour fill, button palette, e-ink status, power cap, I2C scan, then the app with zones and saved scenes.
**Out (not blocked, just later):** wifi, [SCREEN] battery, LIDAR, [TOUCH], [XYZ], triggering the iPhone camera mount.

## 5. Truths/ (where it's hard, or won't work as written)

1. **Shapes need addressable LEDs.** The // assumes WS2812/SK6812-type strips. If [LIGHT]'s strips turn out to be plain RGB (4 pins: +12V / R / G / B), the panel can show **one colour at a time**, never shapes, and pin 3 can't drive them.
2. **Shapes will be soft.** Through a diffuser at 10 mm LED spacing on a 32 × 16 grid, a "shape" is a glowing zone with blurry edges. Good for colour blocking (warm here, cool there), not line detail. That fits the goal of faster blocking, but know it before building.
3. **Power is capped in software.** 512 LEDs at full white could pull ~25–30 A. The firmware caps at **5 V, 2,500 mA** (FastLED's power limit) until [LIGHT] confirms the battery. So full white will look dimmer than the LEDs can go; colours look fine. LED power never crosses the //, which is right.
4. **One data line is plenty now, not later.** Each LED takes ~30 µs of data: 512 LEDs ≈ 15 ms, so ~60 refreshes a second. The parked 120/67.5 panel (~4,800 LEDs) would drop to ~7 a second and need ~250 A at full white: that's why it's parked.
4b. **The panels snake.** LED order zig-zags back and forth inside each 8×32 panel, so the firmware maps grid position ('xz') to LED number. The app only ever thinks in a clean 32 × 16 grid.
5. **E-ink is slow.** [SCREEN] is a readout, not a preview. The live preview is the app and [LIGHT] itself.
6. **The app won't run in Safari.** My pick is a web page that talks to USB (Web Serial): **Chrome, Edge, and Firefox from version 151**, not Safari. On a Mac, use Chrome.
7. **Docked or not.** With USB plugged in, [SCREEN] can run undocked. [SCREEN] adds a dock-sense pin (GPIO 35 reading // pin 1), so the firmware knows and the e-ink can say `UNDOCKED`.

## 6. The language/ (first sketch)

One message per line, as JSON: plain readable text, easy to debug by eye. Pixel data travels base64 inside `frame`; if that's ever too slow it becomes binary without renaming anything.

```
app → screen   {"t":"hello"}
screen → app   {"t":"hello","dev":"SCREEN","fw":"0.1","mods":["LIGHT"],"i2c":[],"grid":[32,16]}
app → screen   {"t":"fill","rgb":[255,140,0]}
app → screen   {"t":"frame","w":32,"h":16,"px":"<base64 rgb>"}
app → screen   {"t":"save","name":"shot04_warm","frame":{...}}
app → screen   {"t":"play","name":"shot04_warm"}
app → screen   {"t":"ping"}                       every 1 s; silence = no app
screen → app   {"t":"btn","id":"A"}
screen → app   {"t":"status","bright":40,"scene":"shot04_warm"}
```

Later devices add their own messages (`{"t":"touch","x":..,"z":..}`, `{"t":"xyz",...}`). The `mods` and `i2c` lists in `hello` are {ADAPTIVE}: [SCREEN] says what's attached, and the app shows only the tools that fit.

## 7. Stack/ (recommended, with licences)

| Piece | Choice | Why | Licence |
|---|---|---|---|
| Firmware framework | **Arduino on ESP32**, with Arduino IDE 2 or PlatformIO | Biggest pool of examples for e-ink + LEDs | Arduino-ESP32 core: LGPL-2.1 |
| E-ink driver | **GxEPD2** | Supports most Waveshare / Good Display panels | **GPL-3.0**: fine for personal use. If the device is ever sold, the firmware must be open-sourced or the driver swapped |
| LED driver | **FastLED** | Addressable LEDs, built-in power limit | MIT |
| Messages | **ArduinoJson** | Reads and writes §6 | MIT |
| Files on device | **LittleFS** (built in) | Stores scenes for {offline comms} | part of ESP32 core |
| App | **One web page + Web Serial**, kept in this folder | No install, Windows and Mac, HTML/JS, works offline once saved. Can become a desktop app (Tauri) later | ours |
| Firmware updates | **ESP Web Tools** | Flash the ESP32 from a button on a web page | Apache-2.0 |

## 8. What the software needs/

### From JA/
1. **ESP32 board**: exact model (a photo is enough). ESP32-S3 has built-in USB and more memory; a classic ESP32 also works.
2. **E-ink panel**: size, colours (black/white, 3-colour, full colour) and the label on its ribbon or driver board.
3. **Your computer(s)**: Windows, Mac, or both.

### From //CONNECTION SYSTEM/ (agreed v0 + decisions 11–15, nothing more needed now)
- Pin 3 = LED data, Screen → [LIGHT] only, 3.3 V. Pins 4/5 = I2C, Screen master, 100 kHz (400 allowed), addresses 0x30/0x31/0x32. Pins are fixed; changes happen in software. ✓

### From [SCREEN]/ (answered 2026-12-08, provisional: assumes a classic ESP32-WROOM-32 DevKit)
| Signal | GPIO |
|---|---|
| e-ink CLK / DIN / CS / DC / RST / BUSY | 18 / 23 / 5 / 17 / 16 / 4 |
| Button A / B (INPUT_PULLUP, press = LOW) | 32 / 33 |
| // pin 3 LED data | 13 |
| // pin 4 SDA / pin 5 SCL | 21 / 22 |
| Dock sense (// pin 1 via 10k/20k divider, ADC1) | 35: ~3.3 V docked, under ~1 V undocked |

Changes if JA's board is an S3, C3 or combo board.

### From [LIGHT]/ (answered 2026-12-08)
- WS2812B, GRB, two 8×32 panels chained → 32 × 16 grid, snaking wiring. ✓
- Power cap 5 V / 2,500 mA for now; [LIGHT] revises it when JA sends the battery spec. (open)

## 9. The node map/ (the app's opening screen) {JA, 2026-12-08}

> {What's plugged in draws itself.}

Mock: [node-map-mock.html](node-map-mock.html) (open in a browser, press the buttons along the bottom to "plug in" devices) · still: [node-map-mock.png](node-map-mock.png)

**Reading I took:** "the main opening of the screen" = the **app's** first view on the computer. The 296 × 128 e-ink can't host a node editor you drag around, so [SCREEN] shows a small echo of it instead (the {STACK} direction in [screen-ui](../screen-ui/screen-ui.md)). *If you meant the e-ink itself, tell me.*

How it works/
- **Nodes are devices.** They appear and vanish by themselves: [APP] when USB says `hello`, [LIGHT] from the dock-sense pin, [TOUCH] and [XYZ] from the I2C scan (0x30, 0x31) that re-runs on every plug and unplug.
- **Two kinds of line.** `//` = physical, drawn automatically, not editable. Blue = **flow**: what drives what. Drag from an output to an input to link, click a link to remove it.
- **Stacks set the defaults.** When devices appear, the usual links are made for you: 2D `// [LIGHT] // [TOUCH] //` links [TOUCH] 'xz' → [LIGHT] colour (your colour wheel); 3D links [TOUCH] 'xz' → [XYZ] view. The title reads in your own notation.
- **The map is a file.** It's saved and sent down to [SCREEN] (one of the "temporary files"), so the links keep working with the laptop unplugged.
- **[SCREEN]'s firmware becomes a small router:** it reads the map and passes each output to the inputs it's linked to.

New messages/
```
screen → app   {"t":"attach","dev":"TOUCH","i2c":"0x30"}
screen → app   {"t":"detach","dev":"TOUCH"}
app → screen   {"t":"graph","links":[["TOUCH","xz","LIGHT","colour"],["SCREEN","A","LIGHT","colour"]]}
```

Truths/
1. **Every flow runs through [SCREEN].** Devices don't talk to each other directly; the map shows logic, not wires. That's fine, and it's what makes the links changeable in software.
2. **Only devices that announce themselves can appear by themselves.** [TOUCH] and [XYZ] will have chips, so they answer the I2C scan. [LIGHT] has no chip, so the firmware only knows "something powered me on the //". That's [LIGHT] in v0, but it can't tell two kinds of light apart.
3. **If [LIGHT] becomes a plain eBay panel with no data input**, its node shows as `docked · manual`, with no inputs. The app can't set its colour, and colour/shape features wait. I've asked the [LIGHT] thread which way it's going.

Stack/: the mock is plain SVG and JS, no library. If the real map grows, **Rete.js** (MIT) or **LiteGraph.js** (MIT) are ready-made node editors.

## 10. Files/

```
tech/projects/
  FORMAT.md            notation (shared)
  connection-system/   the //
  screen/              [SCREEN]
  light/               [LIGHT]
  software/            this project: software.md, node-map-mock.html/.png; firmware/ and app/ added at ACQUIRE ITEMS
```

---

## STEPS(TBC)

| CONCEPT | AQUIRE ITEMS | FRAME CONCEPT | ASSEMBLE AND SOLDER | FINAL FRAME | FINAL SOLDER |
|---|---|---|---|---|---|
| This file | Arduino IDE 2 (or PlatformIO) + Chrome installed | **Bench hello**: e-ink shows `[SCREEN]`, buttons print, one LED strip lights | **Standalone PoC**: docked → buttons cycle a colour palette on [LIGHT], power cap, I2C scan | **App**: opens on the node map; paint zones live over USB | **Saved scenes**: app saves, buttons play them with the laptop gone ({offline comms}) |
| JA confirms §2 and sends the parts in §8 | Blink sketch flashed: proves board + cable | | Works on the taped test wiring first | Blocking test under real paper | |
| | | | | | later: {wifi comms}, then {ADAPTIVE} detection for [TOUCH] / [XYZ] |

## Beginning/

**First next action (JA):** send a photo or link of the ESP32 board and the e-ink panel. Every line of code after that depends on those two names.

Then, in order: (1) install Arduino IDE 2, (2) flash a blink test, (3) Tech writes the bench-hello sketch for your exact board and panel.

## Sources
- Web Serial in Firefox 151: https://hacks.mozilla.org/2026/05/web-serial-support-in-firefox/ · support table: https://caniuse.com/web-serial
- ESP Web Tools (Apache-2.0): https://github.com/esphome/esp-web-tools
- GxEPD2 (GPL-3.0): https://github.com/ZinggJM/GxEPD2
- FastLED (MIT): https://github.com/FastLED/FastLED
- ArduinoJson (MIT): https://github.com/bblanchon/ArduinoJson
- WS2812 timing: 24 bits × 1.25 µs ≈ 30 µs per LED (WS2812B datasheet), so 4,800 LEDs ≈ 145 ms per refresh on one line
