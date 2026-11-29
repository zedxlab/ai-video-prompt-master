# Model-Specific Prompt Compilers (2026)

Always compile the director's brief into the **exact native grammar** of the target model. Never copy a structured Seedance timestamp sheet into LTX-2.5, and never paste `no X` phrases into Runway Gen-4.5 or Veo's negative field.

---

## 1. Seedance 2.5 & 2.0 (ByteDance)

### Specs & Multimodal Limits
- **Seedance 2.5:** `4–30s` (or `-1` auto); `480p / 720p / 1080p`; up to **50 references** (`30 images`, `10 videos`, `10 audio`; max `30s` total ref video, `30s` total ref audio); `omni_reference_task_type`: `auto | reference | edit | extend`; optional `return_last_frame: true`.
- **Seedance 2.0:** `4–15s`; up to `12 files` (`9 img`, `3 vid`, `3 aud`).

### Reference Binding Syntax (`@Image` / `Image N`)
Give every attached file **ONE explicit job** and state what NOT to copy:
```text
REFERENCE MAP:
- Image 1: Character A face, hair/fur, and exact wardrobe ONLY.
- Image 2: Interior room architecture and golden-hour lighting ONLY.
- Video 1: Slow tabletop orbit camera movement ONLY; do NOT copy Video 1's person or room.
- Audio 1: Character A's native spoken voice timbre and cadence ONLY.
```

### Three Proven Prompt Modes
1. **Micro-Timed One-Take (`10–15s` — Viral Selfies, Luxury Reveals, Action):**
   Sub-second timestamp slices (`0.00–1.25s`, `1.25–2.25s`, `2.25–4.50s`...) with dedicated `Character & first frame`, `Light & space`, `Timing, action, composition & expression`, `Sound`, and `Negative prompt:` sections. Ideal for physical light-to-shadow shifts, natural phone-lens perspective, and candid micro-expressions.
2. **Multi-Stage Long Take (`20–30s`):**
   Use explicit state handoffs (`[STAGE ONE · 0–10s]` → `[STAGE TWO · 10–20s]` → `[STAGE THREE · 20–30s]`) with `Opens with / Carried over / Main event / Ends with` + `[KEEP CONSISTENT]` lock so identity, headcount, and prop ownership never drift.
3. **Region Edit & Video Extension:**
   - **Edit (`omni_reference_task_type: "edit"`, `aspect_ratio: "adaptive"`, `duration: -1`):** `"Take Video 1. Replace ONLY {original subject} with {new subject from Image 1}. Do not alter camera movement, timing, lighting, contact shadows, or background."`
   - **Extend (`omni_reference_task_type: "extend"`):** Set `duration` equal to the added seconds; describe exact carry-over motion from the final frame.

### Critical Live-Tested Gotchas
- **`OutputAudioSensitiveContentDetected` Fix:** ByteDance's audio copyright filter blocks clips when generated music resembles copyrighted songs/film scores (e.g., asking for "Bollywood score" or "pop music"). **Always specify `"No background music, no musical score, no singing — crystal-clear spoken dialogue / natural foley only"`** and add royalty-free music in post.
- **Strict IP Filter:** Never use trademarked names (`Porsche`, `Iron Man`, `Gundam`, `Nike`). Describe the exact iconic geometry/silhouette instead (`"jet-black low-slung 911-silhouette German rear-engine sports coupe, round LED headlamps, frameless doors, crimson brake calipers"`).
- **Encoding Note:** Raw Seedance MP4s are often **10-bit HEVC (`yuv420p10le`)**, which fails in some web/mobile players — transcode final exports to **8-bit H.264 (`yuv420p`, `-movflags +faststart`) + AAC 44.1 kHz stereo**.

---

## 2. Google Veo 3 / Veo 3.1 & Google Flow

### Specs & Modes
- **Segment length:** `4s`, `6s`, or `8s` (extend in `7s` hops); `720p` / `1080p`; native synchronized audio (dialogue, SFX, ambience).
- **Modes:** Text-to-Video, Image-to-Video, **First + Last Frame Interpolation**, Reference-to-Video (`@PascalCase` handles in Flow), Masked Edit.

