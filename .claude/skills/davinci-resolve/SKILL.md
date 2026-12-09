---
name: davinci-resolve
description: Use when working in DaVinci Resolve through its MCP server (native in Studio 21.1+, or davinci-resolve-mcp): inspecting projects, media pool, timelines, markers, colour, renders. Tech's Resolve skill for JA.
---

# DaVinci Resolve (Tech's skill)

JA is a motion designer (C4D and After Effects daily). Resolve is for edits and finishing. Creative decisions are JA's; you build, set up and check.

## Connection
Two routes, both need **Resolve Studio** on 21.1 or later (Blackmagic moved Python scripting to Studio in 21.1). Setup: [setup.md](setup.md).
1. **Native (preferred):** Resolve Studio 21.1+ has its own MCP server. File → Setup AI Assistants.
2. **Community:** `davinci-resolve-mcp` by Samuel Gursky (MIT). Broader API coverage, has `safe_mode` and an audit log.
If no Resolve tools are available, tell JA to follow setup.md.

## Before you touch a project
1. **Duplicate the timeline first** and work on the copy. Resolve's project database has no "Save As" safety net for every change.
2. Client projects may be under NDA: project data goes to the AI provider. Ask JA before opening client work.
3. Never run AI-written scripts on client media without JA's yes: they get the same disk and network access as the assistant.
4. Projects opened in 21.1 will not open in 20.3. Don't open an old shared project in 21.1 without asking.

## How to work
- Read first: project name, timeline, frame rate, duration, tracks, clip counts. Then change.
- One change at a time, then check it (read it back or grab a still) and report what you saw.
- Renders: state codec, resolution and output path before starting.
- Never delete JA's clips, bins or timelines without asking.

## After a job
Add a row to the skills log in `tech/tech.md` (date, skill, project, level, evidence).
