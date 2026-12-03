# Cinema 4D: how Tech drives it

*Researched 2026-12-03. Every claim has a source at the bottom. Nothing here has been run on JA's machine yet; Tech can't run C4D from the cloud. Level: **Researched**.*

## The one idea

There are four ways for an agent to control Cinema 4D. They go from "talking to the open app" to "running it with no screen at all":

| Route | What it is | Best for | Needs |
|---|---|---|---|
| **1. Maxon's official MCP server** | Built into C4D **2026.4+** (released 30 Sep 2026). Claude Desktop connects to the running app and works through C4D's own API. Results are native scene data you can inspect or undo. | Day-to-day help inside a live scene: organising objects, variations, multipass setup, camera tracking basics, UVs, rigging, animation | C4D 2026.4+, Claude Desktop, switched on in Preferences → MCP, an access token |
| **2. Community MCP servers** | A plugin inside C4D opens a local socket; an MCP server talks to it. e.g. **kumoproductions/mcp-cinema4d** (MIT, 72 tools, C4D 2026.0+) or **ttiimmaacc/cinema4d-mcp** (C4D 2024–2025+) | Older C4D versions, or tools Maxon's server doesn't have | Plugin install + Node/Python; don't run alongside Maxon's server in the same client |
| **3. Python scripts in the app** | Script Manager / plugins using the `c4d` and `maxon` Python modules | Repeatable tools with a button: the sim → .abc tool lives here first | Any modern C4D |
| **4. Headless: `c4dpy` and Commandline** | `c4dpy` is a Python interpreter that *is* a headless C4D: loads, builds, simulates, saves and exports scenes with no UI. `Commandline` renders without the UI. | Batch jobs: run 50 sim variations overnight, export every one to .abc, render farm style | C4D licence (login on first run). No viewport, no dialogs |

**JA's setup (2026-12-03):** C4D 2026.2.0, upgrading to **2027.1.0**, on Windows, Claude Code installed. Maxon officially supports Claude Desktop; Claude Code is an MCP client too, so it should connect but isn't on Maxon's tested list. kumoproductions/mcp-cinema4d names Claude Code explicitly. With 2027.1, Route 1 (Maxon's server, Preferences → MCP) is available, so community servers aren't needed.

**Tech's recommendation (technical only):** Route 1 for live help in the scene, Route 3 to build the tool, Route 4 when the tool needs to run in batches. Route 2 only if JA's C4D is older than 2026.4.

## Safety rules for agentic C4D (from Maxon and the community READMEs)

1. **Save first.** Agents get write access; save, open and render can't be undone.
2. **Keep Python execution restricted** unless a task needs it. Maxon's server lets you limit tool groups and restrict Python; community servers keep `exec_python` off by default.
3. **Scene data goes to the AI provider.** Don't connect client scenes under NDA without checking.
4. **Local models share the GPU** with C4D and the renderer; a slow one can take about a minute to make a cube.
5. Approve each call. Keep per-call approval prompts on.

## Python essentials Tech must know

- Modules: `c4d` (classic API: objects, tags, documents) and `maxon` (newer: node materials, data types).
- In Script Manager, `doc` and `op` are given. In `c4dpy` they are **not**: load a document with `c4d.documents.LoadDocument(...)`.
- Headless batch scripts must clean up with `c4d.documents.KillDocument(doc)` or memory leaks.
- Check the C4D version (`c4d.GetC4DVersion()`): constants and plugin IDs change between versions.

## Exporting Alembic from Python

- Exporter ID: `c4d.FORMAT_ABCEXPORT` (C4D R20+; older: `1028082`).
- Get its settings through `plugin.Message(c4d.MSG_RETRIEVEPRIVATEDATA, data)` → `data["imexporter"]`.
- Frame settings: `ABCEXPORT_FRAME_START`, `ABCEXPORT_FRAME_END`, `ABCEXPORT_FRAME_STEP` (1–100), `ABCEXPORT_SUBFRAMES` (1–100, for motion blur).
- Other settings used in practice: `ABCEXPORT_SELECTION_ONLY`, `ABCEXPORT_PARTICLES`, `ABCEXPORT_PARTICLE_GEOMETRY`.
- **Known bug:** some versions ignore a setting unless you toggle it (set False, then True) before saving. Reported on Maxon's forum; Maxon staff couldn't always reproduce it.
- Save with `c4d.documents.SaveDocument(doc, path, c4d.SAVEDOCUMENTFLAGS_DONTADDTORECENTLIST, c4d.FORMAT_ABCEXPORT)`.

