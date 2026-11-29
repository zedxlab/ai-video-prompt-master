# Video Editing, Post-Production, Color Science & Motion Craft

Synthesized from `Rajbharti06/Ultimate-Video-Editing-Skills`, `Donieaf1/ffmpeg-skill`, `haidrrrry/claude-remotion-skill`, `affaan-m/ECC`, `browser-use/video-use`, and Seedance/LTX V2V workflows.

---

## 1. The 6-Layer AI Video Editing Stack

Assign each layer one strict job — never force one tool to do everything:
```text
1. Raw Capture / AI Clips   → Seedance 2.5, Veo 3.1, Sora 2, LTX-2.5, Screen Capture
2. Structure & EDL Planning → Transcripts, beat map, cut timestamps, silence/scene detection
3. Deterministic Cutting    → FFmpeg (lossless trim, audio-edge fades, loudnorm, color grade, concat)
4. Programmable Motion/UI   → Remotion (React/TS) or HyperFrames (HTML/GSAP) for kinetic type, captions, mockups
5. Audio & Sound Design     → Broadcast loudness (-16 LUFS), sidechain music ducking, foley layering
6. Visual QA Loop           → Probe streams → Extract key frames → Inspect visually → Fix → Re-render
```

### The Three Sacred Editing Laws
1. **Story is king.** Every cut must advance story, emotion, or rhythm — otherwise kill it.
2. **Audio leads, visuals follow.** Make cut decisions on speech boundaries, music downbeats, and silence gaps; bring incoming audio **2–4 frames early** (J-cut).
3. **Never ship blind.** Always probe streams (`ffprobe`) and visually inspect rendered frames (start, mid, transitions, end, captions) before delivering.

### Pro Pacing Heuristics
- **The 6-Second Rule:** In short-form/social video, something must shift at least every 6 seconds (cut, angle, zoom, visual beat, or audio change).
- **The Breath Principle:** Alternate tension and release — follow rapid `<2s` cuts with a `3–6s` hold so the edit breathes.
- **90% Hard Cuts Rule:** Hard cuts are the meal; fancy wipes/glitches/zooms are seasoning.
- **Mandatory Cut-Boundary Audio Fade:** Always apply `30–60ms` micro-fades (`afade`) at every clip edge to eliminate digital clicks/pops.

---

## 2. Cut Types & Transition Matrix

| Cut / Transition | Timing | Best Use Case |
|---|---|---|
| **Hard Cut** | `0ms` | Default (90% of edits); cut mid-action or on natural breath pause |
| **J-Cut** | Audio leads `0.3–1.5s` | Smoothly pulls viewer into next scene before the visual arrives |
| **L-Cut** | Audio trails `0.3–1.5s` | Lets dialogue carry naturally over reaction shot or B-roll |
| **Match Cut** | `0ms` | Connects two scenes via identical shape, motion direction, or color |
| **Smash Cut** | `0ms` | Comedy or shock contrast (loud chaos → dead quiet) |
| **Invisible Cut** | `150–300ms` | Hidden inside whip pan, foreground pass-by, or lens occlusion |
| **Axial Cut** | `0ms` | Same camera axis, tighter focal length (punch-in emphasis) |
| **Cross Dissolve** | `300–800ms` | Time passage, memory, soft emotional bridge |
| **Dip to Black** | `400–1200ms` | Act break / chapter boundary |
| **Whip Pan / Zoom** | `150–350ms` | High-energy Reels/TikTok/travel montage |

---

## 3. Battle-Tested FFmpeg Post-Production Recipes

### A. Probe, Scene Detection & Auto-Cut
```bash
# 1. Detect scene cuts (threshold 0.3 = moderate)
ffmpeg -i input.mp4 -vf "select='gt(scene,0.3)',showinfo" -vsync vfr -f null - 2>&1 | grep showinfo

# 2. Detect dead-air silence (>1.5s below -30dB)
ffmpeg -i input.mp4 -af "silencedetect=noise=-30dB:d=1.5" -f null - 2>&1 | grep silence

# 3. Lossless timestamp trim
ffmpeg -ss 00:00:12.50 -to 00:00:24.00 -i raw.mp4 -c copy segment.mp4

# 4. Seamless multi-clip normalize + micro audio fades + browser-safe H.264 8-bit (+faststart)
ffmpeg -y -i raw_hevc.mp4 \
  -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,format=yuv420p" \
  -af "aresample=44100,dynaudnorm=f=150:g=15:p=0.92,afade=t=in:st=0:d=0.05,afade=t=out:st=14.90:d=0.10" \
  -r 24 -c:v libx264 -profile:v high -level 4.2 -preset medium -crf 21 \
  -c:a aac -b:a 160k -ar 44100 -ac 2 -movflags +faststart clean_seg.mp4

# 5. Concat normalized clips losslessly
ffmpeg -y -f concat -safe 0 -i concat_list.txt -c copy -movflags +faststart master.mp4
```

