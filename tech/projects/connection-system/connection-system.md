# [//CONNECTION/////////SYSTEM//]

**One plug for every device: power goes up, data comes down.**
Light feeds Screen with power; Screen tells Light what to show. The same plug, in the same printed dock, will later take [TOUCH] and [XYZ].

*Tech, 2026-12-08. Status: v0, accepted by the Light thread (PoC panel: 512 WS2812B, 32×16, capped at 2.5 A, see /mnt/project-files/light/light.md). Earlier status: v0 proposal for the proof of concept [SCREEN] // [LIGHT]. Nothing bought or built.*

> **Update 2026-12-08, Light v3 (current):** Light is now an A5 body with a HUB75 P2 64×64 panel (128 × 128 mm, ≤15 W) driven by **its own ESP32-S3**. **The plug is unchanged.** Pins 1–2 power Screen. Pin 3 is reserved. **Pins 4–5 carry Screen's commands over I²C to Light's ESP32-S3, which is a peripheral at address 0x32** (the slot already reserved for a LIGHT chip). Light's buttons wire to its own ESP32, so the PCF8574 / 0x20 idea is dropped. The panel's ~3 A at 5 V stays on Light's battery, off the plug. This supersedes the v2 note below and decision 5 (Screen is no longer the only chip; it is the I²C master). See /mnt/project-files/light/light.md, v3.

> **Superseded. Update 2026-12-08, Light v2:** JA now wants Light to be "just a light box". Light thread recommends a bought USB light pad on a battery (A3 shortlist, 495 × 380 × 5 mm). **The plug is unchanged.** Pins 1–2 still power Screen. **Pin 3 is reserved** (used only if JA picks the programmable option B). The dock clips onto the bought pad. If Light gets JA's 2 buttons, they reach Screen over pins 4–5 through an I²C GPIO expander (e.g. PCF8574 at **0x20**), which needs no chip or firmware inside Light. See /mnt/project-files/light/light.md, v2.

---

{PRODUCT DESCRIPTION}/:
{ A magnetic 5-pin dock that every device shares }
Features/:
Magnetic/
- off-the-shelf magnetic pogo connector; magnets repel if it's put on backwards
- two extra disc magnets in the print for the snap and the hold
Minimum soldering/
- 10 joints in total: 5 wires on each connector half. Nothing else.
Easily snapped into parts/
- the dock is one printed part that screws or glues onto any device
Easily updated/
- the pins are fixed; what they *say* is software, so it changes without new hardware
Communicates everything needed/
- '5V' and 'GND' up, 'LED data' down, 'SDA'/'SCL' spare for the next devices

---

## Decisions the other threads depend on (v0)

| # | Decision | Value |
|---|---|---|
| 1 | Connector | 5-pin magnetic pogo pair, 0.1" (2.54 mm) pitch. Reference part: **Adafruit 5413, straight, five contacts** (changed 2026-12-08 with the Light frame thread: Screen drops straight down, so the pins must face up from the pocket floor and press along their axis). Same family as the right-angle Adafruit 5359 (~AU$11 a pair at Core Electronics; generic 5-pin magnetic pairs are cheaper on AliExpress). |
| 2 | Pinout, left to right, looking at the Light side | **1 = 5V** · **2 = GND** · **3 = LED** · **4 = SDA** · **5 = SCL** |
| 3 | Bus voltage | **5 V** from Light to Screen. Screen makes its own 3.3 V with its ESP32 board's regulator. |
| 4 | Logic level | **3.3 V** on pins 3, 4, 5. |
| 5 | Who's the brain (PoC) | **Screen's ESP32.** Light has no microcontroller in JA's parts list, so Screen drives Light's LEDs directly down pin 3. |
| 6 | Pin 3 'LED' | WS2812/SK6812-style addressable LED data, Screen → Light. Light shifts it to 5 V (74AHCT125 or Adafruit Pixel Shifter) at its end. 330 Ω resistor in series on Screen's side. 10 kΩ pull-down on Light's side so LEDs stay quiet when unplugged (Light, accepted 2026-12-08). |
| 7 | Pins 4–5 'SDA'/'SCL' | I²C, Screen is master, 100 kHz, 4.7 kΩ pull-ups on Screen. **Unused in the PoC**; reserved so TOUCH, XYZ or a future Light chip can join without a new plug. |
| 8 | LED power | **Never through the connector.** Light's LEDs run from Light's battery directly. The connector only carries Screen's power (well under 1 A). |
| 9 | Back-feed | A Schottky diode (e.g. 1N5819) on Screen's 5V pin, so plugging USB into Screen while docked can't push power back into Light. |
| 10 | Mechanical | Light gets a printed **corner dock** at its top left: a pocket with a lip that stops Screen sliding, the connector half in the pocket floor, facing up, two 10×3 mm disc magnets. Screen drops in and snaps down. |

| 11 | I²C addresses | Each later device has its own small chip and answers on **one** address: **TOUCH 0x30, XYZ 0x31, future LIGHT chip 0x32** (LIGHT v3 uses 0x32). Never 0x29 (default for ToF lidar sensors, which stay inside their device). |
| 12 | I²C speed | 100 kHz default, 400 kHz allowed. |
| 13 | Power budget on pin 1 | **0.5 A, for Screen only.** TOUCH and XYZ bring their own battery (their specs already list 'charge in'). They never draw from the bus. The pogo pins have no published rating, so I don't stack loads on them. |
| 14 | Stacks (3 devices) | **Daisy chain.** Every later device has a plug in and a socket out with the same pinout, passed straight through. Light's dock keeps one socket, so the PoC print doesn't change. Pin 3 is for LIGHT only and is ignored by everything else. |
| 15 | Hot-plug | Firmware does I²C bus recovery (clock out a stuck bus) and re-scans when a device appears or disappears. |

