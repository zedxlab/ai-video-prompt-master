# Cartoon, 3D Animation, Anime, Claymation & Visual Explainers

Synthesized from `Anil-matcha/zack-d-films-ai-video-generator`, `zeshanyousaf/zeesh-skills`, `artemnovitckii/claude-animation-skills`, `adilfuza94-cpu/pixar-cinematic-prompts-skill`, `jnMetaCode/ai-shortfilm-prompts`, and `issastash/AI_Complete_Prompting_Guides`.

---

## 1. Animation Style Router

| Style | Visual Signature Keywords | Camera & Pacing Rule | Best Model |
|---|---|---|---|
| **Pixar / Disney Cinema 3D** | `ultra-realistic 3D animated cinema, soft subsurface scattering (SSS), tactile fur/fabric micro-threads, expressive big-eye appeal, warm volumetric lighting` | Slow push-in / steady medium close-up, subtle breath-like float | Seedance 2.5 (`ref2vid` w/ BG-less RGBA sheets) / Veo 3.1 |
| **Zack D. Films 3D Explainer** | `stylized 3D educational animation, clean polymer clay/plasticine shader with subtle SSS, semi-translucent anatomical/mechanical cutaway, dark clean studio backdrop, macro 85mm shallow DOF` | Fast **2–4s cuts**, hook ≤3s, slow-mo impact + short shake, bold 1–3 word chunk captions | Keyframes (`FLUX.2/Seedream`) → Veo 3.1 / Seedance 2.5 + FFmpeg |
| **Anime / Studio Ghibli / Sakuga** | `hand-drawn 2D cel animation, painterly gouache backgrounds, expressive wind-swept hair, crisp ink lineart, dramatic speed-lines / impact frames (sakuga)` | Intentional animated beats (24fps or 12fps "on twos" feel), golden sunbeams / drifting petals | Seedance 2.5 / MiniMax H3 / Kling 3.0 |
| **Stop-Motion / Claymation** | `tactile miniature plasticine clay figurines, visible thumbprint texture, miniature felt fabrics, physical practical studio lamps, subtle 12fps stepped stop-motion cadence` | **Deliberately BREAKS smooth camera breathing** — tripod-locked miniature lens + slight stepped frame feel! | Seedance 2.5 / Veo 3.1 |
| **Talking-Animal 3D Vlog / Gangster Drama** | `anthropomorphic upright 3D animals, photorealistic fur simulation, tailored human wardrobe, expressive muzzles, natural lip-sync` | Lock BG-less transparent RGBA full-body turnaround PNGs per character (`FLUX.2 [max] + BiRefNet 2`) → pass as `Image 1..N` | Seedance 2.5 `ref2vid` |
| **Procedural / Stylized Reels (Kurzgesagt · Voxel · Low-Poly · Dan Koe)** | Flat geometric gradients with crisp shadows (Kurzgesagt) / blocky sunlit voxels (Minecraft) / faceted matte polygons / stark black-and-white minimal ink line-art | Crisp kinetic timing, bright clean studio sky or deep space backdrop, 2.5 words/sec narration | Three.js / Remotion / Seedance 2.5 |

---

## 2. Pixar / Disney 3D Cinema Master Rules & 10-Lighting Matrix

Always lock character identity FIRST via **dedicated full-body transparent PNG reference sheets** (or exact facial-proportion prose: eye spacing, muzzle/nose shape, fur/hair color, exact wardrobe materials & accessories). Add `"identical facial features and proportions across all frames, no identity drift"`.

### 10 Cinematic Lighting Recipes for 3D Animation
| Lighting Mood | Exact Prompt Keywords |
|---|---|
| **Golden / Magic Hour** | `soft low-angle golden sunlight from side/back, long warm shadows, glowing hair/fur rim light, drifting dust motes` |
| **Blue Hour / Twilight** | `cool steel-blue dusk ambient with warm 3200K practical streetlamp accents, soft twilight sky glow` |
| **Strong Rim / Backlight** | `crisp warm rim backlight separating silhouette and fur edges from shadowed foreground` |
| **Rembrandt Portrait** | `warm key light 45° side-front creating classic soft triangle highlight on cheek, gentle fill, rich shadows` |
| **Butterfly / Beauty** | `elevated soft key light directly front-above, tiny clean shadow beneath nose, flattering even SSS shading` |
| **Split Dramatic Tension** | `hard motivated key illuminating exactly one half of face, opposite side falling into soft deep shadow` |
| **Volumetric God Rays** | `visible diagonal sunlight beams cutting through mist/window haze, floating glowing air particles` |
| **Practical Interior Glow** | `motivated warm desk lamp / chandelier / hearth glow as sole key light, natural soft wall bounce` |
| **Warm / Cool Contrast** | `warm amber key lighting on hero character against cool slate-blue shadowed background` |
| **Softbox Tender / Medical** | `large diffused overhead softbox key, zero harsh shadows, gentle luminous subsurface skin glow` |

