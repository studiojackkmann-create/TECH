---
name: acumen-slide-design
description: Plan, design, build and check presentation decks for Acumen motion work (client reviews, R&D pitches, process explainers) in Google Slides or HTML, to Jack's house rules.
---

# Acumen slide design

*Right Hand skill · v2 · 2 Dec 2026 · rewritten from the HTEC slide brief (v1)*

Use this whenever you plan, design, build or fix a deck or a single slide for Acumen work. **Look and type come from the brand voice skill** (`acumen-motion-brand`, file `taste-library/brand-voice.md`): this file covers deck structure, sizes and build steps, and doesn't repeat it. Part 1 is all you need to plan and judge a deck. Parts 2 to 6 are reference: open the one you need. When this file and a later instruction from Jack disagree, Jack wins.

---

## Part 1. The core

### 1.1 Jack's standing rules (never break these without his say-so)

1. **Ask before sharing anything by link.** No file goes to "anyone with the link" or public until Jack says yes *for that file*. A yes for one batch doesn't cover the next.
2. **Rename old versions, never delete them.** Add " (old version)" to the name and tell Jack.
3. **Motion shows as a looping GIF on the slide, and the GIF links to the full MP4.** Links alone are not enough.
4. **No frosted glass.** Not as an option, not in imagery, not in tests. (First set on HTEC; apply everywhere unless Jack lifts it.)
5. **Keep the same deck URL for tweaks.** Make a new file only when the tool forces it.
6. **Follow Davies** (below). It is the house style.

### 1.2 The eight design rules

Based on Russell Davies, GDS's plain-presentation work and Duarte's glance test (sources at the end).

1. **One slide, one thought.** If it needs "and", it's two slides. Slides are free.
2. **A sentence, not a title.** "Layer four is where the knowledge lives." beats "Layer 4: Domain Knowledge". Sentence case, full stop.
3. **Big, short words.** Nothing the audience reads is under 30 pt (80 px). Statements are 54 pt (144 px) or more. Use the fit table in 2.3 to count words; don't guess.
4. **Real work only.** Renders, frames, GIFs, screenshots. No stock, icons, clip art, metaphors, bullets or acronyms (client names are fine).
5. **One dominant thing, in shaped space.** Each slide has one element the eye hits first, at least twice the size or weight of anything else. Leave at least 40% of the slide empty, and shape that space on purpose using the architecture rules (brand-voice §2a): arrival, move and dwell, figure and ground, implied form, shape dynamics. Across the deck, slides are rooms: put a quiet threshold slide before a big reveal.
6. **Three parts the audience can feel.** Beginning (why we're here, what's not on the table), middle (the work), end (the one decision). Each part opens with a statement slide.
7. **Slides aren't documents.** Detail goes in speaker notes or a separate doc. Every slide has notes, written as spoken sentences.
8. **Still slides, moving work.** No transitions or flying text. The GIFs are the motion.

### 1.3 The process

1. **Answer three questions first** (GDS): What's the one point? What does this audience need to follow it? What order works? Then **write the deck's parti**: one sentence and one structure that every slide reinforces (brand-voice §2a M1–M3).
2. **Write the sentence outline before opening any tool.** One line per slide: the slide's sentence, its pattern from Part 3, and the asset it shows. Read the sentences aloud in order: they should sound like the talk. Cut until it hurts, then cut one more.
3. **Collect and prepare assets** to the specs in Part 2 (GIFs, exports, the MP4 links).
4. **Build** using the path for the tool: Google Slides in Part 4, HTML / Claude slides in Part 5. Snap everything to the grid.
5. **Visual review**, every time you build or edit (1.4). Fix and review again.
6. **Hand back** with the slide count, the link, what's still missing, and anything that needs Jack's OK (sharing, old versions renamed).

### 1.4 Visual review (do it on the render, never on the API response)

Export a PDF or pull every thumbnail, then run these passes:

