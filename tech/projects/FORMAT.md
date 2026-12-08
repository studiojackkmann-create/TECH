# JA's format: how the modular system is written

*Decoded by Tech from JA's message of 2026-12-08. This is a reading, not JA's own definition. Where a mark is unclear it says so. All four projects (CONNECTION SYSTEM, SCREEN, LIGHT, SOFTWARE) write their files in this format.*

## The marks

| Mark | Means | Examples from JA |
|---|---|---|
| `[NAME]` | A **device**: one physical product, in capitals. | `[SCREEN]` `[LIGHT]` `[TOUCH]` `[XYZ]` |
| `//` | The **connection system**: two devices joined. | `[SCREEN] // [LIGHT]` |
| `// [A] // [B] //` | A **stack**: devices joined for one workflow. Read as a section title. | `// [LIGHT] // [TOUCH] //` (2D), `// [TOUCH] // [XYZ] //` (3D) |
| `[//CONNECTION/////////SYSTEM//]` | The connection system **named as a product of its own**. | in {WHATS NEEDED?} |
| `{TEXT}` | A **descriptor**: a concept, a feeling, a section label or a one-line description. | `{FEELING}` `{ADAPTIVE}` `{PRODUCT DESCRIPTION}` `{ A curved-touch-lidar stack}` |
| `{FEELING}` then `{WORD}` lines | The **feeling tags** of a stack. | `{TACTILE}` `{BRAVE}` `{TECHNICAL}` `{LIGHT}` |
| `Heading/` or `Heading/:` | A **heading with children** below it. | `Features/:` `Tracks finger position/` `'Usb out'/` |
| `- item` | A **feature or fact** under a heading. | `- Charge in and 'data in/out'` |
| `'text'` | A **signal, mode or technical term**: something the electronics or software must carry. | `'data in/out'` `'click'` `'xz'` `'Rgb'` |
| `(TBC)` | To be confirmed. | `STEPS(TBC)` |
| `{TEXT?}` | An **open question**. | `{WHATS NEEDED?}` |

## How one document is built (top down)

1. **Title** in braces: the one idea. `{A SINGLE COMMS DEVICE THAT ALLOWS FOR A SYSTEM}`
2. **The hub device** in full: `[SCREEN]`, its `{PRODUCT DESCRIPTION}/` and `Features/:`.
3. **One section per stack**, each in the same order:
   - `// [A] // [B] //` (the stack)
   - `{FEELING}` + feeling tags
   - `{CONNECTION DESCRIPTION}`: which devices, what experience, what you do with it
   - each device: `[NAME]` → `{PRODUCT DESCRIPTION}/:` → `{ one line }` → `Features/:` → items
4. **STEPS(TBC)**: the phase pipeline (below).
5. **{WHATS NEEDED?}**: requirements, ending with `[//CONNECTION/////////SYSTEM//]`.

## Two things the format implies

- **[SCREEN] is in every stack, even when the title leaves it out.** `// [TOUCH] // [XYZ] //` lists "[SCREEN], [XYZ], [TOUCH]" in its connection description. So stack titles name the *workflow* devices; SCREEN is the hub that's always there.
- **A device is written once and reused.** `[TOUCH]` appears twice, word for word. A device's spec doesn't change with the stack; only the connection description does.

## The phase pipeline (STEPS)

Columns are phases, left to right. The words under a phase are the tasks or items for that phase.

| CONCEPT | ACQUIRE ITEMS | FRAME CONCEPT | ASSEMBLE AND SOLDER | FINAL FRAME | FINAL SOLDER |
|---|---|---|---|---|---|
| Words, Moodboard, Sketch, Model rough? | the parts list | first printed frame | first wiring | finished housing | finished wiring |

Every project file ends with its own STEPS table in these six columns.

## Unclear marks (ask JA)

- `///` after `{ A 120/67.5 Diffused LED panel}`: emphasis, or a mark of its own?
- `120/67.5`: width/height, but in mm or cm? (It's 16:9.)
- `1 IDAR` under [SCREEN]: read as **1 LIDAR**.

## Template

```
// [A] // [B] //

{FEELING}
{WORD}

{CONNECTION DESCRIPTION}
- {devices}
- {experience}
- what you do with it

[A]

{PRODUCT DESCRIPTION}/:
{ one line }
Features/:
Heading/
- item 'signal'
```
