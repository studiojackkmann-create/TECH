# Network notes: the body as a Vitruvian point cloud

*Tech's pre-reading, 2026-12-02. Not a design, and not a build. Right Hand designs and Heart reviews; JA reviews before this reaches Tech. These notes only say what's technically possible, so the feasibility check later is fast.*

## The idea in one line

Every file in the body is a node, every link between files is an edge, and the whole graph settles into the shape of the Vitruvian Man.

## Three technical routes (for the feasibility check, not a choice)

| Route | How it works | Strength | Cost |
|---|---|---|---|
| **A. Free physics, soft shape** | A normal force graph (d3-force). Each body part gets an anchor point on the figure (head, heart, hands, feet, Tech somewhere cyborg). A gentle force pulls each folder's nodes toward its anchor. | Feels alive, most like Obsidian. Grows naturally. | Shape is only suggested, not exact. Low effort. |
| **B. Sampled silhouette** | Sample thousands of points from the Vitruvian drawing (limbs, circle, square). Each file node claims nearby points; spare points are faint "dust" so the figure always reads, even with few files. | The figure is clear from day one. | Medium effort. Needs a clean outline of the drawing. |
| **C. Hybrid in 3D** | Route B's point cloud as a three.js `Points` layer, with a 3d-force-graph network on top, anchored to the figure. Rotatable, glow/bloom. | Most striking, true point cloud. | Highest effort, heavier on the browser. |

## How JA's rules map to code

| JA's rule | Technical answer |
|---|---|
| Parts feel separate but interconnected | One cluster per part around its anchor; cross-part links drawn as long, faint edges. |
| Nodes in the same folder sit much closer | Link strength and distance set by folder depth: same folder = short strong link; different part = long weak link. |
| Grows denser as we add parts and files | The graph is generated from the folder tree and `[[links]]` every time it runs, so new files appear automatically. |
| Updates as JA adds new parts | A new top-level folder = a new anchor. The figure gains a limb or an implant. |

## Data source

The project folder itself. A small script walks the folders and markdown links and writes `graph.json` (nodes, edges, part, folder). The visual reads that file. No database needed.

## Open questions this raises (for Right Hand and Heart, not for Tech to answer)

- Where on the figure does Tech, the cyborg part, attach?
- Is the circle and square of the drawing part of the network, or a backdrop?
- Does Left Hand appear as a sealed or dimmed cluster, given its "least AI" rule?

## Libraries (all MIT/ISC, licences checked)

d3-force, d3-force-3d, 3d-force-graph, three.js, sigma.js. Full list: [reference-library.md](reference-library.md) §3.
