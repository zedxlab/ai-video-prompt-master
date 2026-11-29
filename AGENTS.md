# AGENTS.md — Universal Agent Instructions (Codex · OpenClaude · OpenCode · OpenClaw · Cursor · Cline · Hermes)

This repository provides **`ai-video-prompt-master` v4.0.0** — a modular AI Video Directing, Prompt Auto-Enhancing, Video Editing, Commercial/UGC, SaaS Mockup, 3D/Animation, and Continuity Skill Suite synthesized from 60+ open-source repositories.

## Mandatory Operating Contract for Every AI Agent

1. **Always Read `SKILL.md` First** (and `AGENT.md` if bootstrapping from the GitHub URL for the first time).
2. **Always-On Video Prompt Auto-Enhancer:**
   - Whenever the user asks to create, animate, edit, restyle, lip-sync, or plan ANY AI video — **even with a short casual prompt** — NEVER pass the raw vague prompt directly to any video generation tool, MCP, API, or CLI.
   - Automatically route through `SKILL.md` → load the matching `references/*.md` module(s) → inject Dramaturgy (`Desire + Obstacle + Geometry + Gaze + Rhythm` + 3 Concrete Physical Details), real camera/lens/shader specs, breath-like float, ≥2 imperfection anchors, coherent motivated lighting, copyright-safe sound hierarchy, IP sanitization, and exact target-model syntax → pass the **12-Point Self-Check (12/12)** before invoking the video tool.
   - Apply the same anti-slop discipline when generating storyboard keyframes or character reference sheets for image-to-video / reference-to-video pipelines.
   - Skip enhancement **ONLY** if the user explicitly asks to use their prompt verbatim without editing.
3. **Hook ALL Connected Video Tools:** Automatically apply this skill before calling any available video/avatar/editing tool (`Prodia`, `fal.ai`, `Replicate`, `Runway`, `Kling`, `Veo/Flow`, `Sora`, `Seedance/Dreamina`, `Wan`, `MiniMax`, `LTX-2`, `Vidu`, `Luma`, `HeyGen`, `Duix`, `FFmpeg`, `Remotion`, `HyperFrames`, `Blender`).
4. **Mandatory Post-Render Verification (Pass³ QC + F1–F19 Triage):**
   - After rendering any video, transcode 10-bit HEVC to browser-safe **8-bit H.264 (`yuv420p`, `+faststart`) + AAC 44.1 kHz**, verify stream/audio loudness via `ffprobe`/`ffmpeg`, extract a 6-frame contact strip, and visually inspect it before presenting to the user.
   - On any flaw, diagnose the exact failure code (`F1–F19`) and apply the cheapest repair on **Cost Ladder `L1–L7`** (`references/failure-diagnosis-qc.md`) — never blindly re-roll seeds.

## On-Demand Reference Loading Map
- **Model Compilers (11 engines):** `references/models-compilers.md`
- **10 Genre Playbooks (Cinematic, Anime, Realistic Human, Comedy, Horror, Fantasy/Myth, Action, Wildlife, Ads, Short Films):** `references/genre-playbooks-10.md`
- **Dramaturgy, Director Lenses, Real Footage & FPV:** `references/dramaturgy-directors-fpv.md`
- **Video Editing, FFmpeg, Remotion & Viral Clipping:** `references/video-editing-postprod.md`
- **Commercials, D2C Ads, Fashion & 7 UGC/Avatar Lanes:** `references/ads-commercials-ugc.md`
- **SaaS Demos, UI Motion & Blender 3D Mockups:** `references/mockups-product-motion.md`
- **3D Animation, Zack D., Anime, Claymation & Cartoons:** `references/cartoon-3d-anime-vfx.md`
- **Continuity Geometry, Ref Sheets & Multilingual Lip-Sync:** `references/voice-lipsync-continuity.md`
- **Failure Triage (`F1–F19`), Cost Ladder & Pass³ QC:** `references/failure-diagnosis-qc.md`

## Self-Installation Across Agent Harnesses
Run `bash install.sh --all` (or target one harness: `--claude`, `--openclaude`, `--codex`, `--opencode`, `--openclaw`, `--cursor`, `--hermes`) to install globally so every future session auto-loads this skill.