---

## 3. Zack D. Films 3D Curiosity-Loop Explainer Playbook

### The Viral Script Skeleton (`30s`, `~75–90 words` at `2.5 words/sec`)
1. **Beat 1 — Hook (`0–3s`):** Strange question or `"If you..."` visual shock opening an irresistible curiosity loop.
2. **Beat 2 — Misconception (`3–8s`):** `"Most people think..."` (wide establishing shot + immediate reaction).
3. **Beat 3 — The `"But"` Twist (`8–12s`):** Short `100ms` dip to black / whip cut introducing the surprising truth.
4. **Beat 4 — Cutaway Mechanism (`12–24s` — longest hero beat):** Macro **semi-translucent anatomical or mechanical cross-section** showing the hidden process in slow motion + subtle red force-ripple / glow indicator.
5. **Beat 5 — Payoff (`24–30s`):** Clean visual resolution closing the hook loop.

### 5-Part 3D Cutaway Keyframe & Video Prompt Formula
```text
[SUBJECT & MECHANISM ACTION] + [CHARACTER/CUTAWAY SHEET REF] + [3D POLYMER CLAY / SSS SHADER] +
[MACRO 85MM LIGHTING & CAMERA] + [DARK CLEAN STUDIO BACKDROP]
```
**Worked Example:**
> A sleek glossy 3D mechanical latch inside a cutaway wooden bookshelf wall clicks downward as a hidden brass lever pivots, releasing a coiled steel tension spring in crisp slow motion. Stylized 3D educational animation, clean polymer clay and brushed metallic shaders with subtle subsurface scattering (SSS) and glossy specular highlights, semi-transparent wood wall cross-section revealing the inner gears. Macro 85mm lens with shallow depth of field, vibrant cool-blue rim light, bright soft overhead studio key light, crisp ambient occlusion, dark clean charcoal studio backdrop. Subtle camera shake on the latch snap, slow push-in toward the releasing spring. Sound: Crisp mechanical click, resonant metallic spring uncoil, subtle bass thump on impact, no background music.
> Negative prompt: photorealistic human photography, 2D flat vector, messy cluttered room, grainy low-res noise, blurry gears, anime lineart, subtitles, watermark.

---

## 4. Anime, Claymation & Talking-Animal Templates

### A. Anime Emotion Multi-Shot (`12s`, `16:9` — Seedance 2.5 / Kling / MiniMax)
```text
High-quality hand-drawn 2D Japanese theatrical anime film, painterly gouache sunlit classroom
background, crisp fine ink linework, warm nostalgic afternoon light beams with drifting dust.
0–4s (Medium Close-Up): A teenage girl with wind-tousled dark indigo hair sits beside an open
window, turning an unopened cream paper envelope carefully between both hands; soft breeze
lifts loose hair strands across her cheek as her eyes narrow with quiet curiosity.
4–8s (Tight Close-Up on Face): Clean cut as she unfolds the letter — eyes widening subtly,
lips parting in a quiet breath, warm afternoon sunbeam sliding across her irises as a small
genuine smile rises.
8–12s (Medium Shot, Gentle Pull-Back): She presses the folded letter softly against her chest
and closes her eyes as pale cherry blossom petals drift silently past the open sunlit window
behind her.
Consistent 2D anime character design and ink weight across all cuts; natural fluid animation.
Sound: Soft afternoon breeze, crisp paper unfold rustle, distant school bell chime, no score.
Negative prompt: 3D CGI render, plastic skin, distorted hands, extra fingers, flickering hair
color, subtitles, watermark.
```