### B. 10 Cinema Color-Grading Recipes (Pure FFmpeg)
```bash
# Warm Hollywood Blockbuster
-vf "eq=brightness=0.03:contrast=1.1:saturation=1.15,colorbalance=rs=0.05:gs=0.02:bs=-0.03,curves=m='0/0.04 0.5/0.5 1/0.96'"

# Cool Moody Thriller / Noir
-vf "eq=contrast=1.2:saturation=0.85,colorbalance=rs=-0.05:gs=0.0:bs=0.08,curves=m='0/0.05 0.5/0.45 1/0.95'"

# Vintage 35mm Film (lifted blacks, rolled highlights)
-vf "curves=m='0/0.06 0.25/0.22 0.5/0.5 0.75/0.78 1/0.94':r='0/0.08 1/0.95':b='0/0.04 1/0.92',eq=saturation=0.85"

# Teal & Orange Action Split
-vf "colorbalance=rs=0.1:gs=-0.05:bs=-0.1:rh=0.05:gh=-0.03:bh=-0.08,eq=contrast=1.15:saturation=1.2"

# Golden Hour Warmth
-vf "colorbalance=rs=0.12:gs=0.06:bs=-0.08,eq=brightness=0.04:saturation=1.2,curves=m='0/0.02 1/0.98'"

# Bleach Bypass (gritty high-contrast desaturated)
-vf "eq=contrast=1.4:saturation=0.5:brightness=-0.05,curves=m='0/0 0.25/0.15 0.75/0.85 1/1'"

# Pastel Warm (Wes Anderson)
-vf "eq=saturation=1.3:brightness=0.05,colorbalance=rs=0.08:gs=0.04:bs=-0.02,curves=m='0/0.08 0.5/0.52 1/0.95'"

# Day-for-Night
-vf "eq=brightness=-0.15:contrast=1.2:saturation=0.6,colorbalance=rs=-0.1:gs=-0.05:bs=0.15"

# High-Contrast B&W Cinema
-vf "hue=s=0,eq=contrast=1.3:brightness=0.02,curves=m='0/0.03 0.3/0.25 0.7/0.75 1/0.97'"

# Fashion Cross-Process
-vf "curves=r='0/0.1 0.5/0.6 1/0.9':g='0/0 0.5/0.45 1/1':b='0/0.15 0.5/0.5 1/0.85'"
```

### C. Broadcast Audio Mixing, Ducking & Reframing
- **Audio Hierarchy:** Dialogue `-16 LUFS` (`-12` to `-6 dBFS` peak) > SFX (`-12` to `-15 dBFS`) > Music under dialogue (`-18` to `-24 dBFS`, ducked `6–12 dB`) > Ambience (`-24` to `-30 dBFS`).
```bash
# Broadcast loudness + denoise
ffmpeg -i in.mp4 -af "afftdn=nf=-25,loudnorm=I=-16:TP=-1.5:LRA=11" -c:v copy out.mp4

# Auto-duck music underneath dialogue
ffmpeg -i voice.wav -i music.wav -filter_complex \
  "[1]sidechaincompress=threshold=0.02:ratio=8:attack=200:release=1000[duck];[0][duck]amix=inputs=2" mix.wav

# Social reframing (16:9 → 9:16 Reels/Shorts)
ffmpeg -i wide.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920,format=yuv420p" vertical.mp4

# Smooth optical-flow slow-motion (0.5x at 60fps)
ffmpeg -i in.mp4 -filter:v "setpts=2.0*PTS,minterpolate='mi_mode=mci:mc_mode=aobmc:vsbmc=1:fps=60'" -an slowmo.mp4

# Burn subtitles LAST in filter chain (classic white + 2px black outline)
ffmpeg -i in.mp4 -vf "subtitles=subs.srt:force_style='FontName=Arial,FontSize=24,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,Outline=2,Bold=1,Alignment=2,MarginV=30'" out.mp4
```

---

## 4. Motion Design & Programmatic Editing (Remotion / HyperFrames)

When generating motion graphics, captions, title cards, or overlays in **Remotion** or **HyperFrames**, enforce **Disney's 12 Principles adapted for screen**:
- **3 Motion Layers:** Primary (hero action) + Secondary (subtle reaction/shadow `50–100ms` behind) + Ambient (slow background gradient/grain/float). Flat video = missing layers.
- **Never Linear Easing for Spatial Moves:** Entrances = **ease-out** (`cubic-bezier(0, 0, 0, 1)` or `expo.out`), Exits = **ease-in** (`cubic-bezier(0.3, 0, 1, 1)`), Playful pop = `back.out` (`10–20%` overshoot), Luxury/Premium = `cubic-bezier(0.4, 0, 0.2, 1)` (`0%` overshoot, `350–600ms`).
- **Spring Physics Lookup:** Rigid/Snappy (`stiffness: 400+, damping: 25–30`) · Standard UI (`250–350, 18–24`) · Playful (`150–250, 10–15`).
- **1/3 Choreography Rules:** Max 1/3 of screen elements moving simultaneously; total group stagger budget `<500ms` (`30–80ms` per item); **transform & opacity ONLY** (never animate `width`/`height`/`top`/`left`).

