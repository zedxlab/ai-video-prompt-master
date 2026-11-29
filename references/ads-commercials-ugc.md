# Commercials, Performance Video Ads & Viral UGC Formulas

Synthesized from `LichAmnesia/awesome-ad-video-prompts` (52 D2C ad formats), `Creatify-AI/ai-ad-prompt-guide` (SLCT + Pass³), `Clipcat-ai/awesome-tiktok-shop-video-prompts`, `DSeaStar/awesome-kling`, `cliprise/awesome-ai-ugc-video-prompts`, and `holy-templar/AD-RESTYLER`.

---

## 1. The 10 High-Converting AI Video Ad Formats

| # | Ad Format | Best Duration & AR | Best Model | Winning Mechanic |
|---|---|---|---|---|
| 1 | **Product Hero Showcase** | `6–8s` · `9:16` / `1:1` | Veo 3.1 / Seedance 2.5 / Kling 3.0 | Macro texture + motivated rim sweep + 30–180° slow orbit |
| 2 | **Authentic UGC / Selfie Review** | `8–15s` · `9:16` | Seedance 2.5 / Veo 3.1 (`NOT cinematic`) | Imperfect handheld phone angle, natural indoor light, micro-expressions |
| 3 | **Unboxing & Tactile ASMR** | `6–10s` · `9:16` | Veo 3.1 / Seedance 2.5 | Close-mic magnetic lid sigh, paper rustle, droplet impact, zero music |
| 4 | **Before / After Glow-Up** | `6–8s` · `9:16` | Veo 3.1 (`First+Last Frame`) | Identical locked framing + clean light/texture transformation |
| 5 | **Problem → Solution Hook** | `10–15s` · `9:16` | Seedance 2.5 | `0–3s` relatable frustration → `3–7s` product intervention → `7–15s` relief payoff |
| 6 | **Luxury & Premium Editorial** | `6–10s` · `9:16` / `16:9` | Veo 3.1 / Runway Gen-4.5 / Seedance 2.5 | Honed black marble, low raking key light, deep blacks, slow-mo liquid/glass |
| 7 | **Food & Beverage Physics** | `6–8s` · `9:16` | Veo 3.1 (physics king) | Espresso crema bloom, melted cheese stretch, cold condensation, backlight steam |
| 8 | **Lifestyle / Day-in-the-Life** | `10–30s` · `9:16` | Seedance 2.5 | Multi-beat morning routine (`entry → prep → pour → first sip → hero smile`) |
| 9 | **Exploded-View / Tech Levitation** | `6–8s` · `16:9` / `9:16` | Seedance 2.5 / Veo 3.1 / Kling 3.0 | Zero-gravity components drifting apart → cyan edge sweep → magnetic snap shut |
| 10 | **Ad Restyler (V2V)** | Match source | Seedance 2.5 (`edit`) / Gemini Omni | Preserve high-converting winning ad motion while swapping visual world/season |

---

## 2. The Mandatory Product Fidelity Guard (Copy Into Every Commercial!)

AI video models warp labels, melt bottle geometry, and duplicate caps unless explicitly locked. **Always end commercial prompts with a concrete fidelity guard:**
```text
The [product] holds constant geometry, cap proportions, material finish, fill level, and
[brand] label placement across every frame — no deformation, drift, melting, warping,
doubling, extra components, or temporal flicker.
```
*(Pro Tip: For small serif label typography, generate clean/minimal label geometry in video and composite the razor-sharp vector logo in post-production if exact micro-text is legally required!)*

---

## 3. Ready-to-Adapt Commercial & UGC Blueprints

### A. Skincare / Perfume Luxury Macro (`6–8s`, `9:16` — Veo 3.1 / Seedance 2.5)
```text
Editorial beauty commercial for a [brand] frosted-glass serum staged on honed wet black slate,
9:16 vertical, 6s. Single cool overhead softbox key light raking from camera-left; faint cold
mist drifting across the base.
0–2s: Extreme macro push-in at f/2.8 across tiny condensation beads sliding slowly down chilled
frosted glass, dewy specular highlights razor-sharp.
2–4s: The glass pipette lifts cleanly and one fat viscous amber droplet swells, trembles, then
releases in true slow motion to ripple across a dark mirror pool.
4–6s: Smooth 30-degree clockwise orbit wraps a warm rim highlight around the bottle edge, landing
on a steady hero three-quarter hold.
Fidelity guard: Bottle holds constant shape, frosted finish, fill level, and label placement
across every frame — no deformation, drift, melting, duplicate droppers, or flicker.
Sound: No background music. Quiet room tone, subtle glass tick, single resonant wet droplet plink.
```

