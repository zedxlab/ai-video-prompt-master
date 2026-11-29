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
