# Mockups, SaaS Demos, Packaging & Product Motion

Synthesized from `Reqeique/hyperframes-saas-demo`, `AKCodez/promo-video-skill`, `oil-oil/oil-showcase`, `Alexwtlf/agentic-product-demo`, `OutOfAmine/hype-reel`, `LeechQAQ/poster-to-video`, `dlazy-ai/ai-product-video`, and `joeseesun/opus-video-prompts`.

---

## 1. Choose the Right Mockup / Demo Engine

Never force an AI pixel-diffusion video generator to render crisp 10px SaaS UI tables or tiny text — choose the right engine first:

| Mockup Type | Best Engine | Why |
|---|---|---|
| **SaaS UI / App Launch / Dashboard / Kinetic Typography** | **Remotion (React/TS) or HyperFrames (HTML + GSAP)** | Real pixel-sharp UI-as-code, deterministic per-letter kinetic type, real moving charts/counters, zero garbled UI text |
| **3D Hardware / Packaging / Bottle / Earbuds / Wearable Mockup** | **Seedance 2.5 (`ref2vid` / `T2V`) or Veo 3.1 (`I2V`)** | Real lighting reflections, tactile unboxing, floating exploded-view hardware, realistic hand-in-frame scale |
| **Poster / Packaging Image → 15s Promo Video** | **Seedance 2.5 (`I2V` / `ref2vid`) or Veo 3.1 (`First+Last`)** | Anchors exact poster art or product shot while animating camera parallax, particles, and light sweeps |
| **Hybrid Launch Film (Apple / Stripe Style)** | **Code-rendered UI scenes (Remotion/HyperFrames) + AI Lifestyle/Hero B-roll (Seedance/Veo) stitched via FFmpeg** | Combines hyper-real live-action emotion with razor-sharp crisp UI demos |

---

## 2. The 5-Beat SaaS & App Launch Story Spine (`HyperFrames / Remotion`)

Every winning SaaS/product demo follows this exact 5-beat spine (**Prompt → Story → Motion → Video → Frame Verify**):