### B. 360° Sneaker / Streetwear Studio Turntable (`6s`, `1:1` or `9:16`)
```text
A single hero [sneaker description — woven knit upper, sculpted matte-to-gloss midsole] rests
on an invisible acrylic turntable inside a seamless dark graphite cyclorama, tiny dust motes
drifting through a hard overhead key light.
0–2s: Low hero angle, slow dolly-in as top light rakes across knit stitching and sole texture.
2–4s: Controlled 180-degree turntable spin on its axis while a subtle cool-to-warm rim light
travels across the outsole lugs.
4–6s: Spin eases cleanly into a three-quarter front lock with a subtle natural sole settle.
Fidelity guard: Upper keeps identical lace pattern, colorway, eyelet count, and silhouette
throughout — no warping, smearing, duplicated eyelets, or temporal flicker.
Sound: No music. Soft airy whoosh, faint rubber creak, one restrained low sub settle.
```

### C. Espresso / Food Liquid-Physics Commercial (`8s`, `9:16` — Veo 3.1 Specialist)
```text
A matte off-white stoneware espresso cup sits centered on warm travertine stone, hard golden
morning side-window light slanting cleanly across the table.
0–2s: Top-down macro of a thick velvety espresso stream pouring from a polished portafilter,
surface blooming into rich tiger-striped crema as curled steam rises.
2–4s: Smooth tilt down to table level as golden backlight ignites rising vapor against deep
warm interior shadow.
4–6s: Slow lateral truck around the cup as a single raw sugar cube drops in, sending slow-motion
concentric ripples across the crema skin.
6–8s: Settle cleanly on a hero three-quarter frame with the minimalist matte coffee bag softly
out of focus behind.
Fidelity guard: Liquid holds believable thick viscosity and continuous crema surface — no broken
streams, smearing, ghosting, or boiling artifacts.
Sound: Rich espresso extraction hum, delicate steam hiss, single crisp ceramic clink.
```

### D. 15–30s TikTok Shop / Viral Multi-Beat UGC Ad (`9:16` — Seedance 2.5)
```text
Authentic 15-second 9:16 handheld smartphone UGC creator video — NOT glossy studio commercial.
Natural morning kitchen window light, slight handheld phone sway, realistic unretouched skin
texture, warm lived-in kitchen counter background. No background music; crisp close-mic voice
and natural kitchen foley only.
0–3s (Scroll-Stop Hook): Creator in casual oversized cream sweatshirt enters frame holding a
ceramic mug, leaning slightly toward front phone camera with raised eyebrows and authentic
conversational energy: "Okay, I honestly didn't expect this to actually work."
3–8s (Tactile Proof): Quick natural POV cut to hands operating the [product] — real click of
buttons, steam/foam/texture close-up in morning sunlight, zero floating objects.
8–12s (Genuine Reaction): Cut back to creator taking first real taste/test — micro-pause, eyes
widening genuinely, spontaneous unforced smile: "Wait... that's actually insane."
12–15s (Casual Hero Hold): Creator sets the [product] clearly in lower-center foreground beside
the finished result, smiling casually toward lens, ending naturally mid-nod.
Negative prompt: studio ring-light catchlights, plastic airbrushed skin, cheesy infomercial
grin, distorted hands, extra fingers, garbled text, subtitles, watermark, background music.
```

### E. Automotive / Luxury Fashion Dusk Entry (`10s`, `9:16` — Proven Live Formula!)
- **Camera + Lens:** `ARRI Alexa Mini LF + Panavision C-series anamorphic 35mm f/2.0`, `Kodak Vision3 500T`, subtle warm halation, `"extremely subtle, breath-like camera float"`.
- **IP-Safe Vehicle Description:** Describe exact silhouette + design cues (`"jet-black low-slung 911-silhouette German rear-engine sports coupe, round LED headlamps, frameless doors, crimson brake calipers"`) rather than trademarked brand names.
- **4-Beat Arc:** `0–1.8s` engine cut-off + frameless door click → `1.8–4.2s` boot meets damp stone + rising silhouette → `4.2–8.6s` door thud + watch/lapel micro-gesture + calm understated half-smirk → `8.6–10.0s` mid-stride walk past camera into golden bokeh.
- **Audio:** Pure tactile luxury foley (engine cool-down tick, latch click, boot on wet granite, solid heavy door thud) — zero music!

---

## 5. Seven UGC & AI Avatar Speaker Lanes (`scenario-ugc` · `avatar-skills` · `duix-skills`)

UGC is a **register**, not a video length: it MUST feel like a real person talking into their own phone — NOT a brand speaking through a film crew. Route each creator ad to the exact right lane:

