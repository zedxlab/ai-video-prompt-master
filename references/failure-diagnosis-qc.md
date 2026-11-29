# Failure Diagnosis (F1–F19), Triage Tree, Cost Ladder & Auto-Enhancer QA

Synthesized from `wuwangzhang1216/DirectorSKILL` (`failure-modes.md`), `OSideMedia/higgsfield-ai-prompt-skill` (`DISCIPLINE.md` + `FAILURE-MODES.md`), `A-cat-with-carrots/OnlyShot` (17 Seedance failure modes), `hanshs474/seedance-prompts-mcp` (150-clip empirical audit), `EveryInc/product-launch-video` (4-critic review), and `Creatify-AI/ai-ad-prompt-guide` (Pass³ QC).

> **Core Discipline:** Never mindlessly re-roll seeds ("seed roulette"). Diagnose the exact failure code (`F1–F19`), apply the cheapest fix on Cost Ladder `L1–L7`, and obey the **Three-Strike Rule** (after 3 failed takes of a shot, stop tweaking adjectives and split or redesign the shot).

---

## 1. The 60-Second Triage Tree & Coded Failure Manual (F1–F19)

Watch the generated clip once at `1×`, once at `0.25×` (or extract a 6-frame contact strip via FFmpeg). Collect **one code per symptom**:
- **1 code:** Follow its lowest `L` fix first.
- **2 codes in the same clip:** The shot is over-scoped — jump straight to **L5 (split/re-plan)**!
- **3+ codes in the same clip:** It is NOT one shot; split it into 2–3 focused `3–5s` shots!

