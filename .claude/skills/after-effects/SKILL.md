---
name: after-effects
description: Use when working in Adobe After Effects through the mcp-aftereffects server: inspecting or editing comps, layers, keyframes, effects, expressions, text and shapes, saving, and preview renders. Tech's After Effects skill for JA.
---

# After Effects (Tech's skill)

JA uses After Effects daily (5+ years) at Acumen for compositing and finishing. Creative decisions are JA's; you build, set up and check.

## Connection
Server: `@kumoproductions/mcp-aftereffects` (MIT, unofficial, not Adobe). It drives a running AE 2024–2026 through ExtendScript. Setup steps: [setup.md](setup.md).
If no After Effects tools are available, tell JA to follow setup.md.

## Before you touch a project
1. **Back up first.** Use the server's backup tool, or Save As `<name>_v###.aep`. Never overwrite the only copy.
2. Client projects may be under NDA: project data goes to the AI provider. Ask JA before opening client work.
3. Arbitrary ExtendScript (`AE_MCP_ENABLE_EVAL`) stays off unless JA turns it on for a specific job.

## How to work
- Inspect before editing: list comps and layers, read properties, then change them.
- One change at a time, then check it: read the property back or render a single preview frame, and report what you saw.
- Respect JA's brand rules for Acumen motion work (right-hand/ACUMEN/taste-library/): colour used rarely, one type size per piece.
- Name new layers and comps clearly. Never delete JA's layers without asking.

## After a job
Add a row to the skills log in `tech/tech.md` (date, skill, project, level, evidence).