---

## 5. AI-Native Video-to-Video Editing Prompts (Seedance 2.5 / Veo 3.1 / LTX Retake)

When editing existing footage *inside* an AI video model instead of FFmpeg:
- **Subject / Outfit Swap (Seedance 2.5 `edit`):** `"Take Video 1. Replace ONLY the protagonist's beige jacket with the matte-black leather biker jacket from Image 1. Keep exact face, body pose, camera path, timing, lighting direction, contact shadows, and background 100% unchanged."`
- **Weather / Time-of-Day Restyle:** `"Keep Video 1's exact camera movement, subject blocking, and choreography. Transform midday overcast light into twilight blue hour with wet rain-slicked asphalt and warm 3200K sodium streetlamp reflections."`
- **Plot Twist / Expression Edit:** `"Keep Video 1's exact composition and lighting through 0–3s; at 3s shift the subject's expression from calm smile to startled stillness as a sudden gust of wind sweeps loose papers across the desk."`
- **Time-Slice Fix (LTX-2.5 `RetakePipeline`):** Regenerate ONLY the glitched `2–4s` interval while locking the frames before and after!

---

## 6. Remotion 10 Non-Negotiable Motion Rules (`claude-remotion-skill`)

Whenever building programmatic edits, intros, reels, captions, or B-roll composites in **Remotion**, enforce ALL 10 rules (violating even 2 produces the "generic AI template" look):
1. **ZERO linear interpolation:** Every `interpolate()` uses an easing curve (`Easing.out(Easing.exp)`); every entrance prefers `spring()`; ALWAYS set `extrapolateLeft: "clamp", extrapolateRight: "clamp"`.
2. **Multi-Property Entrances:** Animate **2–3 properties together** (`opacity + translateY + scale`). A lone opacity fade is banned.
3. **Stagger Everything:** Lists, words, cards, rays use **3–6 frame offsets** — nothing enters simultaneously.
4. **Faster Exits Than Entrances:** Exits exist intentionally (~10 frames out vs ~20 frames in).
5. **5-Layer Scene Stack (Bottom → Top):** Drifting gradient mesh background → media assets → graphics/typography → unified color grade → subtle film grain + vignette. Never a flat solid background.
6. **Ken Burns + `<OffthreadVideo>`:** Every still image gets gentle Ken Burns (`scale 1.0 → 1.08 + subtle pan`). Always use `<OffthreadVideo>`, never `<Video>`.
7. **Idle Elements Breathe:** Anything static >2s gets subtle `Math.sin` micro-motion.
8. **FPS-Derived Timing:** Derive every frame count from `useVideoConfig()` (`fps`), zero hardcoded magic numbers.
9. **Single `src/theme.ts`:** Centralize all brand hex codes, easings, springs, and typography tokens in one theme file.
10. **Mandatory Visual QA Loop:** Render → extract frames with FFmpeg → VISUALLY INSPECT every scene → fix → re-render.

---

## 7. Viral Short-Form Auto-Clipping & Music Video Beat-Grid Sync

### A. Long-Form → Viral Shorts Pipeline (`video-editing-skills` + `viral-clip-editor-skill`)
Pipeline: **`Source → Transcript (faster-whisper word timestamps) → Analyze Hooks → Per-Clip Smart Crop → Word-Safe Cut → Audio Polish → Burn Captions LAST → Render QC`**
- **Transcript-First Always:** Pick clip cuts from word-level JSON transcripts, NEVER by guessing visually; **never cut inside a spoken word**; keep `100–250ms` speech padding ("margin") when trimming dead silence.
- **Crop Per Clip, Not Per Video:** Speakers and screen demos shift position between segments — calculate `9:16` crop box independently per clip.
- **Click-Free Cuts & Two-Pass Loudnorm:** Apply `30–60ms` edge audio fades on every cut, measure & verify `-16 LUFS` / `-1.5 dBTP` true peak, and detect black/frozen frames automatically (`blackdetect` / `freezedetect`).
- **42-Tool Local FFmpeg Toolkit Patterns (`ffmpeg-skill`):** Use deterministic local FFmpeg ops for `vidstabdetect/vidstabtransform` (2-pass stabilization), `broll` overlay windows (preserving A-roll audio), `speedramp` segment factors, `delogo` redaction, `boomerang`/crossfade seamless loops, `HDR10/HLG → SDR BT.709` tone-mapping, and `showwaves` audiograms.

### B. Music Video Beat-Grid Sync (`claude-music-video` · `scenario-seedance-music-video`)
- **Detect BPM & Bar Grid First:** Cut shots strictly on whole bars or backbeats (never mid-measure unless intentional shock).
- **Mute / Duck Shot Foley Under Master Track:** Generate silent or natural-ambience AI clips (`No background music`), duck production SFX `-14 to -20 dB` beneath the mastered song track, and sync lyric reveals word-for-word to Whisper/forced-alignment timestamps.