| Code | Failure Name | Exact Observable Symptom | Cheapest Proven Fix (Start Lowest L) |
|---|---|---|---|
| **F1** | Identity / Wardrobe Drift | Face, fur, hair, or outfit morphs mid-clip into a different person/garment | `L1`: Add verbatim Character Anchor Block + ≥2 unique markers · `L2`: Shorten duration (`8s→4–5s`) · `L4`: Generate clean neutral-grey ref sheet & switch to `ref2vid` / `I2V` |
| **F2** | No Motion / Slideshow | Nothing moves, or only faint zoom/parallax over a frozen still | `L1`: Replace static descriptions with explicit present-tense verb + physical trajectory + terminal end state · `L2`: Increase motion strength / cut excessive static adjectives |
| **F3** | Geometry Melt / Warping | Limbs fuse, furniture bends, metal/bottle warps, background breathes | `L1`: Add rigid-body **Product/Physics Fidelity Guard** + cut simultaneous motions to ONE · `L2`: Lower motion strength, shorten clip · `L5`: Lock camera static |
| **F4** | Action Ignored | Subject moves, but ignores the requested action entirely | `L1`: Move the primary action to sentence 1–2; remove competing secondary details; specify visible start pose → mid action → end pose |
| **F5** | Unfinished Action (No End State) | Action begins but clip cuts off mid-motion or stalls awkwardly | `L1`: Explicitly write the **terminal pose/end state** + micro-timestamps · `L2`: Match clip duration to real physical timing (don't cram 9s of action into 4s) |
| **F6** | Unrequested / Restless Camera | Camera drifts, zooms, orbits, or whips when not asked | `L1`: Explicitly state `"The camera remains locked static throughout"` or name exact start-and-stop trigger (Fincher Rule) · `L2`: Reduce motion strength |
| **F7** | Continuity Break Across Cuts | Shot N's starting pose, hand, prop, or screen direction contradicts Shot N-1's ending | `L4`: Extract last frame of Shot N-1 as first-frame `I2V` / `extend` anchor, OR cut to an insert/reaction shot to bridge the seam cleanly |
| **F8** | Era / World Anachronism | Modern phone/LED/outfit leaks into historical or fantasy scene | `L1`: Specify concrete era-authentic materials/props positively + ban anachronisms in negative field (where supported) |
| **F9** | Ghost Duplication / Extra Subject | Extra person, second bottle, duplicate shoe, or stray animal pops in | `L1`: State exact numeric counts (`"exactly one bottle, exactly two people — left and right"`) + empty-set rule |
| **F10** | Hands, Fingers, Eyes, Teeth Glitches | Extra fingers, rubbery grip, cross-eyed gaze, melting teeth | `L1`: Avoid intricate finger gymnastics or tiny gripped props in wide shots; frame either macro hand insert OR keep hands naturally rested (`Empty-Hands Rule` for avatars!) |
| **F11** | Garbled Text / UI / Watermarks | Random alien letters, burned subtitles, fake logos, UI artifacts | `L1`: Add `"No subtitles, no on-screen text, no captions, no logos, no watermark"` (or `NO TEXT IN THE IMAGE` for Veo); composite real crisp typography in FFmpeg/Remotion post! |
| **F12** | Shifting / Flat Lighting | Key light jumps sides, flickers, or turns flat overcast mid-clip | `L1`: Declare ONE motivated light source with exact angle + Kelvin temperature; turn OFF neutral ref-sheet lighting prompts during dramatic scene generation! |
| **F13** | Rubbery / Wrong Speed | Slow-mo floatiness, frantic jitter, or unnatural mid-clip speed ramp | `L1`: State explicit real-time cadence (`"natural real-time 24fps walking pace"`) + prefix Sora camera moves with `"slow"` · `L2`: Adjust duration to match distance traveled |
| **F14** | Broken Physics / Weight / Contact | Sliding feet, weightless fall, liquid defying gravity, door hinges backwards | `L1`: Name physical contact points (`"rubber sole plants firmly on wet concrete"`, `"heavy door swings cleanly outward on brass hinges"`) · `L4`: Route physics-heavy shots to **Veo 3.1** or baked **Blender** |
| **F15** | Audio / Lip-Sync Mismatch | Wrong person's mouth moves, non-native accent, clipped syllables, copyright rejection | `L1`: Single speaker per shot, native script (e.g., Devanagari Hindi), ≤12 words/5s, `"only active speaker moves mouth"`, AND **`"No background music, no musical score, no singing"`** on Seedance 2.5! |
| **F16** | Style / Grade Drift | Palette, film grain, or lens look shifts mid-sequence (e.g., 3D animal morphing chibi-human) | `L1`: Repeat exact Unified Color Grade & optics block verbatim; add `NOT human / preserve exact species anatomy` clause for creatures/animals · `L4.5`: Apply unified FFmpeg LUT/color grade across all clips |
| **F17** | Bad Framing / Cropped Head | Head sliced off, subject stuck behind TikTok UI icons, wrong aspect ratio | `L1`: Specify exact shot scale (`"medium shot from mid-torso up with generous headroom"`) + verify platform safe-zone margins (`top 14%`, `bottom 22%`, `right 15%` clear on `9:16`) |
| **F18** | Visible Extend Seam / Pulse | Hard jump, pose reset, or brightness pop at a video-extension boundary | `L4.5`: Trim 2–4 frames around seam + `30ms` audio crossfade in FFmpeg, OR stitch across a brief motion/empty-frame transition |
| **F19** | Object Permanence Loss | Prop vanishes or mutates after passing behind a hand/body occlusion | `L1`: Eliminate the mid-shot occlusion, OR `L5`: split into two clean shots so the occlusion happens cleanly on the cut! |

---

## 2. The Cost Ladder (L1 → L7) & Discipline Laws

Always repair from **cheapest to most expensive**:
| Level | Intervention | Cost | When to Use |
|---|---|---|---|
| **L1** | **Prompt Edit** (change ONE variable at a time!) | ~2 min + 1 render | Any single failure `F2, F4, F5, F6, F8, F9, F11, F13, F15, F19` |
| **L2** | **Parameter Tweak** (duration down, motion down, resolution `480p` draft → `1080p` final, seed lock) | ~1 min + 1 render | `F1, F3, F6, F13, F19` |
| **L3** | **Seed Re-Roll** *(Last resort for stochastic glitches only!)* | 1 render | ONLY when prompt & params are verified sound and glitch is purely random (max 2 tries!) |
| **L4** | **Keyframe / Ref-Sheet Upgrade** (fix the still first — **18× cheaper** than fixing video!) | 1 cheap image + 1 video | `F1, F7, F10, F12, F16` — switch T2V → I2V / First+Last Frame / `ref2vid` |
| **L4.5** | **Post-Production Rescue (FFmpeg / Grade / Mix / Trim)** | $0 (local compute!) | `F16` (grade match), `F18` (trim seam + 30ms fade), loudness/ducking, burned captions, 8-bit H.264 transcode |
| **L5** | **Re-Plan / Split Shot** | 5 min planning | **Mandatory when ≥2 failure codes appear in one clip, OR after 3 strikes!** |
| **L6/L7** | **Switch Model Engine or Cut the Shot** | Model swap | Heavy physics → Veo 3.1 · 30s multi-ref → Seedance 2.5 · Exact UI text → Remotion/HyperFrames · Zero story job → Delete shot! |

### Three Non-Negotiable Production Discipline Laws
1. **Single-Variable Iteration:** Change ONE thing per retry (camera OR light OR action OR duration) so you know what actually fixed the shot.
2. **Storyboard-First Economics (18× Cheaper):** For multi-shot films, ads, or dramas, generate & approve keyframes/turnarounds FIRST (`FLUX.2 / Seedream / GPT Image`) before burning expensive video credits.
3. **4-Batch / Three-Strike Stop Rule:** If a shot fails 3 times, STOP rolling seeds — either fix the keyframe (`L4`), split the action (`L5`), or change engines (`L6`).

---

## 3. Seedance 2.5 & Multi-Model Platform Gotchas (Live-Tested)

| Symptom / API Error | Root Cause | Proven Fix |
|---|---|---|
| `OutputAudioSensitiveContentDetected` (Seedance 2.5) | Prompt asks for `"Bollywood"`, `"pop music"`, `"cinematic score"`, or model hums melody resembling copyrighted tracks | Write explicitly: **`"No background music, no musical score, no singing — crystal-clear spoken dialogue / natural foley only"`**; add royalty-free score via FFmpeg `sidechaincompress`! |
| Content Moderation / IP Block | Real celebrity names, trademarked cars/brands (`Porsche`, `Nike`, `Iron Man`, `Pixar`, `Disney`) | Describe unmistakable physical geometry/craft instead (`"low-slung jet-black 911-silhouette German rear-engine sports coupe"`, `"ultra-detailed theatrical 3D CGI animation"`) |
| Video Won't Play in Browser / WhatsApp | Raw Seedance/Veo MP4 uses **10-bit HEVC (`yuv420p10le`)** | Always run FFmpeg delivery export: `-c:v libx264 -pix_fmt yuv420p -crf 17 -c:a aac -ar 44100 -ac 2 -movflags +faststart` |
| Raw `curl` / `bash` Chinese/Unicode Quoting Hang | Shell escaping breaks UTF-8 Devanagari/Chinese prompts | Always pass JSON payloads via Python (`json.dumps` / `subprocess` args list), never brittle shell string concatenation |
| Neutral Ref-Sheet Lighting Bleeds Into Scene | Appending neutral flat-lighting prompt tokens to dramatic scene prompts | **Visual Fingerprint Phase Isolation:** Use flat `#737373` lighting ONLY on Ref Sheets; turn it OFF on scene keyframes/videos |
| Anthropomorphic Animal Turns Into Human/Chibi | Model human-body prior overrides animal anatomy | Add explicit **`NOT human — preserve full animal head, snout/muzzle, ears, fur simulation, and species proportions`** lock |

---

## 4. Pass³ Rendered QC + 4-Critic Launch Review

### Pass³ Automated + Visual QC (Mandatory Before Delivering ANY Video)
1. **Pass 1 — Physics, Anatomy & Stream Probe:** Run `ffprobe` (resolution, exact fps, duration, codec `h264 yuv420p`, `aac 44100Hz`, loudness `-16 LUFS`, zero black/frozen frames) + extract a 6-frame contact strip (`fps=6/DURATION,scale=360:-1,tile=6x1`) and VISUALLY INSPECT every frame for hands, gravity, reflections, contact shadows, and rigid product shape.
2. **Pass 2 — Identity, Staging & Grade Continuity:** Verify face/species/outfit/accessories, light direction, screen axis, and color grade hold seamlessly from frame 1 to final frame.
3. **Pass 3 — Audio, Lip-Sync & Safe Zones:** Verify active-speaker-only mouth motion, native pronunciation, zero cut clicks, zero clipping (`max_volume < -1.0 dB`), and platform UI safe zones clear of text/faces.

### 4-Critic Parallel Review (For Ads, SaaS Launches & Hero Short Films)
Before final sign-off, check the output through 4 strict critic lenses:
1. **Design Critic:** Visual hierarchy, lighting contrast, grain/depth, zero generic "AI plastic" look.
2. **Readability / Hook Critic:** Does Frame 1–3s arrest attention immediately? Is any text crisp and legible at phone arm's length?
3. **Pacing / Murch Critic:** Does every shot earn its seconds? Is there a breathing pause before the climax/payoff?
4. **Brand / Fidelity Critic:** Zero invented claims, zero warped product geometry, zero unauthorized logos, exact prompt intent delivered.

---

## 5. Auto-Enhancer Reference: Normal User Prompt → Director-Grade Prompt

Whenever a user gives a casual everyday prompt, **NEVER pass it raw** to a video tool. Transform it silently using this exact pattern:

### Example 1 — Casual User Input:
> *"Make a cool video of a black sports car stopping in rain at night and a guy getting out"*

### Auto-Enhanced Output (Seedance 2.5 `1080p`, `9:16`, `10s`):
- **IP Sanitized:** `"Porsche"` → `"low-slung jet-black rear-engine German sports coupe, round LED headlamps, frameless doors, crimson brake calipers"`
- **Dramaturgy + 3 Details:** Cold rain-slicked street pressure + wool coat lapel micro-adjust + exhaust burble/door thud audio anchor
- **Optics + Float:** `ARRI Alexa Mini LF + 35mm anamorphic f/2.0, Kodak Vision3 500T, handheld with extremely subtle breath-like camera float`
- **Imperfection Anchors:** Rain-beaded hood, steam rising from hot brakes, damp dark hair strands, scuffed leather Chelsea boot heel
- **Micro-Timed Beats (`0.00–10.00s`):** Headlights cut wet asphalt → heavy frameless door swings open → boot steps into shallow puddle with ripple → man rises adjusting dark wool collar, glances briefly past lens → ends naturally mid-stride (no freeze-frame!)
- **Copyright-Safe Audio:** Rain hiss, warm flat-six idle rumble, crisp heavy door thud, wet shoe splash — **`No background music, no musical score, no singing, no subtitles.`**

### Example 2 — Casual User Input:
> *"Ek cute 3D dragon video banao"*

### Auto-Enhanced Output (Seedance 2.5 `1080p`, `9:16`, `12s`):
- Routes to `references/cartoon-3d-anime-vfx.md` + `references/models-compilers.md`
- **No Trademarked Words (`Pixar`/`Disney` omitted)** → `"Ultra-detailed theatrical 3D CGI animated short, virtual 85mm macro prime f/1.8, soft physical subsurface scattering (SSS), fine ambient occlusion"`
- **Dual-Contrast Lighting:** Warm `3200K` practical brass banker's lamp 45° left + cool steel-blue twilight rainy window rim right + volumetric golden dust motes
- **Imperfection Anchors:** Crooked miniature brass aviator goggles, soot smudge on left claw, wood shavings on scratched oak bench
- **Clear 4-Beat Micro-Story (`0–12s`):** Inspects jammed brass pocket watch → concentrates & exhales pinpoint blue-gold flame jet → gears click alive & dragon beams with fluttering glowing wings → rests chin happily beside ticking watch as a tiny smoke curl rises from its nostril
- **Copyright-Safe Foley Only** → passes 12/12 Audit & Pass³ Visual QC on Shot 1!