## Why these choices

- **Power up, data down.** JA wants Screen to "only work connected" at first. The simplest way to make that true is that Screen has no power of its own yet: it wakes when docked.
- **Screen as brain.** Light's parts on hand are a button, a battery and USB-C adaptors: no chip. Driving the LEDs from Screen means one microcontroller, one program, and nothing to update inside Light.
- **5 pins, not 3.** The PoC needs only 3 (5V, GND, LED). The 2 spare pins cost nothing now and keep the plug the same for [TOUCH] and [XYZ]. Changing a pinout later means reprinting and resoldering every device.
- **I²C for the future.** Many small sensors speak it, and several devices can share two wires. (Note for [TOUCH]: six identical lidar sensors usually share one I²C address, so they'll need address pins or a multiplexer. That's TOUCH's problem, not the plug's.)

## Honest limits

- **Pogo pin current isn't published** for the reference part. Screen needs about 0.5 A at most (ESP32 Wi-Fi bursts peak around 240–380 mA; Espressif asks for a 500 mA supply). That should be fine on one pin, but it's a guess until tested.
- **3.3 V data to 5 V LEDs is unreliable** without a level shifter (wrong colours, flicker). Adafruit says so directly. Budget the shifter.
- **Light's battery type is unknown.** A USB power bank gives 5 V straight away. A bare 3.7 V lithium cell needs a 5 V boost board. That's Light's call, but the bus needs 5 V.
- **Hot-plugging:** pogo pins touch in no fixed order. The series resistor on pin 3 and keeping Screen unpowered until docked cover the PoC. A future version may want a short delay before Screen starts talking.
- **One LED data line limits refresh at full size.** WS2812 data takes about 30 µs per LED: the 512-LED PoC refreshes about 65 times a second, but a panel of about 4,800 LEDs only manages about 7 (software thread, 2026-12-08). That's fine for blocking. Smooth animation at full size would need more data lines or a chip in Light, which pins 4–5 leave room for.
- **I²C carries commands, not live images (v3).** A full 64×64 colour frame is 12,288 bytes: about 1.1 s at 100 kHz, or 0.28 s at 400 kHz. So the dock sends commands (fill, draw, play a stored scene), and live images go from the app to Light's own USB. If live images through the dock are ever wanted, reserved pin 3 can become a one-way fast serial line from Screen to Light (about 7 frames a second). Not needed for the PoC (software thread, 2026-12-08).
- **Wireless (ESP-NOW) could replace the data pins.** I didn't pick it: Light would need its own chip, and JA's notes say "certain parts only work connected".

## Readings I took (correct me)

- "Screen only works connected" = Screen has no battery in the PoC. The battery and ON/OFF in Screen's spec come later.
- "Exposed connection that pokes through the lock, electrical-taped" = the very first test uses taped jumper wires, before any magnetic part arrives.
- Locking system = the corner dock described above.

---

## STEPS(TBC)

| CONCEPT | ACQUIRE ITEMS | FRAME CONCEPT | ASSEMBLE AND SOLDER | FINAL FRAME | FINAL SOLDER |
|---|---|---|---|---|---|
| Words: this file | 1 × 5-pin magnetic pogo pair | Print a dock test block (pocket + connector slot only) | Solder 5 wires to each connector half | Dock built into the Light housing | Wire neatly, heat-shrink, strain relief |
| Moodboard: JA | 4 × 10×3 mm disc magnets | Test fit, snap strength, alignment | Taped jumper test first (see below) | Same dock reused on TOUCH | |
| Sketch: JA | 1N5819 diode, 330 Ω, 2 × 4.7 kΩ | Adjust and reprint | | | |
| Model rough: Tech can draft the dock in OpenSCAD | Jumper wires, heat-shrink | | | | |

## Beginning: the first three moves

1. **Tape test, no purchase.** Run 3 jumper wires from Light's battery (5V, GND) to Screen's ESP32 5V/GND pins, and one from an ESP32 pin back to where Light's LEDs will be. Tape it. Proof: Screen boots only when the wires are on. (Light thread owns the LED end.)
2. **Order the connector pair and magnets.** One pair is enough for the PoC. (JA's yes needed: it's a purchase.)
3. **Print the dock test block** once the connector arrives and its real dimensions are measured.

## Sources

- [Adafruit 5413, straight, five contacts](https://www.adafruit.com/products/5413)
- [Adafruit 5359 magnetic connector, 5 pins (Core Electronics listing)](https://core-electronics.com.au/diy-magnetic-connector-right-angle-five-contact-pins.html): 0.1" pitch, magnets repel if reversed, ~AU$11
- [ESP32 power consumption (JLCPCB)](https://jlcpcb.com/blog/esp32-power-consumption-explained): Wi-Fi TX 240 mA typical, 379 mA peak (WROOM-32E), 500 mA supply recommended
- [Adafruit: level shifting 3.3 V microcontrollers and NeoPixels](https://learn.adafruit.com/neopixel-levelshifter): 3.3 V data isn't reliable at 5 V; 74AHCT125 / Pixel Shifter