| Lane | Best Use Case | Recommended Engine / Flow | Critical Guard |
|---|---|---|---|
| **1. Portrait + Speech Audio** | Founder testimonial or creator ad from one clean photo | Talking-avatar I2V (`Kling Avatar`, `p-video-avatar`, `HeyGen`, `Duix`) | **Empty-Hands Law:** Keep portrait hands empty & set product-free (avatar models hallucinate warped props/text!). |
| **2. Existing Video + New Script** | Localizing or testing 5 hooks on already-filmed footage | Lipsync V2V (`Kling Lipsync`, `Sync Labs`, `Duix`) | Pass **audio OR text, NEVER both** simultaneously. |
| **3. Recorded Delivery → New Face** | Real human acting energy mapped onto a brand avatar | Motion-Control V2V (`Kling 3.0 Motion Control`, `LivePortrait`) | Preserve original recorded audio (`keepOriginalSound`) for authentic human inflection. |
| **4. Generated Native-Audio Creator** | Full handheld selfie-in-car / walking-and-talking UGC | Native-audio T2V (`Seedance 2.5`, `Veo 3.1`) | Name exact vocal pace, imperfect natural light, 1 micro-gesture, `"NOT cinematic"`. |
| **5. Faceless Voiceover + B-Roll** | Fast e-commerce testing, listicles, problem→solution | Cloned/recorded VO + 4–6 I2V product/lifestyle inserts | Cut every `1.8–2.8s` on vocal phrasing; add clean captions last. |
| **6. Product Demo Inserts** | Showing real product UI, texture, or pouring proof | I2V from uploaded real product photo (`Veo 3.1` / `Kling 3.0`) | Strict Product Fidelity Guard — zero shape/label drift. |
| **7. Assembly & Safe Overlays** | Stitching A-roll + B-roll inserts + crisp CTA cards | FFmpeg / Remotion (`-16 LUFS`, explicit width/height overlays) | Drop text cards if user provided no approved brand name — NEVER invent fake brand copy! |

### Three Non-Negotiable UGC Anti-Slop Laws
1. **Read Script Aloud First:** Never feed stiff alliterative agency taglines to an AI mouth — use spoken contractions (`"honestly, I didn't expect..."`).
2. **Zero Fabricated Social Proof:** Never invent `"10,000+ 5-star reviews"` or unverified medical/performance claims — stick strictly to user-supplied facts.
3. **Imperfection IS the Format:** Tripod-locked framing, spotless studio kitchens, and 3-point lighting instantly scream "fake ad" and tank watch time.

---

## 6. Fashion Lookbooks, E-Commerce PDP Demos & Viral Surreal Commercials

### A. Fashion & Apparel Lookbook Lock (`awesome-ai-fashion-video-prompts`)
```text
Create a [6–8s] [9:16] fashion lookbook video for [exact garment, fabric weave, color, fit].
Preserve: exact garment silhouette, seam lines, fabric drape, color accuracy, and model identity.
Camera: handheld yet steady editorial side-track or macro fabric glide in soft overcast daylight.
Motion: model steps naturally into frame, executes one relaxed quarter-turn letting fabric drape naturally, holds clean hero stance.
Restrictions: zero changed garment details, zero fake logos, zero body distortion, zero extra limbs/shoes.
```

### B. Amazon / Shopify PDP Demo Spine (`awesome-ai-product-video-prompts` · `ecommerce-video-skills`)
- **4-Beat Structure (`10–12s`):** `Hook (0–2s: action starts immediately, e.g. fruit drops into portable blender)` → `Mechanism (2–6s: hand presses power button, smooth real-time operation)` → `Visual Proof (6–9s: finished smoothie pours cleanly into glass)` → `Hero Rest (9–12s: product + proof side-by-side with clear safe zone for offer text)`.
- **Flash-Sale Batching:** Render exact price math (`was $79 → now $47`, promo code, countdown) programmatically via Remotion/FFmpeg overlays — NEVER rely on AI diffusion to spell prices!

### C. High-Share Surreal Viral Commercial Archetypes (`ViralVideoPrompts`)
- **Giant Hand Reveal:** Oversized photorealistic hand gently places full-size sneaker/perfume onto a city plaza while miniature pedestrians pause in awe.
- **Miniature Workforce:** Tiny 3-inch chefs/artisans building, glazing, or polishing a giant hero burger, espresso cup, or luxury handbag.
- **Macro Ice & Liquid Refraction:** Product encased in cracking crystal-clear glacial ice melting into slow-motion studio water splashes (best on **Veo 3.1**).
- **Museum Living-Canvas Transition:** Classic oil painting on a gallery wall ripples seamlessly into photorealistic 3D motion revealing the hero product stepping out of the frame.