| Beat | Window | Purpose | Mandatory Motion Pattern | Fatal Mistake to Avoid |
|---|---|---|---|---|
| **1. Hook** | `0–3s` | Brand + 1-line bold promise | Per-letter kinetic reveal (`0.08s × index` stagger), bold typographic sweep | Static logo on flat solid color (that's a title card, not a hook!) |
| **2. The Ask / Pain** | `3–10s` | User types prompt / clicks / faces problem | Character-by-character typing cursor or **Rage Hook** (frustration → beat of silence) | Dumping text block all at once |
| **3. The Turn / Response** | `10–15s` | Product understands & responds | UI panel unfolds / slides in (`expo.out`), staggered controls (`30–80ms` apart) | Static "Done ✓" checkmark |
| **4. Live Payoff** | `15–28s` | Capability **genuinely moving** on screen | Live simulation / chart drawing / counter ticking / 3D browser tilt + spotlight zoom | Static screenshot (screenshots never prove a product works!) |
| **5. End Card** | `28–34s` | Brand mark + readable URL + CTA | Smooth pop/settle (`back.out` 10% overshoot), generous reading hold | Tiny truncated URL or abrupt cut |

### Four Proven Narrative Archetypes (`promo-video-skill`)
1. **Demo First (Cold Open):** Open immediately on the single most jaw-dropping visual feature (`0–3s`), then unpack how it works.
2. **Rage Hook:** Open with authentic user frustration (`0–4s`) → sudden 0.5s dead silence → crisp whisper/metallic-swoosh product reveal.
3. **Problem → 3 Steps → Proof → CTA:** Clean 30s B2B/founder explainer (`Problem → What It Does → 3 Staggered Feature Cards → 1 Metric Proof → URL`).
4. **Hype Reel (`10–15s`, `9:16`):** Rapid 1.5–2.5s beat-synced cuts, dramatic dark grainy gradients (or crisp Apple light mode), metallic light-sweep transitions, kinetic headlines.

---

## 3. Motion Equations & Density Standards (Anti-Generic Code Video)

When building code-based mockup/SaaS videos (Remotion, HyperFrames, Framer Motion):
- **The Unit Beat (`In / Hold / Out`):**
  - `In`: `0.6–0.95s` (`expo.out` clean professional OR `back.out` ~10% overshoot for payoff pops)
  - `Hold`: `0.67s` concept / `1.5s` full sentence (always read aloud at normal speed to size hold!)
  - `Out`: `0.5–0.87s` (`ease-in`, overlap next beat's `In` halfway through previous `Out`!)
- **Per-Letter Geometry:** Wrap each character in an `inline-block` span (`delay = 0.08s * index`) so headlines arrive as living geometry, not lifeless blocks.
- **Group Stagger:** `30–80ms` per item (cards, pills, metrics), total stagger `<500ms`.
- **Moving-Shape Transitions:** Never default to crossfades! Use expanding cards, sliding panels, metallic sheen sweeps, or mask wipes to carry the viewer smoothly into the next scene.
- **GPU-Only Properties:** Animate `transform` (`translate`, `scale`, `rotate`) and `opacity` ONLY — never `width/height/top/left`.
- **Always Move the Camera:** Apply a subtle `1.00 → 1.04` push-in or slight 3D perspective tilt (`rotateX/rotateY`) even during holds so the frame feels like physical space, not a PowerPoint slide.

---

## 4. AI-Generated Physical Product & Packaging Mockup Prompts

### A. 3D Packaging Unboxing & Physical Mockup (`6–8s`, `9:16` — Seedance 2.5 / Veo 3.1)
```text
Top-down macro studio mockup of a matte-textured packaging box for [product] resting on cool
grey honed limestone, diffused overhead softbox creating soft crisp shadows.
0–2s: Two clean hands enter symmetrically from left and right; thumbs press the magnetic lid,
which lifts straight up with a soft pneumatic sigh revealing the molded insert cradle.
2–4.5s: The hero [product] is lifted cleanly upright as subtle rim light traces its beveled
edges and matte-to-gloss finish, zero finger distortion.
4.5–6s: Hands exit frame cleanly as the camera shifts smoothly down into a low 20-degree hero
angle with the open box softly blurred behind.
Fidelity guard: Packaging dimensions, fold geometry, color palette, and product silhouette stay
strictly constant — no melting corners, warped logos, extra fingers, or flicker.
Sound: No music. Close-mic cardboard slide, faint magnetic release click, quiet studio tone.
```

### B. Exploded-View Hardware / Gadget Mockup (`6–8s`, `16:9` — Seedance 2.5 / Veo 3.1)
```text
[Hardware gadget — e.g., matte anodized aluminum wireless earbuds & charging case / smartwatch]
suspended in zero-gravity exploded-view mockup against a deep charcoal-navy gradient sweep, lit
by one large soft overhead studio light and thin cyan edge-rim lights.
0–2s: Outer shell, internal brushed-metal housing, glass optics, and precision components drift
gently apart in clean aligned spacing, catching crisp micro-reflections.
2–4.5s: Smooth 35-degree parallax orbit left as a clean specular light streak sweeps across
every seam and machined bevel.
4.5–6s: Components draw smoothly back together on magnetic rails and snap cleanly shut into the
final unified hero silhouette.
Fidelity guard: Exact part count, concentric alignment, metallic finish, and matte texture stay
locked — zero clipping, duplicate parts, jitter, or warping.
Sound: Subtle low weightless hum, crisp magnetic precision click, soft restrained chime.
```

### C. Device-in-Hand App / Poster-to-Video Mockup (`10–15s`, `9:16` — Seedance 2.5 `ref2vid`)
```text
Reference Map:
- Image 1: Exact UI screen / poster design to display cleanly on the smartphone screen ONLY.
Generate a 10-second 9:16 lifestyle device mockup shot on 50mm f/1.8 lens in warm sunlit cafe
window light, subtle breath-like handheld micro-movement.
0–3s: Over-the-shoulder close-up of a sleek matte-black bezel-less smartphone resting on a warm
oak cafe table beside a half-full ceramic latte cup; screen displays Image 1 clearly with
realistic subtle glass glare and ambient window reflection.
3–7s: A natural hand lifts the phone gently to a slight three-quarter tilt as the camera executes
a slow push-in toward the screen; warm sunlight shifts softly across the glass bezel while
Image 1 stays sharp, unwarped, and completely legible.
7–10s: Gentle pull-back framing the phone and sunlit table in shallow golden bokeh; end smoothly
mid-motion.
Fidelity guard: Screen content matches Image 1 cleanly without morphing text, distorted icons,
or warped screen corners; natural 5-finger anatomy.
Sound: No music. Quiet morning cafe room tone, faint porcelain saucer clink.
```

### D. Single Poster → 15s Animated Motion Promo (`Seedance 2.5 I2V`)
```text
Use Image 1 as the exact locked hero visual layout and art direction. Do NOT distort the main
subject or invent extra words.
0–4s: Subtle 3D parallax slow push-in (1.00x to 1.08x) separating foreground subject from
background layers; gentle atmospheric dust motes / light rays / subtle fabric or hair drift
bring the still poster alive while keeping typography crisp and steady.
4–10s: Soft golden rim light sweeps diagonally across the hero subject's silhouette as subtle
depth-of-field shift draws attention to the centerpiece; gentle breath-like camera float.
10–15s: Smooth slow pull-back settling cleanly back onto the full original composition of
Image 1 for a clean, readable hero hold.
Negative prompt: warped typography, scrambled letters, melting faces, extra limbs, abrupt jump
cuts, heavy camera shake, flickering contrast, watermark.
```

---

## 5. 125-Film Launch Corpus & Real-UI Capture Playbook (`motion-graphic-skill` · `saas-product-demo-video` · `ecommerce-video-skills`)

Distilled from analyzing **125 top software launch films** (OpenAI, Anthropic/Claude, xAI, Manus, Google):
- **Engine Split — Remotion vs. Single-File HTML/GSAP (`Claude Motion`):**
  - Use **Remotion (React)** when you need beat-locked soundtrack cuts, reusable component libraries, or batch CSV rendering (`was→now` pricing across 50 SKUs).
  - Use **Single-File HTML + GSAP / HyperFrames** when you want an instant scrubbable browser preview and deterministic headless-Chromium → FFmpeg MP4 in minutes with zero build tooling.
- **Real-UI Capture & Screenshot-to-Demo Rules:**
  - Record real product UI at **constant frame rate (CFR 60fps)** — convert any VFR screen recording (`ffmpeg -vsync cfr -r 60`) before importing!
  - Strip browser chrome, debug bars, and dummy Lorem Ipsum; drive **synthetic smooth cursor + click ripple + 1.4× spring zoom-to-region** onto the ONE button/feature that proves the value prop.
  - Pair every major UI click/transition with a crisp tactile micro-SFX (`soft mechanical click`, `air whoosh`, `warm sub-pop`) synced within `±1 frame` to the hit.
- **Pre-Launch Teaser Ladder:** Ship a `6–10s` silhouette/motif teaser 48h prior → full `30–45s` launch film (`16:9 + 9:16 + 4:5` masters) → 3 tight `12s` feature cutdowns.

---

## 6. Blender 3D Product Films & Baked Physics Recipes (`brief2mp4` · `motion-tools-and-skills` · `scenario-blender-*`)

When an AI video model cheats rigid-body physics ("parts fall & settle", "silk cloth drapes over phone", "hinged lid folds open"), switch to **deterministic Blender Cycles / Three.js Python**:
- **6 Battle-Tested Blender Motion Recipes (`brief2mp4`):** (1) Seamless infinite orbit loop · (2) Marker-driven speed retiming · (3) Real cloth-sim reveal drop · (4) Hinged mechanical chain · (5) Exact origami/packaging paper fold · (6) Planted-foot character walk (zero foot sliding).
- **Studio Render Stack:** Import CAD/GLB → PBR materials with subtle micro-roughness/fingerprint wear → 3-point motivated studio HDRI/area lights → **AgX color management** (never raw sRGB blown highlights!) → multi-pass verify (`preview frame → mesh/framing audit → final Cycles render`).
- **Image → Rigged 3D (`img2threejs` / `Meshy` / `Hunyuan3D` / `TRELLIS`):** Turn a single clean product photo into an interactive WebGL/Three.js camera-controlled turntable or isometric animated **Anatomy Explainer Machine** (live spinning internals + clean data readout) captured deterministically to MP4.