| Pass | How | Fails if |
|---|---|---|
| Count | Slides in the deck vs. lines in the outline | Any slide missing or extra (Slides has silently dropped slides before) |
| Glance | Look at each thumbnail for 3 seconds | You can't say its point |
| Squint | Blur your eyes (or view at 25%) | Two things compete for first look, or text vanishes into the image |
| Flip | Step through neighbours quickly | Repeated elements jump position, size or colour between similar slides |
| Contact sheet | All thumbnails in one grid | No rhythm: every slide the same density, or no statement slides marking the three parts |
| Measure | Check sizes and boxes | Read text < 30 pt, text past the 36 pt margin, stretched images, overflow, more than one accent colour |
| Contrast | Check text colours | Under 4.5:1 (3:1 for 54 pt and up), or colour is the only signal |
| Click | Open every GIF link and ▶ Play label | Wrong or dead video |

Score yourself honestly. If more than two slides fail Glance or Squint, the problem is the outline, not the layout: go back to step 2.

### 1.5 Hand-back checklist

- [ ] Main point in one sentence, on slide 1. A "Not today" slide early. Three parts, each opened by a statement. The last slide is one closed question.
- [ ] Every slide: one thought, a sentence not a title, read text ≥ 30 pt, words within the fit table, on the grid, notes written, alt text on every image.
- [ ] Every motion test is a looping GIF, under the size cap, linked to its MP4.
- [ ] All eight review passes done on the render.
- [ ] Jack's standing rules (1.1) and the client notes (Part 6) followed.

---

## Part 2. Specs

### 2.1 Canvas and units

| | Google Slides | HTML / Claude slides / export |
|---|---|---|
| 16:9 canvas | 720 × 405 pt (10 × 5.625 in) | 1920 × 1080 px |
| Conversion | 1 pt = 12,700 EMU; 1 in = 72 pt | **1 pt = 2.667 px** |

Every size below gives both. Build Slides in points; build HTML in pixels.

### 2.2 Grid

