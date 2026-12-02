# Tech reference library

*Researched 2026-12-02. Licences checked where marked ✓ (npm registry or the repo page). Rule: read before reuse, never vendor code blindly. A curated list's licence covers the list, not the projects it links to.*

## 1. Programming: general learning and practice

| Resource | What it's for | Licence |
|---|---|---|
| [ossu/computer-science](https://github.com/ossu/computer-science) | Free full CS curriculum | Not checked yet |
| [kamranahmedse/developer-roadmap](https://github.com/kamranahmedse/developer-roadmap) | Roadmaps per role and language | Not checked yet |
| [donnemartin/system-design-primer](https://github.com/donnemartin/system-design-primer) | Designing systems that scale | Not checked yet |
| [sindresorhus/awesome](https://github.com/sindresorhus/awesome) | Index of every "awesome" list | Not checked yet |

## 2. Agent skills and Claude tooling

| Resource | What it's for | Licence |
|---|---|---|
| [anthropics/skills](https://github.com/anthropics/skills) | Official skills and the skill spec. Dev skills: `skill-creator`, `mcp-builder`, `webapp-testing`, `frontend-design`, `web-artifacts-builder` | ✓ Mostly Apache 2.0, check per skill folder |
| [travisvn/awesome-claude-skills](https://github.com/travisvn/awesome-claude-skills) | Curated index of skills | Not stated on the page |
| [obra/superpowers](https://github.com/obra/superpowers) | 20+ dev-process skills: TDD, systematic debugging, plan → execute | Check repo |
| [trailofbits/skills](https://github.com/trailofbits/skills) | Security review, CodeQL, Semgrep | Check repo |
| [lackeyjb/playwright-skill](https://github.com/lackeyjb/playwright-skill) | Browser automation and testing | Check repo |
| [chrisvoncsefalvay/claude-d3js-skill](https://github.com/chrisvoncsefalvay/claude-d3js-skill) | d3.js visualisations (relevant to the body network) | Check repo |

**Warning (from the list itself):** skills can run arbitrary code. Read the SKILL.md and scripts before installing anything.

## 3. Graph, network and point-cloud visualisation

All licences ✓ via npm registry, 2026-12-02.

| Library | Use | Licence |
|---|---|---|
| [d3-force](https://github.com/d3/d3-force) | The physics behind most force graphs (incl. Obsidian-style). Custom forces pull nodes to target points | ISC |
| [d3-force-3d](https://github.com/vasturiano/d3-force-3d) | Same, in 3D | MIT |
| [force-graph](https://github.com/vasturiano/force-graph) | Ready-made 2D canvas force graph | MIT |
| [3d-force-graph](https://github.com/vasturiano/3d-force-graph) | Ready-made 3D force graph on three.js. Fastest route to a rotating point-cloud network | MIT |
| [three-forcegraph](https://github.com/vasturiano/three-forcegraph) | The same graph as a three.js object, for custom scenes and shaders | MIT |
| [three.js](https://github.com/mrdoob/three.js) | WebGL 3D: points, glow, bloom, camera | MIT |
| [sigma.js](https://github.com/jacomyal/sigma.js) + [graphology](https://github.com/graphology/graphology) | WebGL 2D graphs that stay fast at thousands of nodes | MIT |
| [pixi.js](https://github.com/pixijs/pixijs) | 2D WebGL renderer (Obsidian's graph view is built on a 2D WebGL renderer of this kind) | MIT |
| [cytoscape.js](https://github.com/cytoscape/cytoscape.js) | Graph analysis + layouts | MIT |
| [ngraph.forcelayout](https://github.com/anvaka/ngraph.forcelayout) | Very fast force layout for big graphs | MIT |
| Obsidian 3D graph plugins ([community list](https://community.obsidian.md/plugins/3d-graph)) | Reference for how others did "Obsidian in 3D" | Varies, check each |

## 4. Electronics and making

| Resource | What it's for | Licence |
|---|---|---|
| [kitspace/awesome-electronics](https://github.com/kitspace/awesome-electronics) | Master list: learning, EDA tools, suppliers | Check repo |
| [m3y54m/embedded-engineering-roadmap](https://github.com/m3y54m/embedded-engineering-roadmap) | Embedded roadmap: hardware, software, soft skills | ✓ CC BY-SA 4.0 |
| [m8/awesome-arduino](https://github.com/m8/awesome-arduino) | Arduino libraries and projects | Check repo |

**Books the roadmap marks as essential:** *The Art of Electronics* (Horowitz & Hill), *Making Embedded Systems* (Elecia White), *Debugging: The 9 Indispensable Rules* (Agans), *Digital Design and Computer Architecture* (Harris & Harris).

**First relevant electronics job in the body:** Heart's light projector for light-based graffiti (LEDs, PWM, maybe a microcontroller driving a projector or laser module). Not started; Heart owns it.

## Sources

- https://github.com/anthropics/skills
- https://raw.githubusercontent.com/travisvn/awesome-claude-skills/main/README.md
- https://github.com/m3y54m/embedded-engineering-roadmap
- https://github.com/kitspace/awesome-electronics
- https://community.obsidian.md/plugins/3d-graph
- npm registry (registry.npmjs.org) for every JS library licence in §3
