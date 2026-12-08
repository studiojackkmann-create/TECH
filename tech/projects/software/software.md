# [SOFTWARE]

> {One language, three ways to deliver it.}
> The software is a single small message language that every device speaks. {connection comms}, {wifi comms} and {offline comms} are not three systems: they are three ways of carrying the same messages (a cable, the air, a file saved on the device).

*Tech project. Started 2026-12-08 from JA's system write-up. **v3** (matches [LIGHT] v3: A5, 64 × 64 HUB75, its own ESP32-S3). Status: **Concept**. No code written. Nothing gets built until JA has reviewed this (Tech rule 6).*
*Sibling projects (separate threads, separate folders): [//CONNECTION SYSTEM//](../connection-system/connection-system.md), [SCREEN](../screen/screen.md), [LIGHT](../../../light/light.md), [screen-ui](../screen-ui/screen-ui.md). Notation: [FORMAT.md](../FORMAT.md).*

---

## 1. The whole/

```
 [COMPUTER APP] ....USB / wifi....  [SCREEN]  //  [LIGHT]
 node map (opens here)              esp32         pin 1-2  5V, GND   power UP from Light
 paint, scenes                      e-ink         pin 3    reserved  (unused)
                                    2 buttons     pin 4-5  I2C       commands DOWN to Light (0x32)
                                                                     Light: ESP32-S3 + 64×64 HUB75 panel + 2 buttons
```

Now **two chips, two firmwares, one language:**

| Piece | Runs on | Job |
|---|---|---|
| **[SCREEN] firmware** | the ESP32 in [SCREEN] (the hub) | e-ink status, its 2 buttons, I2C master: finds devices, routes messages between them and the app, holds the node map |
| **[LIGHT] firmware** | the ESP32-S3 in [LIGHT] | Draws on the 64 × 64 panel, brightness cap, its own 2 buttons, stores scenes and images, answers I2C at **0x32**. Works on its own as a white light box |
| **App** | your computer | Opens on the node map. Paint, save scenes, send them down |
| **The language** | all three | Short messages: `hello`, `fill`, `draw`, `scene`, `play`, `ping`, `attach`, `graph` (§6) |

[TOUCH] (0x30) and [XYZ] (0x31) join later the same way [LIGHT] now does: a chip on the I2C pins that answers the scan.

## 2. Readings I took/

- **"screen only works connected"** → [SCREEN] runs only when docked on [LIGHT]: no battery yet, power from // pin 1.
- **[LIGHT] works alone.** With its own chip and buttons it's a white light box with nothing docked. Dock [SCREEN] and it gains colour, shapes and scenes. Plug in the laptop and it gains painting.
- **{offline comms}** → scenes saved on the devices play with no computer. **{wifi comms}** → the app talks over home wifi. **{connection comms}** → USB and the //.
- **"online / offline features" of the app** → offline = works with no internet. Online = only the wifi link to the devices. No cloud account planned.
- **"the main opening of the screen"** → the app's first view is the node map (§9). The e-ink shows a small echo of it.

## 3. What the software has to do/

### [SCREEN] firmware (the hub)/
- On boot (= docking): I2C scan, find [LIGHT] at 0x32, show `[SCREEN] // [LIGHT]` on the e-ink.
- I2C rules (// decisions 11–15): 0x30 [TOUCH], 0x31 [XYZ], 0x32 [LIGHT]; 0x29 never used. 100 kHz default, 400 kHz allowed. **Bus recovery** for a stuck bus, and a **re-scan on every plug and unplug**.
- 2 buttons: e.g. **A** = next colour or scene, **B** = brightness. Final mapping is JA's call (see screen-ui).
- Route: buttons, app and later [TOUCH] → whatever the node map links them to.
- Relay app messages to [LIGHT]; keep the saved node map so links work with the laptop unplugged.
- Heartbeat with the app: shows `+APP` when connected.

### [LIGHT] firmware/
- Drive the 64 × 64 panel with **ESP32-HUB75-MatrixPanel-DMA**.
- **Brightness capped at ~70%** in the library, so full white stays inside a 5 V 3 A power bank (≤15 W).
- Alone: its 2 buttons = on/white and brightness.
- Answer I2C at 0x32 with a short ID (`LIGHT`, grid 64 × 64, firmware version), then take commands.
- Draw from **commands**, not raw pixels (§5.1): fill, shapes, gradients, play a stored scene.
- Store scenes and images in its own flash (the S3 has room for hundreds of 64 × 64 images).
- Its own USB port: firmware updates, and the fast route for sending images from the app (§5.1).

### [COMPUTER APP]/
- **Opens on the node map** (§9).
- A 64 × 64 painting grid matching the panel; a 16:9 frame guide (64 × 36). Pick colour, fill zones, shapes, or drop in an image shrunk to 64 × 64.
- Save scenes and send them down. Later: update both firmwares from the same page.

## 4. The proof of concept/ ([SCREEN] // [LIGHT])

**Done looks like:** switch [LIGHT] on: it glows white under your paper. Dock [SCREEN]: the e-ink wakes and reads `[SCREEN] // [LIGHT]`. Press A: warm orange. Plug in the laptop: the app opens on the node map with both devices, and painting a blue zone top-left shows there. Unplug the laptop: the saved scene stays on A.

**In:** both firmwares, I2C commands, brightness cap, stored scenes, the app with node map and painting.
**Out (not blocked, just later):** wifi, [SCREEN] battery, [TOUCH], [XYZ], camera mount triggering.

## 5. Truths/ (where it's hard, or won't work as written)

1. **I2C is too slow for live video, fine for commands.** A full 64 × 64 colour frame is 8–12 KB. At 100 kHz I2C that's about **1 second per frame**; at 400 kHz about **0.25 s**. So the hub sends **commands** ("fill orange", "circle here", "play scene 4"), which are a few bytes and land instantly, and [LIGHT] draws them itself. Whole images go **once**, are stored on [LIGHT], then played by name. For live painting from the app, the fast route is the app talking to [LIGHT]'s own USB (or later wifi) directly. *Option for the // thread:* pin 3 is free and could carry a one-way fast serial line (about 7 full frames a second) if live images through the dock ever matter.
2. **An ESP32 as an I2C *listener* (slave) is the fiddliest part.** It works on current ESP32 Arduino cores, but with small buffers (messages split into chunks of about 128 bytes) and some timing quirks. I'll prove it on the bench first, before anything else depends on it.
3. **Brightness through paper is unknown.** HUB75 panels are multiplexed, so each pixel is dimmer than a directly lit LED, and we also cap at 70%. [LIGHT]'s first bench test answers this; the software only sets the cap.
4. **Shapes are sharper now.** At 2 mm pitch, through a thin diffuser and paper, shapes and soft lines should read clearly, not just colour zones. Still not pen-line detail.
5. **The lit area is 128 mm square, not full A5.** The app's 16:9 guide is 64 × 36 pixels (128 × 72 mm).
6. **E-ink is slow.** [SCREEN] is a readout, not a preview. The preview is [LIGHT] and the app.
7. **The app won't run in Safari.** Web Serial: Chrome, Edge, Firefox 151+. On a Mac, use Chrome.
8. **Two firmwares to keep in step.** Both report a version in `hello`; the app warns when they don't match.

## 6. The language/

One message per line, as JSON (readable, easy to debug). The same messages go over USB, I2C (in chunks) and later wifi.

```
app → screen     {"t":"hello"}
screen → app     {"t":"hello","dev":"SCREEN","fw":"0.1","mods":[{"dev":"LIGHT","i2c":"0x32","grid":[64,64],"fw":"0.1"}]}
any → light      {"t":"fill","rgb":[255,140,0]}
any → light      {"t":"draw","shape":"circle","x":16,"y":16,"r":10,"rgb":[40,90,255]}
any → light      {"t":"bright","v":60}                          Light caps it at 70 itself
app → light      {"t":"scene","name":"shot04_warm","px":"<base64 64×64>"}   sent once, stored on Light
any → light      {"t":"play","name":"shot04_warm"}
app → screen     {"t":"ping"}                                    every 1 s; silence = no app
screen → app     {"t":"attach","dev":"TOUCH","i2c":"0x30"}  /  {"t":"detach","dev":"TOUCH"}
app → screen     {"t":"graph","links":[["SCREEN","A","LIGHT","colour"],["TOUCH","xz","LIGHT","colour"]]}
screen → app     {"t":"btn","dev":"SCREEN","id":"A"}
```

## 7. Stack/ (with licences)

| Piece | Choice | Licence |
|---|---|---|
| Firmware framework (both) | Arduino on ESP32, Arduino IDE 2 or PlatformIO | Arduino-ESP32 core: LGPL-2.1 |
| E-ink ([SCREEN]) | GxEPD2 | **GPL-3.0**: fine for personal use; if the device is ever sold, open-source the firmware or swap the driver |
| LED panel ([LIGHT]) | ESP32-HUB75-MatrixPanel-DMA | MIT |
| Messages | ArduinoJson | MIT |
| Files on device | LittleFS (built in) | part of ESP32 core |
| App | One web page + Web Serial; node map in plain SVG (Rete.js or LiteGraph.js, both MIT, if it grows) | ours |
| Firmware updates | ESP Web Tools | Apache-2.0 |

## 8. What the software needs/

### From JA/
1. **[SCREEN]'s ESP32 board**: exact model (a photo is enough).
2. **E-ink panel**: size, colours and the label on its ribbon or driver board.
3. **Your computer(s)**: Windows, Mac, or both.

### From //CONNECTION SYSTEM/
- v0 + decisions 11–15 + v3 note adopted: I2C on pins 4/5, Screen master, [LIGHT] at 0x32, pin 3 reserved. ✓
- Open: whether pin 3 stays reserved, or one day becomes a one-way fast serial line Screen → Light (§5.1). Not needed for the proof of concept.

### From [SCREEN]/ (provisional, assumes ESP32-WROOM-32 DevKit)
| Signal | GPIO |
|---|---|
| e-ink CLK / DIN / CS / DC / RST / BUSY | 18 / 23 / 5 / 17 / 16 / 4 |
| Button A / B (INPUT_PULLUP, press = LOW) | 32 / 33 |
| // pin 4 SDA / pin 5 SCL | 21 / 22 |
| Dock sense (// pin 1 via 10k/20k divider, ADC1) | 35 |

GPIO 13 (old LED data) is now free.

### From [LIGHT]/ (v3, answered 2026-12-08)
- 64 × 64 HUB75 P2, 128 × 128 mm, ESP32-S3, I2C 0x32, brightness cap ~70%. ✓
- Open: which S3 board (e.g. Matrix Portal S3), and which GPIOs its 2 buttons and the I2C pins use.

## 9. The node map/ (the app's opening screen) {JA, 2026-12-08}

> {What's plugged in draws itself.}

Mock: [node-map-mock.html](node-map-mock.html) (open in a browser, press the buttons along the bottom to "plug in" devices) · still: [node-map-mock.png](node-map-mock.png)

- **Nodes are devices.** They appear and vanish by themselves: [APP] on USB `hello`; [LIGHT], [TOUCH], [XYZ] from the I2C scan (0x32, 0x30, 0x31), re-run on every plug and unplug. Every device now has a chip that answers, so nothing is added by hand.
- **Two kinds of line.** `//` = physical, drawn automatically, not editable. Blue = **flow**: what drives what. Drag from an output to an input to link; click a link to remove it.
- **Stacks set the defaults.** 2D `// [LIGHT] // [TOUCH] //` links [TOUCH] 'xz' → [LIGHT] colour (your colour wheel). 3D links [TOUCH] 'xz' → [XYZ] view. The title reads in your notation.
- **The map is a file** sent to [SCREEN], so links keep working with the laptop unplugged. [SCREEN]'s firmware is the router that carries them out.
- Every flow runs through [SCREEN]: the map shows logic, not wires. That's what makes links changeable in software.

## 10. Files/

```
tech/projects/
  FORMAT.md            notation (shared)
  connection-system/   the //
  screen/              [SCREEN]
  software/            this project: software.md, node-map-mock.html/.png
                       firmware/screen/, firmware/light/ and app/ added at ACQUIRE ITEMS
light/                 [LIGHT] (project files root)
```

---

## STEPS(TBC)

| CONCEPT | AQUIRE ITEMS | FRAME CONCEPT | ASSEMBLE AND SOLDER | FINAL FRAME | FINAL SOLDER |
|---|---|---|---|---|---|
| This file | Arduino IDE 2 + Chrome. Blink on both boards | **Bench hello**: Light's panel shows a test pattern at the 70% cap; Screen's e-ink says `[SCREEN]` | **I2C link**: Screen finds Light at 0x32 and sends `fill` / `draw` / `play`; buttons on both | **App**: opens on the node map; paint and store scenes on Light | **Standalone**: scenes and links play with the laptop gone ({offline comms}) |
| JA confirms §2, sends §8 | | Brightness-through-paper test (with [LIGHT]) | Works on taped wiring first | Blocking test under real paper | |
| | | | | | later: {wifi comms}, then [TOUCH] / [XYZ] |

## Beginning/

**First next action (JA):** send a photo or link of [SCREEN]'s ESP32 board and the e-ink panel.

Then: (1) install Arduino IDE 2, (2) blink both boards, (3) Tech writes the two bench-hello sketches, starting with [LIGHT]'s panel test, because brightness through paper is the biggest unknown.

## Sources
- ESP32-HUB75-MatrixPanel-DMA (MIT): https://github.com/mrcodetastic/ESP32-HUB75-MatrixPanel-DMA
- Waveshare P2 64×64 (≤15 W, 5 V 3 A): https://waveshare.com/RGB-Matrix-P2-64x64.htm
- Web Serial in Firefox 151: https://hacks.mozilla.org/2026/05/web-serial-support-in-firefox/ · https://caniuse.com/web-serial
- ESP Web Tools (Apache-2.0): https://github.com/esphome/esp-web-tools
- GxEPD2 (GPL-3.0): https://github.com/ZinggJM/GxEPD2
- ArduinoJson (MIT): https://github.com/bblanchon/ArduinoJson
- I2C time: 64 × 64 × 3 B = 12,288 B × 9 bits ÷ 100,000 bit/s ≈ 1.1 s (≈ 0.28 s at 400 kHz), before protocol overhead