- **Margin 36 pt / 96 px** on all sides. Only full-bleed images cross it.
- **12 columns** inside: usable 648 pt / 1728 px; **columns 43 pt / 115 px, gutters 12 pt / 32 px.** (v1 said 46 pt columns; that doesn't add up to 648.)

| Layout | Google Slides (pt) | HTML (px) |
|---|---|---|
| Full bleed | 0, 0, 720 × 405 | 0, 0, 1920 × 1080 |
| Statement text box | x 36, w 648 (or 480 for tighter breaks), centred vertically | x 96, w 1728 (or 1280) |
| Image + sentence | image cols 1–8: x 36, w 428; sentence cols 9–12: x 476, w 208 | image x 96, w 1141; sentence x 1269, w 555 |
| 2-up | two × 318, gap 12: x 36 and 366 | two × 848, gap 32: x 96 and 976 |
| 3-up | three × 208, gap 12: x 36, 256, 476 | three × 555, gap 32: x 96, 683, 1269 |
| 4-up (max) | four × 153, gap 12 | four × 408, gap 32 |
| Label under a box | 8 pt below the box, left-aligned to it | 21 px below, left-aligned |

In a run of similar slides (per-layer options, behaviours), copy the first slide and change only the content, so nothing moves on click.

### 2.3 Type

| Role | pt | px | Weight | Use |
|---|---|---|---|---|
| Statement / divider | 54–72 | 144–192 | Bold or Medium | 1–2 lines |
| Slide sentence (default) | 36–44 | 96–117 | Regular or Medium | The one sentence |
| Second line (rare) | 30–32 | 80–85 | Regular | Only if truly needed |
| Label / concept name / ▶ Play | 18–24 | 48–64 | Medium, may be caps-tracked | Names only, never sentences |
| Version tag | 12–14 | 32–37 | Regular, low contrast | Optional corner tag, not for the audience |

**Fit table** (clean sans such as Inter at full width, 648 pt / 1728 px). This is what "short words" means in practice:

| Size | Characters per line | Words per line | Most words on the slide |
|---|---|---|---|
| 72 pt / 192 px | ~16 | 2–3 | 5 (2 lines) |
| 54 pt / 144 px | ~22 | 3–4 | 7 (2 lines) |
| 44 pt / 117 px | ~27 | 4–5 | 10 (2 lines) |
| 36 pt / 96 px | ~33 | 5–6 | 12 (2 lines) |

If the sentence doesn't fit, shorten the sentence or split the slide. Never shrink the type.

- Line spacing 1.0–1.15 for big type. Break lines by sense, not by box width.
- Left-align by default; centre only one-line statements.
- **House type follows the brand voice** (brand-voice §4): Inter for sentences and statements, IBM Plex Mono (caps, tracked) for labels, version tags and ▶ Play. Both are Google Fonts, so they render the same for the client. Concept slides may use the concept's own font (3.2).
- Numbers as numerals ("77 models", "6 layers").

### 2.4 Colour

- House frame: palette from the brand voice (brand-voice §3). **Light by default** (Jack, 2 Dec 2026): **paper background** (`#F2F1EC`), **ink text** (`#111111`). Use the dark inverse (ink `#111111` ground, paper text) when the client's work is dark (e.g. HTEC). Accent: the brand's orange-red signal (`#E8472B`), or the client's colour where the client notes say so.
- One accent per slide, on the one thing that matters.
- Text contrast ≥ 4.5:1 (3:1 at 54 pt and up). Ink on paper and paper on ink are both ~17:1. Orange-red signal on paper is only ~3.5:1, so use it for 54 pt+ or non-text marks. Check accent-coloured text separately. Mid-grey on black usually fails.
- Colour never carries meaning alone: pair it with a label or position.

### 2.5 Images and renders

- Prefer full bleed for hero and concept slides. Put the sentence in natural negative space, or on a solid black band at 60–80% opacity spanning the full width.
- Never stretch. Letterbox on the background or crop on purpose.
- Export at 1920 × 1080, or the box width in pt × 2.667 for smaller boxes. PNG for line work and flat graphics; JPEG q≈85 for photographic renders.
- **Comparisons match:** same model, camera, framing and scale. Only the style changes.
- Every option gets a name label (18–24 pt), always in the same spot (bottom-left of each box, or under it).
- Alt text on every image and GIF: one sentence on what it shows.

### 2.6 GIFs and video

- Loop 3–8 s, trimmed to a clean loop point. 12–15 fps. Width 960 px for full bleed or large boxes, 640 px for 2-up to 4-up.
- **Size cap ≤ 5 MB** (≤ 3 MB when the upload path is capped). To shrink, cut width, then fps, then duration. Dark line work compresses well; full-colour particles don't, so keep those short.
- Max 2–3 GIFs per slide, ~15 per deck, or Slides gets sluggish on the client's laptop.
- Full MP4s live in the project's Drive folder, named `<Concept>_v###.mp4` (e.g. `A_OneSwarm_v001.mp4`). Use the same name on the slide label and in notes.
- Add a small "▶ Play" label (18–24 pt) beside the GIF, linked to the same MP4, for people who don't know the GIF is clickable.

```bash
ffmpeg -ss 0 -t 6 -i in.mp4 -vf "fps=15,scale=960:-1:flags=lanczos,palettegen=stats_mode=diff" -y pal.png
ffmpeg -ss 0 -t 6 -i in.mp4 -i pal.png -lavfi "fps=15,scale=960:-1:flags=lanczos[x];[x][1:v]paletteuse=dither=sierra2_4a" -loop 0 -y out.gif
```

---

## Part 3. Deck shapes and slide patterns

### 3.1 Pick the deck shape

| Deck | Length | Shape |
|---|---|---|
| **R&D pitch** (menu item) | 2 slides | 1: the visual, lightly geared to the client's brand. 2: what it does for them, in one sentence (e.g. replaces stock footage). |
| **Process / explainer** | 3–6 slides | Statement → one slide per stage → what the client gets. |
| **Creative review** | 12–20 slides for 20–30 min | Below. |

**Creative review order** (broad to narrow):

```
BEGINNING (2–4)  Opener: the main point over the hero visual
                 Not today: what this meeting isn't deciding
                 (optional) Context: what the client asked for
MIDDLE           Divider: "Concepts we've explored in R&D."
                 Concept slides: one each, each in its own look
                 Divider: "Closer to what you asked for."
                 Option slides: same subject, style varies
                 Behaviour slides: how it moves
END (2–3)        Fit: how the work lives in the film
                 The ask: one closed question
```

- Present exploration as explored work, never as a test of the client's taste ("Which style feels like <client>?" is out).
- The ask is closed and named: "For the layered stack: lines or dots? And which build?" Never "Thoughts?".
- Lock the direction before animation starts. The deck's job is a clear decision.

### 3.2 Patterns

Wireframes are at Google Slides scale (720 × 405 pt). `▓` = image/GIF, `T` = sentence, `l` = label.

**Statement / divider / not today / the ask.** Solid house background, sentence 54–72 pt, max 2 lines, x 36 w 480–648, centred vertically.
```
┌──────────────────────────────┐
│                              │
│  T Concepts we've explored   │
│  T in R&D.                   │
│                              │
└──────────────────────────────┘
```
"Not today: the script, the edit, final colour." For the ask, optional labelled thumbnails beneath so the client can answer by name.

**Hero / concept.** Full-bleed GIF linked to the MP4. Concept name 36–54 pt and one line on what makes it different, in negative space or on a band along the bottom third. Each concept slide wears **that concept's own world**: its background, font and accent (Terminal in monospace on black, Flat Editorial on paper with a serif). One concept per slide, no comparisons.
```
┌──────────────────────────────┐
│▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓│
│▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓│
│▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓│
│██ T One Swarm  ▶ Play ███████│  band y 270–405
│██ T Every model moves as one.│
└──────────────────────────────┘
```

**Image + sentence.** Image cols 1–8, sentence cols 9–12, top-aligned with the image. The column is narrow (~11 characters a line at 36 pt), so keep the sentence to 4–6 short words at 30–36 pt.
```
┌──────────────────────────────┐
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓  T Layer │
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓  T five  │
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓  T builds│
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓  T in.   │
└──────────────────────────────┘
```

**Option comparison.** The sentence is the question ("Lines or dots?"), 36–44 pt at the top margin. 2-up to 4-up boxes below, same model and camera, name label under each. Repeat per layer with identical positions.
```
┌──────────────────────────────┐
│ T Lines or dots?             │
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓ │
│ ▓▓▓▓▓▓▓▓▓▓▓▓▓  ▓▓▓▓▓▓▓▓▓▓▓▓▓ │
│ l Lines        l Dots        │
└──────────────────────────────┘
```

**Principle spread** (from Jack's architecture book). The principle as one bold sentence (36–44 pt), a short paragraph under it only if it's a leave-behind doc, a numbered ink tab bleeding off the right edge, and the drawing alone on the next slide with lots of space. Use it for principle and explainer decks.

**Behaviour.** One behaviour per slide, or a labelled 3-up (Wave, Twist, Explode), max 6 across two slides.

**Whole view.** The full system full-bleed in the chosen style(s). Sentence: what to notice ("The same choice, across all six layers.").

**Fit in the film.** A horizontal strip of film sections (Intro, Part I, Part II…), a frame or GIF under each, labels 18–24 pt. Sentence on top: "Each layer becomes a transition."

### 3.3 Worked example: today's process explainer

The "How your film gets made" slide (Claude slides, 1920 × 1080) is a good test. Before: eyebrow + title + three cards each holding a number, name, subtitle and paragraph + a library band. ~95 words, body text 24 px (≈ 9 pt, a third of the floor), five things competing for first look. It fails Glance, Squint and Measure.

**After, as a 5-slide sequence** (preferred):

| # | Pattern | Sentence | Shows |
|---|---|---|---|
| 1 | Statement | Your film is made in three stages. | Plain |
| 2 | Hero | First, we agree how it looks. | Full-bleed style frame, label "Concept" |
| 3 | Hero | Then, how it moves. | Looping pre-vis GIF linked to MP4, label "Pre-vis" |
| 4 | Hero | Then we render the two together. | Final frame, label "Render and export" |
| 5 | 3-up | Nothing you love is wasted. | Three unused frames, label "Graphic footage library" |

The card paragraphs move to speaker notes word for word.

**If it must stay one slide:** sentence at the top, 44 pt / 117 px: "You sign off twice before we render." Below it, a 3-up of real frames labelled Concept, Pre-vis, Final film (24 pt / 64 px), with the accent only on the two sign-off points. Library line goes to notes. ~12 words total.

---

## Part 4. Building in Google Slides

- **Images must be at a public URL** when inserted through the API (PNG, JPEG or GIF, < 50 MB, ≤ 25 megapixels). Upload to Drive, set only those files to "anyone with the link" **after Jack says yes for them**, insert, then they can be unshared (Slides keeps its own copy).
- **Upload cap ~3 MB** from the agent environment. Re-encode MP4s (same resolution, lower bitrate) or GIFs to fit, and say you did.
- **The connector can't swap images in an existing deck.** If you must rebuild, make the new file, rename the old one "(old version)", tell Jack.
- **Slides vanish during heavy edits.** After every batch: count slides, compare with the outline, check each thumbnail.
- **"Maximum number of images reached"** on heavily edited decks: Slides keeps images from version history. Make a fresh copy of the deck.
- Set the link on both the GIF and its ▶ Play label. Write alt text and speaker notes in the same batch as the slide, not later.
- Google Fonts only.

## Part 5. Building as HTML / Claude slides

- Canvas 1920 × 1080 px; use the px columns in 2.2 and the px type sizes in 2.3. Set the house margin to 96 px.
- Define the house palette and type as CSS variables once; style slides with shared classes so repeated layouts stay identical.
- Same rules as Slides: no entrance animations or transitions on text. If the slide shows motion, it's the work itself (GIF or video), linked to the MP4.
- Preview the rendered slide (not the source) for the visual review.

---

## Part 6. Client notes

Add a section per client as lessons come in. Client notes override Parts 2–3 only where they say so.

### HTEC

**The film:** a corporate motion graphic for HTEC's six-layer AI stack, descending from L6 Business Outcomes, L5 AI Applications, L4 Domain Knowledge, L3 Model Orchestration, L2 Inference/Runtime to L1 Silicon & Compute, used as transitions between scenes. Look: dark background, fine line and particle work, emissive green at the top shifting to purple/blue lower down. Motion brief: `HTEC/documents/HTEC_motion_brief.md`.

**Accent:** the emissive green from the top of the stack. Purple/blue only for the lower layers.

**What Jack has asked for:**
- No frosted glass (L4_v008 and FS_v004 glass tests are excluded).
- The established per-layer work is the core. The Wall directions (One Swarm, Signal Terrain, Core Dive, Flat Editorial, Iceberg Cutaway, Terminal) are R&D concepts, not replacements.
- Story order (latest): (1) a few concepts, one per slide, each in its own style, under "Concepts we've explored in R&D"; (2) the layered stack the client asked for: lines or dots (or both), on one model, then across the whole stack; (3) how layers animate in: model animations (wave, twist, explode, swap, scan, dissolve), whole-layer builds (print, pulse, swap), then the descent to the next layer; (4) last slide: the full-stack build (FS_R&D_Preview v004) and the ask.
- Never "which style fits HTEC?".
- Use Jack's two Drive key visuals when given: concepts per model, and the same on a whole stack.

**Known gaps to state in notes:** composed layers were only rendered in the lines style at the time of writing; dots/solid whole layers may not exist yet.

**Assets:** renders and tests in `HTEC/exports/R&D/` (per-layer `L1…L6_v00x`, full-stack `FS_…`, `Wall_v001/` concepts with README). Spline previews in `HTEC/models/L*/splines/*_preview.png`. Full videos in Drive folder "HTEC R&D motion tests". Current deck: "HTEC · Style options" in Jack's Drive.

---

## Sources

- Russell Davies, *Everything I Know about Life I Learned from PowerPoint* (Profile Books, 2021).
- GDS, "Giving clear presentations" (2016): https://gds.blog.gov.uk/2016/04/07/giving-clear-presentations/ and "Doing the hard work to make talks readable": https://gds.blog.gov.uk/2016/05/10/doing-the-hard-work-to-make-talks-readable/
- Duarte, "The Glance Test": https://www.duarte.com/resources/slide-glance-test/
- UCL accessible slides: https://www.ucl.ac.uk/isd/services/websites-apps/creating-accessible-content/slides · NYC MOPD Accessible Slidedecks Guide: https://www.nyc.gov/site/mopd/publications/guides/accessible-slidedecks-guide.page
- Google Slides API, "Add images to a slide": https://developers.google.com/slides/how-tos/add-image
- U-M KB, "Maximum number of images reached": https://teamdynamix.umich.edu/TDClient/30/Portal/KB/PrintArticle?ID=15902
- Milanote, motion style frames: https://www.milanote.com/guide/motion-design-style-frames