## Simulation in C4D (what can be cached and exported)

*From general knowledge, not checked against a source this round; verify against JA's version.* Recent C4D has one **unified simulation system**: cloth, ropes, soft bodies, particles (Particle Groups) and pyro, plus the older Bullet rigid-body dynamics (Dynamics Body tag). Each has a **Cache** tab: cache the sim first, then export. Pyro is volumetric, so it goes out as **.vdb**, not .abc; its surfaces or particles can go to .abc.

## Prior art (read before building)

- **major-ai-skills / cinema-4d SKILL.md**: an existing agent skill for C4D Python, MoGraph, Redshift, c4dpy batch. Thin on simulations and Alembic. No licence stated, so read only, don't copy.

## Sources

- Maxon MCP server: https://aecmag.com/visualisation/maxon-automates-cinema-4d-with-mcp-server/ · https://www.cgchannel.com/2026/09/maxon-releases-cinema-4d-2026-4-with-a-new-mcp-server/ · https://help.maxon.net/c4d/2026/en-us/Content/html/What_is_an_MCP_Server.html
- kumoproductions/mcp-cinema4d (MIT): https://github.com/kumoproductions/mcp-cinema4d
- ttiimmaacc/cinema4d-mcp (licence file not checked): https://cdn.jsdelivr.net/gh/ttiimmaacc/cinema4d-mcp@main/README.md
- c4dpy manual: https://developers.maxon.net/docs/py/2025_0_0/manuals/manual_py_c4dpy.html
- Command line: https://help.maxon.net/c4d/en-us/Content/html/52193.html
- Alembic export via Python: https://developers.maxon.net/forum/post/72008
- Alembic animation settings: https://help.maxon.net/c4d/2027/en-us/Content/html/FALEMBICEXPORT-ABCEXPORT_STR_ANIMATION.html
- Alembic workflow pitfalls: https://novedge.com/blogs/design-news/cinema-4d-tip-cinema-4d-alembic-export-workflow-for-reliable-animation-caches
- Existing C4D skill: https://unpkg.com/major-ai-skills@2.3.0/skills/cinema-4d/SKILL.md

## Connecting Claude Code to C4D 2027.1 (Maxon's server)

*From Maxon's 2027 help pages (Preferences → MCP → Server / Clients), read 2026-12-03.*

1. Open C4D first. **Edit → Preferences → MCP → Server** → tick **Allow MCP Server**. (Also: Extensions → Mcp_adapter → Start / Stop MCP Server.)
2. **MCP → Clients** → pick **Claude Code** from the list if present → **Update Selected Client**. If it isn't listed, pick **Other** → **Copy Config** and add it to Claude Code's MCP config yourself.
3. Fully quit Claude Code (and any background processes), then start it again. C4D must already be running with the server on.
4. Test: ask "Can you establish a connection to Cinema 4D via its MCP Server?" Expect ~68 tools in groups: Scene & Objects, Parameters, Modeling & Meshes, Material & Nodes, Animation, MoGraph & Layers, Documents & Rendering, Assets & Misc (incl. `exec_python`).

**Rules:** never share or screenshot the Auth Token (Show Token off; Regenerate if leaked). Leave remote connections off. Python access is set in MCP → Security: the export tool will need it on, so turn it on only when building. If the MCP page is missing in Preferences, antivirus blocking Python in C4D is the known cause.

Sources: https://help.maxon.net/c4d/2027/en-us/Content/html/MCPADAPTERPREFS-MCPADAPTERPREFS_GROUP_CLIENTS.html · https://help.maxon.net/c4d/2027/en-us/Content/html/MCPADAPTERPREFS-MCPADAPTERPREFS_GROUP_SERVER.html
