# Tech: 3D knowledge

*Started 2026-12-03 at JA's request: "the tech guy needs to know exactly all the 3D programs I use and how I use them… he needs to have an in depth understanding of 3D." 3D is the base of JA's spatial design direction (heart.md), so this is core, not a side skill.*

## JA's 3D toolkit (in JA's words)

Answered by JA, 2026-12-03. Unknowns stay [FILL].

| Program | What JA uses it for | Depth (daily / occasional / learning) | Version / renderer / plugins | Notes |
|---|---|---|---|---|
| **Cinema 4D** | Work (Acumen) | **Daily driver, 5+ years** | **2026.2.0, upgrading to 2027.1.0** (JA, 2026-12-03). 2027.1 includes Maxon's MCP server (added in 2026.4) · renderer [FILL] | First program Tech goes deep on: [cinema4d.md](cinema4d.md) |
| **After Effects** | Work (Acumen) | **Daily driver, 5+ years** | [FILL] | Compositing / finishing stage |
| **Houdini** | Home only (no work licence) | **Comfortable** (JA, 2026-12-03) | JA wrote "Houdini 2026.2.0" [FILL: Houdini version] (the 2026.2.0 JA mentioned was C4D) · licence type [FILL] | The industry's sim tool; natural receiver of .abc |

**Machine:** Windows, with **Claude Code installed** (JA, 2026-12-03). That means Tech can run scripts on JA's PC through a Remote Control session, and Claude Code can connect to C4D's MCP server.
**Where .abc goes:** into a folder for now. JA is exploring new workflows, so there's no fixed downstream app yet (JA, 2026-12-03).


## How Tech thinks about 3D (the whole before the parts)

Every 3D job is the same pipeline. Tech learns each program by where it sits in it.

| Stage | What happens | Typical formats out |
|---|---|---|
| 1. Model | Geometry: polygons, splines, generators, CAD import | .c4d, .obj, .fbx, .usd |
| 2. Look | Materials, UVs, textures, lighting | Node materials, .exr/.png textures |
| 3. Move | Keyframes, rigs, MoGraph, procedural animation | Keyframes, rigs |
| 4. **Simulate** | Physics: rigid bodies, cloth, soft bodies, ropes, particles, pyro (smoke/fire) | Sim caches |
| 5. **Cache / hand off** | Freeze the result frame by frame so any app gets the same thing | **.abc (Alembic)**, .usd, .vdb (volumes) |
| 6. Render | Turn the scene into images | .exr / .png sequences, multipass |
| 7. Composite | Combine passes, grade, finish | After Effects / Nuke etc. |

**Why Alembic matters:** it stores baked geometry per frame, not the simulation recipe. So a sim made in C4D plays back identically in Houdini, Blender, Unreal or a renderer, and nobody has to re-simulate. It does not carry most materials or C4D-specific generators; those must be converted or rebuilt on the other side.

## Files

- [cinema4d.md](cinema4d.md): driving C4D agentically, Python, command line, MCP
- [sim-to-abc-tool.md](sim-to-abc-tool.md): plan for a tool that makes simulations and exports .abc