### Structured Cinematography Blueprint
```text
NO TEXT IN THE IMAGE: do not render words, labels, captions, or watermarks.

Project & Format: [Format], [16:9 or 9:16], [8s]
Cinematography:
  Camera & Lens: [e.g., ARRI Alexa Mini LF, Anamorphic 35mm]
  Shot & Angle: [e.g., Medium close-up, eye-level]
  Movement: [e.g., Slow dolly-in, subtle breath-like handheld float]
  Lighting: [Key direction + Kelvin temp, e.g., 3200K warm key 45° left; soft fill right 2 stops down; rim light behind]
Subject & Action:
  Subject: [@CharacterHandle + concrete physical specs + 2 imperfections]
  Action: [Chronological beat-by-beat physical motion; start expression → end expression]
  Environment: [Foreground, midground, background depth + active physics/atmosphere]
AUDIO:
  Dialogue: [@CharacterHandle (voice tone, language/accent): "Exact verbatim line."]
  SFX & Ambience: [Specific diegetic foley; quiet room tone]
  Music: [None / restrained cue]
```

### Veo-Specific Rules
1. **Physics Superpower:** Lean into Veo 3.1 for pouring liquids, crema/foam, silk/cloth drape, condensation, steam, fire, and wet reflections.
2. **Override Cinematic Default for UGC:** Veo looks too polished for casual social videos unless explicitly told: `"Shot on iPhone 15 front camera, casual authentic UGC. NOT cinematic. Slightly imperfect natural window light, slight handheld blur."`
3. **Google Flow Continuity:** Always assign `@PascalCase` handles (`@Maya`, `@CafeCounter`), storyboard stills first (`GENERATE THE STORYBOARD IMAGE NOW.` in `2x2` or `3x3` grids), and avoid em dashes (`—`) in Flow scripts.
4. **Negative Prompt Field Rule:** Plain comma-separated nouns ONLY (`blurry face, extra fingers, watermark, subtitles`). **NEVER** write `no text` or `don't blur` inside Veo's negative field.

---

## 3. OpenAI Sora 2 / Sora 2 Pro

### Specs & Modes
- **Durations:** `4s`, `8s`, `12s` (Pro up to `25s` single-pass on select surfaces); `720p` (Standard) or `720p/1080p` (Pro); T2V + I2V + native synced audio.

### Official 5-Block Cinema Blueprint
```text
[Plain, vivid visual scene description: exact subjects, material wardrobe, location, weather, light quality, camera/lens aesthetic.]

Cinematography:
  Camera shot: [Framing + angle + ALWAYS prefix move with "slow" or "gentle"]
  Mood: [Color palette and tonal anchor]

Actions:
  - [Beat 1: specific observable action with timing/count]
  - [Beat 2: physical transition or reaction]
  - [Beat 3: clean resolution / resting beat]

Dialogue (optional — short and natural):
  [Character (calm, natural tone)]: "Short spoken line."

Background Sound:
  [Ambient sound cues and physical foley — serves as pacing/rhythm anchor]
```

### Sora 2 Rules
1. **Slow Your Camera:** Sora defaults faster than expected — always write `"very slow dolly forward"`, `"gentle tracking shot"`, or `"locked static shot"`.
2. **No Negative Prompt Field:** Fold guardrails naturally as positive descriptions (`"clean unbranded matte bottle, single continuous shot, natural skin texture"`).
3. **Triple-Layer Lookalike Guard:** Avoid trait-bundles resembling real celebrities or copyrighted characters even without naming them.
4. **Weaknesses:** Garbles fine small text and merges faces in dense multi-person conversations — keep talking subjects to 1–2 clearly separated people.

---

## 4. Lightricks LTX-2.5 / LTX-2 (Open-Weights Local / ComfyUI)

