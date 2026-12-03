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
