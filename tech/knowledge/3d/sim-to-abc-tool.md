# Plan: a tool that makes simulations and exports .abc

*Tech, 2026-12-03. A plan, not a build. JA reviews before anything is made. Design and creative choices (what gets simulated, how it looks) stay JA's.*

## The idea in one line

Pick objects, pick a sim preset, press one button: C4D simulates, caches, checks the result and writes a clean, named .abc ready for the next app.

## Why it's worth building

- Right Hand's goal is a 5× workload; handoffs to freelancers are part of the bottleneck. A one-button, always-correct .abc removes a manual, error-prone step.
- It fits the **R&D menu**: sim presets become reusable "ingredients" with known time cost.
- It's Tech's first real 3D skill, and it can become a Claude skill once it works.

## How it works (four stages)

| Stage | What the tool does | How |
|---|---|---|
| 1. Set up | Applies a preset (e.g. cloth drop, rigid-body shatter, soft-body bounce, rope swing, particles) to the selected objects | Python adds the right tag/settings from a preset file |
| 2. Simulate + cache | Runs the sim across the frame range and stores the cache | Each sim tag's Cache tab; in batch mode, step through frames in `c4dpy` |
| 3. Export | Writes .abc with the right frame range, subframes for motion blur, UVs, normals, selection only | `SaveDocument(..., c4d.FORMAT_ABCEXPORT)` with `ABCEXPORT_*` settings (see cinema4d.md) |
| 4. Verify | Re-imports the .abc into a fresh document and checks frame count, object names, point counts, scale | Python; writes a short report next to the file |

**Naming:** `<project>_<shot>_<sim>_v###.abc`, never overwriting; the report sits beside it as `.txt`.

## Three build levels (pick one at review)

| Level | What JA gets | Effort | Risk |
|---|---|---|---|
| **A. Script** | One Script Manager script: export the current selection as a checked .abc | Small. Prototype in a session | Low |
| **B. Panel** | A C4D plugin with a small panel: presets, frame range, one Simulate & Export button | Medium | Needs testing on JA's C4D version |
| **C. Batch** | Level B plus a `c4dpy` runner: N variations (seed, wind, stiffness) simulated and exported overnight | Larger | Licence/login on the machine, long run times |

**Tech's recommendation (technical only):** build A first to prove export works on JA's version, then B. C only if JA needs variations at volume.

## Known pitfalls to design around

1. **One-frame offsets** from a wrong start frame, the most common Alembic problem. The verify step checks it.
2. **Settings ignored** by some C4D versions unless toggled before export (forum-reported bug).
3. **Changing point counts** (fracturing, particles) need care: some receiving apps expect a fixed topology.
4. **Generators** that aren't evaluated as expected export differently from what's in the viewport.
5. **Scale** mismatches between apps. The verify step reports bounding box size.
6. **Pyro** (smoke/fire) is volumetric and goes out as .vdb, not .abc.
7. **Materials don't travel** in .abc. Keep names consistent so they can be reassigned.

## What Tech needs from JA before building

- ~~C4D version, OS~~ C4D 2026 on Windows (JA, 2026-12-03). Still need: the exact point release (Help → About) and renderer
- ~~Where the .abc goes~~ A folder; JA is exploring workflows, so the tool writes to a chosen output folder and stays app-neutral. Houdini at home is the obvious first test of the files
- Which sim types matter most (cloth, rigid, soft, rope, particles, pyro) [FILL]
- A small test scene [FILL]

## Sources

See [cinema4d.md](cinema4d.md), Sources section.

## Later: our own fabric simulation tool (JA, 2026-12-03)

JA has a specific fabric look to try in Houdini, and in an ideal world wants to rebuild it as **our own simulation tool that runs anywhere**.

**How Tech would approach it (technical only):**
1. **JA makes the look in Houdini first.** That's the reference: the setup, the key parameters, and frames to match against.
2. **Rebuild the effect from public physics, not from Houdini's code.** Houdini's licence restricts reverse engineering the software itself, but the maths behind cloth sim is published and free to use. Position-based dynamics (XPBD), the family of methods behind Houdini's Vellum, is well documented in open papers. Tech writes a solver that matches the look, then compares frames against the Houdini reference.
3. **Make it portable.** A small standalone solver (Python first, faster language later if needed) that reads a mesh and writes .abc. Then it runs from C4D, Houdini, Blender or the command line.
4. **Output:** Alembic, through the open-source Alembic library [licence to check before use].

**Level:** idea. Needs JA's fabric reference before any design.