### The Sacred LTX Rule: PURE CHRONOLOGICAL PROSE ONLY
LTX-2.5 uses a **Gemma 4 12B** text encoder trained on rich natural cinematography descriptions:
- **NEVER** use JSON, markdown headers, field labels (`Camera:`, `Lighting:`), bullet points, or `Shot 1:` / `Shot 2:` lists inside the prompt.
- **ALWAYS** write **ONE flowing chronological paragraph in PRESENT TENSE** (`"walks"`, `"turns"`, `"speaks"`).
- **STRICT LIMIT:** **One dominant action per shot.** Never cram multiple sequential actions into a single-shot prompt.
- **NO numeric camera math** (`"pans at 2°/sec"` fails; write `"The camera slowly pans right"`).
- **NO abstract emotion labels** (`"sad"` fails; write `"his gaze drops to the table, knuckles tightening around the cup, voice cracking"`).

### The 6-Part Prose Sequence (Weave in Exact Order)
1. **Establish the Shot** (scale, angle, film/camera marker: `"A medium close-up shot on 35mm documentary film..."`)
2. **Set the Scene** (ONE coherent light source, color palette, surface textures, weather/atmosphere)
3. **Describe the Action** (present tense, flowing single dominant action)
4. **Define Character(s)** (age, hair, wardrobe materials, physical emotion cues)
5. **Camera Movement** (explicit path + ending state; even `"The camera remains static throughout"` — for I2V, describe motion *after* frame 1!)
6. **Describe the Audio** (LTX-2.5 natively generates synced A/V — weave ambience, foley, voice timbre, and exact quoted dialogue `"..."` with language/accent).

### LTX-2.5 Native Multi-Shot (2–4 Cuts in ONE Paragraph)
- Keep ONE chronological paragraph — introduce every cut with a named transition: `"A hard cut transitions to..."`, `"A match cut connects to..."`, `"The image dissolves into..."`.
- At every cut: **re-establish shot scale**, **re-identify recurring characters by visual anchor** (`"the man in the damp olive trench coat, earlier by the door, now..."`), and **state audio continuity** (`"while the steady rain continues uninterrupted underneath"`).

### LTX-2.5 Technical Parameters (Local / ComfyUI)
- **Frames:** `num_frames % 8 == 1` (`25, 49, 73, 97, 121...`) OR omit `--num-frames` to use the **Duration Head**.
- **Resolution:** Divisible by `32` (Stage 1 e.g. `768×512` / `544×960` → Stage 2 `2×` spatial upscaler).
- **Pipelines:** `DistilledPipeline` (`8 steps`, `CFG=1.0`, fast) · `DFR` (`dfr_pipeline` + detailing IC-LoRA, production quality) · `RetakePipeline` (regenerate a time slice) · `DubItPipeline` (rephrase speech matching speaker identity & lip sync).

---

## 5. Companion Model Quick-Adapters

| Model | Syntax & Prompt Rules | Negative Prompt Rule | Watch-Out |
|---|---|---|---|
| **Kling 3.0 / Omni** | Structured shot + physical action + motion control; `5–15s`; EN or ZH | Dedicated field — great for `sliding feet, extra fingers, rubber limbs, morphing props` | Aggressive pre-gen word filter rejects entire prompt on 1 flagged anatomy/contact word. |
| **Wan 2.7** | Clear physical motion prose (`2–15s`, `720p/1080p`); EN or ZH (ZH boosts start/end frame adherence) | Robust dedicated negative field | Lenient when self-hosted; keep physics simple on fast turns. |
| **MiniMax H3** | Explicit `<Subject N>` / `<Picture N>` ref syntax; `4–15s` with synced audio | Sparse negative field (specific artifacts only) | Ultra-fast Turbo/Hyper tiers (~14s) great for rapid action/stylized drafts. |
| **Runway Gen-4 / 4.5** | Crisp, concise positive cinematography; `5s` or `10s`; VFX & commercial king | **NEVER use negative prompts or `no X` phrasing!** (`no X` can summon `X`.) | Describe ONLY what must appear on screen. |