### B. Tactile Stop-Motion / Claymation (`10s`, `9:16` or `16:9`)
```text
Handmade stop-motion plasticine claymation miniature film, shot on macro 50mm lens at tactile
12fps stepped stop-motion cadence (deliberately locked tripod miniature camera — NO smooth CG
interpolation or digital motion blur). Visible tiny sculptor thumbprints on soft terracotta
clay skin, miniature stitched wool felt sweater, warm practical tungsten miniature desk lamp
lighting a tiny cozy workshop diorama.
0–4s: A tiny round-eyed clay baker carefully lifts a miniature wooden rolling pin, slight
squishy clay compression on his hands as he rolls pale dough on a flour-dusted tiny table.
4–7s: A tiny clay cat peeks curiously over the table edge, blinking twice with chunky stepped
stop-motion charm, flicking a small puff of miniature flour dust into the warm lamp beam.
7–10s: The baker pauses with flour on his nose, eyebrows popping upward in comic surprise,
holding a charming handmade miniature tableau.
Sound: Tiny dry clay taps, miniature wooden rolling sound, soft playful cat squeak, no music.
Negative prompt: smooth 60fps CGI, glossy plastic 3D, photorealistic human, fluid digital warp,
subtitles, watermark.
```

### C. Multi-Character 3D Talking-Animal Cinema (`15s`, `9:16` — Proven Live Pipeline!)
1. **Asset Prep First:** Generate individual full-body, front-facing **transparent RGBA PNGs** (`FLUX.2 [max]` on neutral `#737373` studio backdrop → `BiRefNet 2` background removal) with strict visual consistency locks (fur pattern, eye color, exact outfit & jewelry).
2. **Anti-Human / Anti-Chibi Lock (`OnlyShot`):** For EVERY non-human / anthropomorphic animal or creature protagonist, explicitly include **`NOT human — preserve full animal head, snout/muzzle, ears, fur simulation, and species proportions`** so video models never drift toward human/chibi anatomy.
3. **Visual Reference Map:** Pass 2–4 active cast PNGs into Seedance 2.5 `ref2vid` (`Image 1`, `Image 2`, `Image 3`) and lock `"Preserve exact species, face, fur pattern, clothing, and accessories from each reference image"`.
4. **Cut cleanly between single speakers** in steady medium close-ups using the **Voice & Lip-Sync System** (`references/voice-lipsync-continuity.md`).

---

## 5. Hand-Painted Cartoons, 82 Art Forms, Blender 2.5D & Lyric MVs (`ClaudeAnimationBase` · `brief2mp4` · `vocaloid-style-mv-pipeline`)

### A. Hand-Painted Watercolour / Storybook Cartoons (`p5.js` + `p5.brush`)
- **Acted Emotion Library:** Never animate generic smiling blobs — plan from concrete acted beats (31 distinct facial/body poses: hesitant peek, puffed-cheek stubbornness, slumped defeat, wide-eyed epiphany, triumphant hop).
- **Visual Craft:** Textured cold-press paper background layer, organic hand-drawn charcoal/ink outlines with slight frame-to-frame line boil (`8–12fps` on twos/threes), loose bleeding watercolour fills, and gentle squash-and-stretch anticipation frames.

### B. Blender Grease Pencil 2.5D & Sculpted Hair/Fur (`scenario-blender-*`)
- **2.5D Hybrid Look:** Build real 3D camera parallax sets in Blender + draw expressive Grease Pencil ink strokes & Line Art modifiers directly onto 3D meshes for *Spider-Verse* / *Arcane* painterly motion.
- **Fur & Micro-Surface Realism:** Combine Essentials hair curves with density masks/partings + soft subsurface scattering (SSS) + AgX color management so 3D creatures feel touchable rather than waxy.

### C. Vocaloid / Hand-Drawn Lyric Music Videos & 82 Art-Form Style Shifts
- **Lyric MV Pipeline:** Lock character expression sprites/keyframes + beat-synced kinetic typography + WebGL/Canvas2D camera sweeps synced to bar markers.
- **Style-Transfer & 82 Art Forms:** Specify the EXACT historical/tactile medium instead of generic "artistic" (`Madhubani folk ink & mineral pigment`, `Japanese Ukiyo-e woodblock grain`, `1920s silent-film iris matte & sepia flicker`, `risograph halftones`, `synthwave VHS scanlines`, `impasto palette-knife oil paint with visible brushstroke ridges`).
