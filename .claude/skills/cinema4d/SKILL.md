---
name: cinema4d
description: Use when working in Cinema 4D through its MCP server or Python, for scene setup, importing models, simulations, Alembic (.abc) export, or batch jobs with c4dpy. Tech's C4D skill for JA (C4D 2027.1, Windows).
---

# Cinema 4D (Tech's skill)

JA uses Cinema 4D daily (5+ years, C4D 2027.1 on Windows), After Effects daily, and Houdini at home. Creative decisions are JA's; you build, set up and check.

## Before you touch a scene
1. Check the connection: call the Cinema 4D MCP ping/scene-info tool. If there are no Cinema 4D tools, tell JA to run the connection steps in [reference.md](reference.md) (Preferences → MCP).
2. **Save first** or work in a new document. Save, open and render can't be undone.
3. Never show, log or paste the MCP Auth Token.

## How to work
- Prefer the typed MCP tools (Scene & Objects, Parameters, Modeling, Materials & Nodes, Animation, MoGraph, Documents & Rendering) over `exec_python`. Use Python only when no tool fits, and say so. Python must be allowed in MCP → Security.
- Units in cm. Y is up. Objects sit on Y = 0.
- One root null per asset, clear names, pivots where things rotate (e.g. wheel hubs).
- After each step, check it: list objects, read back parameters, or take a viewport capture, and report what you saw.
- Version files: `<name>_v001.c4d`, never overwrite.

## Alembic export
Use the code pattern and the `ABCEXPORT_*` settings in [reference.md](reference.md): cache simulations first, set the frame range explicitly, then re-import and verify the frame count, names and scale. The draft script is [scripts/export_abc.py](scripts/export_abc.py), untested on JA's machine: test it on a copy first.

## Batch / headless
`c4dpy script.py` runs C4D with no UI (no viewport, no dialogs; `doc`/`op` aren't predefined). Call `c4d.documents.KillDocument(doc)` after each file.

## After a job
Add a row to the skills log in `tech/tech.md` (date, skill, project, level, evidence).
