# Volvo XC90 (2025 facelift): model choice and C4D import plan

*Tech, 2026-12-03. JA asked for a top-quality model of the car in his reference image, set up so Claude Code can import it into C4D 2027.1 cleanly. Volvo is an Acumen client (right-hand/ACUMEN/3D/VOLVO).*

## The car

From JA's reference image: **Volvo XC90, 2025 facelift.** The giveaways are the diagonal slatted grille, the new floating Volvo badge, and the slimmer "Thor's hammer" headlights.

## Options checked (2026-12-03)

Both shortlisted models were checked visually: their preview renders show the facelift grille and lights.

| Model | Price | Facelift? | Interior | C4D file | Polys | Licence | Link |
|---|---|---|---|---|---|---|---|
| **vokenMod, "XC90 2025 with interior"** | **$69.30 on CGTrader** (30% off $99); $99 on TurboSquid | ✓ seen in previews | **Yes, detailed. Doors and boot open** | Yes (R25), model plus very simple materials | 460k (uncollapsed), 3.8M hi FBX/OBJ | CGTrader: Royalty Free (no AI). TurboSquid: Editorial | [CGTrader](https://www.cgtrader.com/3d-models/car/suv/volvo-xc90-2025-49411adb-3b56-4dfa-b999-1edfb96561c5) · [TurboSquid](https://www.turbosquid.com/3d-models/3d-volvo-xc90-2025-2419253) |
| **SQUIR, "Volvo XC90 2025"** | $159 on RenderHub | ✓ seen in previews | Not stated | Yes, hi-poly, standard materials | 590k | Extended (IP restricted, editorial) | [RenderHub](https://www.renderhub.com/squir/volvo-xc90-2025) |
| zifir3d, "Volvo XC90 2025" | $69 ($55.20 on sale) | Not checked | Not stated | **No** (FBX/MAX/OBJ only) | 1.1M | Extended (IP restricted, editorial) | [RenderHub](https://www.renderhub.com/zifir3d/volvo-xc90-2025) |

Not found: a 2025 XC90 from Hum3D (searched, no listing came up).

**Tech's pick (technical only): vokenMod on CGTrader, $69.30.** It's the facelift, it has a full interior with opening doors (useful for camera moves), it includes a C4D file, and it's the cheapest of the three. SQUIR is the alternative if the exterior needs to be flawless and the interior doesn't matter. Its previews look very clean, but at more than twice the price.

**Licence warning, for JA to decide:** every listing is restricted because the stores can't grant Volvo's trademark rights. If this is for Volvo's own film, Volvo owns that IP, so the real question is whether Volvo is happy for you to use a third-party model. The best possible source is **official visualisation or CAD data from Volvo**: ask through the account team. It's exact and has no licence question.

## Import plan: Claude Code → C4D 2027.1 via MCP

Done once JA has the file. Nothing here needs Python, except the optional check script.

1. **Open the native .c4d**, not the FBX. It keeps the hierarchy and is already in C4D units. Use FBX only if the .c4d won't open.
2. **Save first**, then save as `XC90_2025_v001.c4d` in the project folder.
3. **Scale check:** a real XC90 is about 4.95 m long (to verify against Volvo's spec page). Set the project to centimetres. If the bounding box is 10× or 100× off, scale the root null, never individual parts.
4. **Axes:** C4D is Y-up. The car should sit on the floor at Y = 0, nose facing +Z, centred on X.
5. **Hierarchy and naming:** one root null `XC90_2025` holding `Body`, `Glass`, `Lights`, `Interior`, `Wheel_FL/FR/RL/RR`, `Doors` and `Boot`. Wheel pivots go at the hub centre so they can spin.
6. **Materials:** the C4D file has only simple materials, so rebuild them in **Redshift**: car paint (flakes + clearcoat), glass, chrome trim, tyre rubber, brake discs and light lenses. Keep the material names, so a re-import or .abc hand-off can be reassigned.
7. **Subdivision:** add Subdivision Surface on the body only if the render shows facets (the seller says exports may need it).
8. **Verify:** viewport capture from 4 angles, poly count, and no missing textures. Report back to JA.

## Sources

- Listings above (read 2026-12-03 via search and the built-in browser)
- MCP tool groups: [cinema4d.md](cinema4d.md)

## Free routes (JA, 2026-12-03: "it needs to be done for free")

| Route | Cost | Quality for a hero car | Verdict |
|---|---|---|---|
| **1. Ask Volvo for official 3D data** via the Acumen account team | Free | Best possible: exact, current facelift | **Try first.** Not guaranteed. Volvo's public media site lists 0 media kits for the 2025 XC90 (checked), so it has to be a direct ask |
| **2. Free pre-facelift model + update the front** | Free | Good if done by JA | **Fallback.** Sketchfab has free downloadable XC90s (e.g. "Volvo XC90 Inscription", 2017, scans). All are the pre-2025 car; the facelift mainly changed the grille, headlights, front bumper and wheels. Check each model's licence before use (often CC-BY or non-commercial) |
| 3. Image-to-3D AI (Meshy, Tripo, Hunyuan3D, TRELLIS free tiers) | Free tiers | Poor up close: soft edges, messy triangles, wobbly reflections, fake grille detail | Background or far shots only |
| 4. Claude Code models it in C4D via MCP from blueprints | Free | Blockout only | Claude Code can set up blueprint planes, block out the volumes and build simple parts. It can't do class-A car surfacing with clean reflections; that's hand-modelling skill |

Checked: Sketchfab search (downloadable filter), free3d (its 2020 XC90 is $129, not free), Volvo media site (0 media kits), image-to-3D comparison (scenario.com).

## Route 2 chosen (JA, 2026-12-03): free older model + update the front

### Free models checked (Sketchfab API + model pages, 2026-12-03)

| Model | Licence | Tris | Verdict |
|---|---|---|---|
| [Volvo XC90 MK2 2014, Merc_TV](https://sketchfab.com/3d-models/volvo-xc90-mk2-2014-035ed4cc989b492e9881b8ceeca4960b) | **CC Attribution** (commercial OK with credit) | 513k | **Pick.** Same body generation as the 2025 car. Origin not stated by uploader: small risk it's a game rip |
| [Volvo XC90 Inscription, Gerda](https://sketchfab.com/3d-models/volvo-xc90-inscription-e91e35e356ea456ca2c682efe36360b2) | "Free Standard", but uploader says it was **ripped from a BeamNG.drive mod** | 489k | **Don't use for client work.** The uploader had no right to license it |
| [Volvo XC90, Nieve5677](https://sketchfab.com/3d-models/volvo-xc90-8135a6c9c9344079bfaefc9d747e2ceb) | CC Attribution | 352k | Lumpy, untextured, scan-like. Reference only |
| Photoscanned / lidar / partial scans | CC-BY or NC | — | Scans: not usable as a hero mesh |

Credit line if used: "Volvo XC90 MK2 2014" by Merc_TV (sketchfab.com/szymonpasterczyk), CC BY 4.0.

### Claude Code steps in C4D 2027.1 (via MCP)

1. JA downloads the model as **glTF/GLB** (Sketchfab login needed) and unzips it into the project folder.
2. Claude Code: new document, save as `XC90_base_v001.c4d`, import the GLB (C4D imports glTF natively).
3. Clean-up: one root null `XC90`, set units to cm, scale to about 4.95 m long, sit it on Y = 0 facing +Z, name the parts, set wheel pivots at the hubs.
4. Blueprint planes: front, side and top planes using JA's reference photo plus Volvo press images of the 2025 car, scaled to the model.
5. Facelift blockout, each on its own layer `FL_2025`:
   - grille: frame plus a cloner of diagonal slats
   - headlights: slimmer housing and hammer DRL as a spline sweep
   - front bumper: new lower intake shape
   - badge: the new floating circle
   - wheels: placeholder rims
6. Hand-off: JA does the final surfacing of grille, lights and bumper (hand-modelling skill), then Redshift materials.
