# 🎬 AI Video Prompt Master (v5.0) — Universal Multi-Agent Video Studio & 10-Genre Skill

[![Version](https://img.shields.io/badge/version-5.0.0-blue)](https://github.com/zedxlab/ai-video-prompt-master)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Agents](https://img.shields.io/badge/agents-Claude%20Code%20%7C%20OpenClaude%20%7C%20Codex%20%7C%20OpenCode%20%7C%20Cursor%20%7C%20Hermes-purple)](#install-for-any-ai-agent)
[![Repos Synthesized](https://img.shields.io/badge/synthesized-86%2B%20GitHub%20repos-orange)](#synthesized-open-source-repositories-85-curated-sources)
[![Live Video Examples](https://img.shields.io/badge/examples-10%20Live%20Genre%20Videos-red)](examples/README.md)
[![Telegram](https://img.shields.io/badge/Telegram-@zade4everbot-26A5E4?logo=telegram&logoColor=white)](https://t.me/zade4everbot)
[![Instagram](https://img.shields.io/badge/Instagram-@zade.py-E4405F?logo=instagram&logoColor=white)](https://instagram.com/zade.py)

An all-in-one, two-tier **Universal Agent Skill** synthesizing **86+ top open-source GitHub repositories** into a single production brain for **Claude Code, OpenClaude, OpenAI Codex CLI, OpenCode, OpenClaw, Cursor, Windsurf, Cline, and Hermes** — complete with **[10 live QC-verified example videos across every genre (`examples/`)](examples/README.md)** showing plain user prompts vs. skill-enhanced results.

Turns ANY AI agent into an **Always-On Video Director & Prompt Auto-Enhancer**: even when a user types a casual 5-word prompt (*"make a cool 3D dragon video"* or *"ek car rain video banao"*), the agent automatically intercepts it, loads the exact matching reference module, compiles director-grade optics, dramaturgy, physics locks, copyright-safe audio, and native syntax for **11 AI video engines + 4 edit/code engines**, runs the connected video tool, and inspects the rendered video with **Pass³ Visual QC + `F1–F19` failure triage**.

---

## ⚡ Zero-Config Install — Just Give Your AI Agent This URL!

You don't even have to configure anything manually. Just paste this single message into **Claude Code, OpenClaude, Codex, OpenCode, OpenClaw, Cursor, Windsurf, Cline, or Hermes**:

> **Paste to your AI agent:**
> `Read AGENT.md from https://github.com/zedxlab/ai-video-prompt-master, install this skill for your runtime, hook it into all of my connected video generation & editing tools, and use it to auto-enhance every future AI video request.`

Your agent will automatically read [`AGENT.md`](AGENT.md) / [`AGENTS.md`](AGENTS.md) / [`CLAUDE.md`](CLAUDE.md), install the skill in its native directory, bind it as a pre-processor in front of every video tool/MCP/CLI it has, and auto-upgrade every future video prompt!

---

## 🚀 Install for Any AI Agent (CLI & Plugin Commands)

### 1. Universal 1-Command Installer (All Harnesses at Once)
```bash
git clone https://github.com/zedxlab/ai-video-prompt-master.git /tmp/ai-video-prompt-master
bash /tmp/ai-video-prompt-master/install.sh --all
```

### 2. Per-Agent Native Installation

| Agent / Harness | Command |
|---|---|
| **Claude Code (Plugin)** | `claude plugin install zedxlab/ai-video-prompt-master` *(or `bash install.sh --claude`)* |
| **Claude Code (Manual)** | `git clone https://github.com/zedxlab/ai-video-prompt-master.git ~/.claude/skills/ai-video-prompt-master` |
| **OpenClaude** | `bash install.sh --openclaude` *(installs to `~/.openclaude/skills/` + `~/.claude/skills/`)* |
| **OpenAI Codex CLI** | `codex plugin marketplace add zedxlab/ai-video-prompt-master --sparse .claude-plugin` *(or `bash install.sh --codex` → `~/.codex/skills/`)* |
| **OpenCode / OpenClaw / `skills.sh`** | `npx skills add zedxlab/ai-video-prompt-master` *(or `bash install.sh --opencode --openclaw`)* |
| **Cursor** | `bash install.sh --cursor` *(adds `.cursor/rules/ai-video-prompt-master.mdc` always-on rule + `.agents/skills/`)* |
| **Hermes Agent** | `git clone https://github.com/zedxlab/ai-video-prompt-master.git ~/.hermes/skills/creative/ai-video-prompt-master` |
| **Project-Scoped (Team Share)** | `bash install.sh --project` *(populates `.claude/skills/`, `.codex/skills/`, `.agents/skills/`, `.cursor/rules/`)* |

---

## 📁 Repository Architecture

```text
ai-video-prompt-master/
├── AGENT.md                                     # Autonomous AI agent bootstrap, tool hooking & always-on auto-enhancer guide
├── AGENTS.md                                    # Universal OpenAI Codex / OpenCode / OpenClaw agent contract
├── CLAUDE.md                                    # Native Claude Code / OpenClaude instructions
├── SKILL.md                                     # Master v5.0 Router, Auto-Enhancer Protocol, 11-Engine Matrix, 8 Hard Laws & 12-Point Audit
├── install.sh                                   # Universal multi-agent installer (--all, --claude, --openclaude, --codex, --cursor, --hermes)
├── .claude-plugin/
│   ├── plugin.json                              # Native Claude Code & Codex plugin manifest
│   └── marketplace.json                         # Claude Code plugin marketplace metadata
├── .cursor/rules/
│   └── ai-video-prompt-master.mdc               # Native Cursor alwaysApply auto-enhancer rule
├── references/
│   ├── models-compilers.md                      # 11 Engines: Seedance 2.5/2.0, Veo 3.1/Flow, Sora 2/Pro, LTX-2.5, Kling V3/V4, Wan 2.7, MiniMax H3, Runway Gen-4.5/Aleph 2, Vidu, Grok Imagine, Luma Ray + MCSLA + 4-Mode Router
│   ├── genre-playbooks-10.md                    # 10 Master Genre Playbooks: Cinematic Movies, Anime Battles, Realistic Humans, Funny/Comedy/Memes, Horror & Thriller, Fantasy & Mythology, Action & Adventure, Nature & Wildlife, Product Ads, Multi-Scene Short Films
│   ├── dramaturgy-directors-fpv.md              # Scene Formula, 3 Details Law, Murch Rule of 6, 12 Director Lenses, Real-Footage Defect Packs (DV/VHS/Super8/Phone/CCTV), FPV Numbered-Stops & Red-Line Routes, Shot-Memo
│   ├── video-editing-postprod.md                # 6-Layer Stack, 12 Cut Types, 10 FFmpeg Film LUTs, -16 LUFS & Ducking, 5 Subtitles, Remotion 10 Motion Rules, Viral Shorts Transcript-First Clipping, Music Video Beat Sync, AI V2V Editing
│   ├── ads-commercials-ugc.md                   # 10 D2C Video Ad Formats, 7 UGC/Avatar Speaker Lanes, Fashion Lookbooks, Amazon/Shopify PDP Demos, Flash-Sale Batching, Surreal Viral Commercials, Product Fidelity Guard
│   ├── mockups-product-motion.md                # 5-Beat SaaS Story Spine, 125 Launch-Film Corpus, Motion Equations, Screenshot-to-Demo, 3D Packaging/Exploded/Blender Baked-Physics Recipes, Poster-to-Video
│   ├── cartoon-3d-anime-vfx.md                  # Theatrical 3D CGI (10 Lighting Matrix), Zack D. Films 3D Cutaways, Anime/Ghibli/Sakuga, Hand-Painted Watercolour (p5.brush), Stop-Motion Claymation, Talking-Animal 3D + Anti-Chibi Lock, 82 Art Forms
│   ├── voice-lipsync-continuity.md              # 180° Axis / 30° Cut / Eyeline Continuity, Storyboard-First 18× Cost-Cut, Plain-Grey + Size-Ref Sheets, Master Voice Lock, Zero-TTS Native-Script Lip-Sync (Hindi/Devanagari/Multilingual), Avatar Dual Hard Gates
│   └── failure-diagnosis-qc.md                  # 60-Second Triage Tree, Coded Failures F1–F19, Cost Ladder L1–L7, Three-Strike Rule, Pass³ Visual QC, 4-Critic Review, Before/After Auto-Enhancer Guide
└── examples/                                    # 🎬 10 LIVE SHOWCASE VIDEOS (All 10 Genres Generated With This Skill!)
    ├── README.md                                # Visual gallery + Before vs. After Prompt comparisons + 1080p Release links
    ├── index.html                               # Local dark cinema HTML5 video player gallery
    ├── videos/                                  # 10 browser-safe 8-bit H.264 720p MP4s (17.1 MB total)
    ├── thumbnails/                              # 10 hero poster JPG frames
    └── prompts/                                 # 10 Before → After prompt breakdown Markdown cards
```

---

## 🎬 Live Video Showcase — All 10 Genres (`examples/`)

Every category below was generated end-to-end with this skill on **Seedance 2.5** (`10s`, native foley, visually Pass³ QC-verified). Click any poster or link to watch the video or inspect the exact **Before → After** prompt transformation — full [`1080p` masters are attached to Release `v5.0.0`](https://github.com/zedxlab/ai-video-prompt-master/releases/tag/v5.0.0):

| # | Genre Category | Preview | Watch & Compare |
|---:|---|---|---|
| **01** | **Cinematic / Movie Scenes** | [<img src="examples/thumbnails/01-cinematic-movie.jpg" width="220" alt="Cinematic Movie">](examples/videos/01-cinematic-movie.mp4) | [▶ Play `720p`](examples/videos/01-cinematic-movie.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/01-cinematic-movie-1080p.mp4) · [📄 Prompt](examples/prompts/01-cinematic-movie.md) |
| **02** | **Anime Videos** | [<img src="examples/thumbnails/02-anime-battle.jpg" width="220" alt="Anime Battle">](examples/videos/02-anime-battle.mp4) | [▶ Play `720p`](examples/videos/02-anime-battle.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/02-anime-battle-1080p.mp4) · [📄 Prompt](examples/prompts/02-anime-battle.md) |
| **03** | **Realistic Human Videos** | [<img src="examples/thumbnails/03-realistic-human.jpg" width="120" alt="Realistic Human">](examples/videos/03-realistic-human.mp4) | [▶ Play `720p`](examples/videos/03-realistic-human.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/03-realistic-human-1080p.mp4) · [📄 Prompt](examples/prompts/03-realistic-human.md) |
| **04** | **Funny / Comedy Videos** | [<img src="examples/thumbnails/04-funny-comedy.jpg" width="220" alt="Funny Comedy">](examples/videos/04-funny-comedy.mp4) | [▶ Play `720p`](examples/videos/04-funny-comedy.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/04-funny-comedy-1080p.mp4) · [📄 Prompt](examples/prompts/04-funny-comedy.md) |
| **05** | **Horror & Thriller** | [<img src="examples/thumbnails/05-horror-thriller.jpg" width="220" alt="Horror Thriller">](examples/videos/05-horror-thriller.mp4) | [▶ Play `720p`](examples/videos/05-horror-thriller.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/05-horror-thriller-1080p.mp4) · [📄 Prompt](examples/prompts/05-horror-thriller.md) |
| **06** | **Fantasy & Mythology** | [<img src="examples/thumbnails/06-fantasy-mythology.jpg" width="220" alt="Fantasy Mythology">](examples/videos/06-fantasy-mythology.mp4) | [▶ Play `720p`](examples/videos/06-fantasy-mythology.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/06-fantasy-mythology-1080p.mp4) · [📄 Prompt](examples/prompts/06-fantasy-mythology.md) |
| **07** | **Action & Adventure** | [<img src="examples/thumbnails/07-action-adventure.jpg" width="220" alt="Action Adventure">](examples/videos/07-action-adventure.mp4) | [▶ Play `720p`](examples/videos/07-action-adventure.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/07-action-adventure-1080p.mp4) · [📄 Prompt](examples/prompts/07-action-adventure.md) |
| **08** | **Nature & Wildlife** | [<img src="examples/thumbnails/08-nature-wildlife.jpg" width="220" alt="Nature Wildlife">](examples/videos/08-nature-wildlife.mp4) | [▶ Play `720p`](examples/videos/08-nature-wildlife.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/08-nature-wildlife-1080p.mp4) · [📄 Prompt](examples/prompts/08-nature-wildlife.md) |
| **09** | **Product & Advertisement** | [<img src="examples/thumbnails/09-product-ad.jpg" width="120" alt="Product Ad">](examples/videos/09-product-ad.mp4) | [▶ Play `720p`](examples/videos/09-product-ad.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/09-product-ad-1080p.mp4) · [📄 Prompt](examples/prompts/09-product-ad.md) |
| **10** | **Storytelling / Short Films** | [<img src="examples/thumbnails/10-storytelling-short-film.jpg" width="220" alt="Storytelling Short Film">](examples/videos/10-storytelling-short-film.mp4) | [▶ Play `720p`](examples/videos/10-storytelling-short-film.mp4) · [⬇ `1080p`](https://github.com/zedxlab/ai-video-prompt-master/releases/download/v5.0.0/10-storytelling-short-film-1080p.mp4) · [📄 Prompt](examples/prompts/10-storytelling-short-film.md) |

👉 **[Open the full `examples/README.md` showcase gallery →](examples/README.md)**

---

## 📚 Synthesized Open-Source Repositories (85+ Curated Sources)

### 🎭 Dedicated 10-Genre Playbooks (`references/genre-playbooks-10.md`)
| # | Genre Category | Core Craft & Newly Synthesized Repos |
|---|---|---|
| **1** | **Cinematic / Movie Scenes** | `DirectorSKILL` · `CSd0109/dark-cinematic-movie-still-prompts` · `SauronHan/hs-seedance-2-5` · `ZeroLu/awesome-seedance` · `chipfighter/video-prompt-skill` · `geekjourneyx/awesome-ai-video-prompts` · `laofa668/awesome-seedance-prompts` |
| **2** | **Anime Videos & Battles** | `Kingsley-Cyber/Movement_Prose` (`SAKUGA-MLLM` + BLOCK Fight Engine) · `beshuaxian/higgsfield-seedance2-jineng` (`08-anime-action`) · `Aribk7/awesome-seedance` · `thoxakihiko/seedance-prompt-forge` · `uniqaiapp/awesome-ai-video-prompts` |
| **3** | **Realistic Human Videos** | `BeatAPI/awesome-seedance-2-5-prompts` (8-view vlogger sheets) · `kingvid-ai/awesome-kling-4-prompts` · `jinbaozi/awesome-seedance` (`600+ verified cases`) · `MatrixNeoKozak/awesome-seedance` · `ianscrivener/seedance-prompt` |
| **4** | **Funny / Comedy & Memes** | `DirectorSKILL` (Locked Deep-Focus Comedy) · `jinbaozi/awesome-seedance` (`seedance-meme-comedy` / `twist-comedy-skit`) · `opensource-works/awesome-ai-video-effect-prompts` (Horror-to-Wholesome Tonal Whiplash) · `HuyLe82US/awesome-seedance-prompts` · `makesupday/Awesome-Seedance-2.0-Prompt-and-Examples` · `siuserxiaowei/ai-dance-video-prompts` |
| **5** | **Horror & Thriller** | `DirectorSKILL` (Empty-Space Dread & `8:1–16:1` Ratio) · `HuyLe82US/awesome-seedance-prompts` & `szj2ys/awesome-seedance-prompts` (Mirror-Latency Reflection Anomaly) · `jinbaozi/awesome-seedance` (`seedance-horror-suspense`) · `kingvid-ai/awesome-kling-4-prompts` (Bullet-Time Thriller) |
| **6** | **Fantasy & Mythology** | `DirectorSKILL` (Grounded Mythic Weight) · `tong0619453646-dev/awesome-seedance-2.0-prompts` (Dragons & Claymation Odysseus) · `szj2ys/awesome-seedance-prompts` (Fluid vs Plasma Sword & Kraken) · `kingvid-ai/awesome-kling-4-prompts` (28s Dragon Attack) · `jinbaozi/awesome-seedance` (`seedance-epic-fantasy-scifi`) |
| **7** | **Action & Adventure** | `apimodels/kling-4-0-prompts` (`275 Kling 4.0 action/fight prompts`) · `divolleggett/awesome-seedance-2-prompts` (Dojo Combat & Obstacle Chase) · `szj2ys/awesome-seedance-prompts` (Tollywood Ramp-Mo Stunts & Jet Combat) · `jinbaozi/awesome-seedance` (`Sports & Stunts`) · `Kingsley-Cyber/Movement_Prose` |
| **8** | **Nature & Wildlife** | `Goku-OpenLab/seedance-2-prompts-datasets` (`2,110+ prompts` — BBC Otter Doc) · `luhui111/awesome-seedance-2-5-prompts` (Deep-Sea Coral Reef & Safari Cleanup) · `imagineVid/Awesome-seedance-2-5-prompts-and-skills` (4-Season Oner & Mid-Leap Leopard Orbit) · `Serennity007/awesome-video-prompts` |
| **9** | **Product & Advertisement Videos** | `LichAmnesia/awesome-ad-video-prompts` · `cliprise/*` (Ads / Product / Fashion) · `iart-ai/ecommerce-video-skills` · `freeonlinehub/ViralVideoPrompts` · `luhui111/awesome-seedance-2-5-prompts` · `Creatify-AI/ai-ad-prompt-guide` · `scenario-labs/skills` |
| **10** | **Storytelling / Short Films** | `oh-ashen-one/animated-short-storytelling` · `Johncross-Marvin/videoexpress-viral-story-agent` (5–20 min Two-Slot Cast Rotation) · `OSideMedia/higgsfield-ai-prompt-skill` (Top-Down Blocking + 8-Step Pipeline) · `agbelemi/google-flow-scripting-skill` · `zenstory-ai/drama-skills` · `OnlyShot` · `ManjuForge` · `jnMetaCode/ai-shortfilm-prompts` |

---

### 1. Seedance 2.5 / 2.0 & Real-Footage / Shot-Memo Systems (16 Repos)
1. [`dexhunter/seedance2-skill`](https://github.com/dexhunter/seedance2-skill) — Official `@reference` syntax, camera dictionary, video edit & extend patterns
2. [`MichaelCao1/Videoprompt`](https://github.com/MichaelCao1/Videoprompt) — Production-grade Seedance 2.5 Shot-Memo format (`PACING/OPTICS/ACTION TIMING/POSITIVE CONSTRAINTS`)
3. [`ianscrivener/seedance-prompt`](https://github.com/ianscrivener/seedance-prompt) *(adapted from `zhouwei713/seedance-prompt`)* — Real Footage Design, Equipment Defect Packs (`DV/VHS/Super8/Phone/CCTV`) & Atmosphere-to-Phenomenon table
4. [`hanshs474/seedance-prompts-mcp`](https://github.com/hanshs474/seedance-prompts-mcp) — 150 real rendered Seedance 2/2.5 prompts & empirical 7-element audit
5. [`ZeroLu/awesome-seedance-2.5`](https://github.com/ZeroLu/awesome-seedance-2.5) — Hyper-realistic handheld UGC selfie/vlog & micro-expression benchmarks
6. [`ToseaAI/awesome-seedance-2.5-prompts`](https://github.com/ToseaAI/awesome-seedance-2.5-prompts) — 50-reference brand/character kits, 30s oners & region editing
7. [`apimodels/awesome-seedance2.5-prompts`](https://github.com/apimodels/awesome-seedance2.5-prompts) — 30-second `[STAGE 1–3 / KEEP CONSISTENT]` long-take staging
8. [`BeatAPI/awesome-seedance-2-5-prompts`](https://github.com/BeatAPI/awesome-seedance-2-5-prompts) — Multi-genre trailers, travel vlogs, anime & commercial prompts
9. [`imagineVid/Awesome-seedance-2-5-prompts-and-skills`](https://github.com/imagineVid/Awesome-seedance-2-5-prompts-and-skills) — Continuous blocking & tactile ASMR foley timing
10. [`YouMind-OpenLab/awesome-seedance-2-prompts`](https://github.com/YouMind-OpenLab/awesome-seedance-2-prompts) — 2,000+ community Seedance patterns & presets

### 2. Google Veo 3/3.1, OpenAI Sora 2, Lightricks LTX-2.5 & Multi-Model Compilers (12 Repos)
11. [`agbelemi/google-flow-scripting-skill`](https://github.com/agbelemi/google-flow-scripting-skill) — `@PascalCase` continuity handles, storyboard-first QA & Flow profiles
12. [`mxcapellani/veo3-cinematic-prompt-skill`](https://github.com/mxcapellani/veo3-cinematic-prompt-skill) — Verbatim non-English dialogue & Veo 3 audiovisual hierarchy
13. [`Creatify-AI/ai-ad-prompt-guide`](https://github.com/Creatify-AI/ai-ad-prompt-guide) — Dedicated `veo-3.md` & `sora-2.md` blueprints, SLCT & Pass³ QC
14. [`ai-boost/awesome-prompts`](https://github.com/ai-boost/awesome-prompts) — Official Sora 2 5-block cinema structure & multi-model prompts
15. [`Lightricks/LTX-2`](https://github.com/Lightricks/LTX-2) & [`Lightricks/LTX-Video`](https://github.com/Lightricks/LTX-Video) — Official chronological prose rules, DFR/Distilled/Retake/DubIt pipelines
16. [`benjiyaya/LTX-2.5-Agent-Prompt-Skill`](https://github.com/benjiyaya/LTX-2.5-Agent-Prompt-Skill) — LTX-2.5 6-part prose flow, native multishot transitions & Gemma 4 12B rules
17. [`scenario-labs/skills`](https://github.com/scenario-labs/skills) — 70+ production skills spanning Kling V3/V4, Veo, Seedance, Wan, MiniMax H3, Runway Gen-4.5/Aleph 2, Vidu, Grok Imagine, Gemini Omni & Luma Ray
18. [`uniqaiapp/awesome-ai-video-prompts`](https://github.com/uniqaiapp/awesome-ai-video-prompts) — Curated T2V/I2V prompts with model settings & why-it-works notes
19. [`Serennity007/awesome-video-prompts`](https://github.com/Serennity007/awesome-video-prompts) — 200+ Sora, Runway, Pika & Kling prompt collections
20. [`DSeaStar/awesome-kling`](https://github.com/DSeaStar/awesome-kling) — Kling 3.0 camera language & commercial prompts
21. [`Alisa0808/vibe-creating-skill`](https://github.com/Alisa0808/vibe-creating-skill) — Portable bilingual Agent Skill across Claude Code, Codex, OpenClaw & Hermes
22. [`issastash/AI_Complete_Prompting_Guides`](https://github.com/issastash/AI_Complete_Prompting_Guides) — 6-step video prompting framework across 2026 engines

### 3. Cinema Dramaturgy, Directing, FPV Routes & Short-Drama Pipelines (12 Repos)
23. [`smixs/visual-skills`](https://github.com/smixs/visual-skills) — Mandatory Dramaturgy Layer (Scene Formula, Details Law, Walter Murch Rule of Six, Three-Jobs Rule, Fincher/Spielberg/Kurosawa staging)
24. [`wuwangzhang1216/DirectorSKILL`](https://github.com/wuwangzhang1216/DirectorSKILL) — 13-step director pipeline, 20 Director Style Lenses, 180°/30° Continuity Geometry & Coded Failure Manual (`F1–F19` + Cost Ladder `L1–L7`)
25. [`OSideMedia/higgsfield-ai-prompt-skill`](https://github.com/OSideMedia/higgsfield-ai-prompt-skill) — MCSLA, DISCIPLINE 3-3-3 framework, Plain-Grey Ref Sheets, Size-Ref Frames, Soul ID & AI-VFX production law
26. [`zhouwei713/fpv-immersive-video-prompting`](https://github.com/zhouwei713/fpv-immersive-video-prompting) — Route-first FPV prompting (Numbered Stops + Red-Line Path Control + multi-image asset packs)
27. [`jnMetaCode/ai-shortfilm-prompts`](https://github.com/jnMetaCode/ai-shortfilm-prompts) — Mx-Shell 5-stage director system, 7 Hard Rules & 21 genre templates
28. [`A-cat-with-carrots/OnlyShot`](https://github.com/A-cat-with-carrots/OnlyShot) — Phase 1.5 Storyboard-First (18× cheaper), 4-Mode Video Router, Visual Fingerprint Phase Isolation, Anti-Chibi clause & 17 Seedance failure modes
29. [`zenstory-ai/drama-skills`](https://github.com/zenstory-ai/drama-skills) — Novel → script → 3-view character sheets → storyboards → QC for AI short dramas
30. [`Anil-matcha/Open-AI-Micro-Drama-Generator`](https://github.com/Anil-matcha/Open-AI-Micro-Drama-Generator) — Multi-agent micro-drama pipeline (Seedance / Kling / Veo / Sora)
31. [`mengxiujie/ManjuForge`](https://github.com/mengxiujie/ManjuForge) — 7 persistent memory files & 22 cross-file serial continuity checks
32. [`suihe1/short-drama-production`](https://github.com/suihe1/short-drama-production) & [`xixihhhh/ai-short-drama-skill`](https://github.com/xixihhhh/ai-short-drama-skill) — Codex/Claude Code vertical & widescreen short-drama orchestration
33. [`Hao0321/ai-media-generator`](https://github.com/Hao0321/ai-media-generator) & [`sanzxbt/short-drama-ai`](https://github.com/sanzxbt/short-drama-ai) — 7-stage photorealistic live-action actor-locked drama pipeline
34. [`lemomo-ai/lemo-opuscar`](https://github.com/lemomo-ai/lemo-opuscar) — 99 codified film styles & evidence-film direction

### 4. Video Editing, FFmpeg, Remotion, Viral Shorts & Music Videos (10 Repos)
35. [`Rajbharti06/Ultimate-Video-Editing-Skills`](https://github.com/Rajbharti06/Ultimate-Video-Editing-Skills) — Three Laws, 12 cut types, 13 transitions, 10 FFmpeg movie LUTs, `-16 LUFS` mixing/ducking, 5 caption styles & Disney's 12 motion principles
36. [`Donieaf1/ffmpeg-skill`](https://github.com/Donieaf1/ffmpeg-skill) *(upstream `kajisho5/ffmpeg-skill`)* — 42 deterministic FFmpeg tools (`probe → edit → verify`, `vidstab`, `broll`, `speedramp`, `HDR→SDR`, `delogo`)
37. [`zaddy99999/video-editing-skills`](https://github.com/zaddy99999/video-editing-skills) — 8-skill FFmpeg short-form pipeline (`faster-whisper` word-safe cutting, 30ms fades, two-pass loudnorm, render-qc)
38. [`eligapris/viral-clip-editor-skill`](https://github.com/eligapris/viral-clip-editor-skill) — Transcript-first long-form → viral vertical Shorts/Reels/TikToks with per-clip smart crop
39. [`affaan-m/ECC`](https://github.com/affaan-m/ECC) (`video-editing/SKILL.md`) — 6-layer editing stack, silence/scene detection & social reframing
40. [`haidrrrry/claude-remotion-skill`](https://github.com/haidrrrry/claude-remotion-skill) — 10 Non-Negotiable Remotion Motion Rules (zero linear ease, 5-layer stack, Ken Burns, mandatory frame QA)
41. [`zhuyansen/awesome-claude-video-skills`](https://github.com/zhuyansen/awesome-claude-video-skills) — 180-repo security-graded AI video skill index
42. [`TheMarco/claude-music-video`](https://github.com/TheMarco/claude-music-video) — Beat-grid bar-aligned music video assembly
43. [`EGSECDA/vocaloid-style-mv-pipeline`](https://github.com/EGSECDA/vocaloid-style-mv-pipeline) — Hand-drawn lyric music video pipeline (`Canvas2D/WebGL2`)
44. [`autoip/dreamfab`](https://github.com/autoip/dreamfab) & [`jnMetaCode/openshorts`](https://github.com/jnMetaCode/openshorts) — Local-first automated short-video, MV & explainer pipelines

### 5. Ads, Commercials, Fashion, UGC & Talking Avatars (10 Repos)
45. [`LichAmnesia/awesome-ad-video-prompts`](https://github.com/LichAmnesia/awesome-ad-video-prompts) — 52 high-craft D2C ad prompts across 10 formats + product fidelity guards
46. [`Clipcat-ai/awesome-tiktok-shop-video-prompts`](https://github.com/topics/ugc-ads) — Reverse-engineered high-GMV TikTok Shop ad hooks
47. [`cliprise/awesome-ai-video-ads-prompts`](https://github.com/cliprise/awesome-ai-video-ads-prompts), [`awesome-ai-product-video-prompts`](https://github.com/cliprise/awesome-ai-product-video-prompts) & [`awesome-ai-fashion-video-prompts`](https://github.com/cliprise/awesome-ai-fashion-video-prompts) — Direct-response, Amazon/Shopify PDP & Fashion Lookbook lock templates
48. [`iart-ai/ecommerce-video-skills`](https://github.com/iart-ai/ecommerce-video-skills) — Screenshot → animated cursor/zoom demos, `was→now` flash-sale batching & photo slideshows
49. [`freeonlinehub/ViralVideoPrompts`](https://github.com/freeonlinehub/ViralVideoPrompts) — Surreal/Whimsical/Macro/Miniature viral commercial concepts
50. [`holy-templar/AD-RESTYLER`](https://github.com/topics/ad-creative?o=desc&s=stars) — V2V winning-ad motion restyling
51. [`puntorigen/avatar-skills`](https://github.com/puntorigen/avatar-skills) — End-to-end AI avatar invention, camera angles, voice cloning, talking-head reels & Robust Video Matting
52. [`duixcom/duix-skills`](https://github.com/duixcom/duix-skills) — Lip-synced digital-human generation with dual voice/credit hard gates
53. [`coreyhaines31/marketingskills`](https://github.com/coreyhaines31/marketingskills/blob/main/skills/video/SKILL.md) — Programmatic vs AI Gen vs Avatar vs Repurposing router + HeyGen MCP
54. [`Jamailar/adm-awesome-ai-video-generation`](https://github.com/Jamailar/adm-awesome-ai-video-generation) — Complete AI avatar, lip-sync & open-source video tooling directory

### 6. SaaS Mockups, Product Launches, 3D Animation, Cartoons & Explainers (10 Repos)
55. [`Reqeique/hyperframes-saas-demo`](https://github.com/Reqeique/hyperframes-saas-demo) — 5-beat SaaS story spine, `in/hold/out` motion equations, per-letter geometry & easing as emotion
56. [`VoMinhKhoii/motion-graphic-skill`](https://github.com/VoMinhKhoii/motion-graphic-skill) — 125 launch-film corpus (OpenAI/Claude/xAI/Manus), real-UI capture & teaser ladders
57. [`noamdorr/saas-product-demo-video`](https://github.com/noamdorr/saas-product-demo-video) — Remotion vs Single-HTML Claude Motion SaaS launch workflow
58. [`EveryInc/product-launch-video`](https://github.com/EveryInc/product-launch-video) — Launch-video Remotion scaffold + 4-critic parallel review gate
59. [`AKCodez/promo-video-skill`](https://github.com/akcodez/promo-video-skill), [`oil-oil/oil-showcase`](https://github.com/topics/product-demo), [`OutOfAmine/hype-reel`](https://github.com/topics/product-demo) & [`LeechQAQ/poster-to-video`](https://github.com/topics/marketing-video) — Rage Hook / Demo First promos, UI-as-code & poster-to-video workflows
60. [`qualixar/brief2mp4`](https://github.com/qualixar/brief2mp4) — Text-to-MP4 via HTML/GSAP, Three.js & Blender Python + 6 baked physics recipes + 82 art forms
61. [`Metba09/motion-tools-and-skills`](https://github.com/Metba09/motion-tools-and-skills) — 16 motion design skills (`video-shotcraft` 124 cards, `3d-product` Blender Cycles/AgX, `img2threejs`, `anatomy` isometric 3D machines)
62. [`Anil-matcha/zack-d-films-ai-video-generator`](https://github.com/Anil-matcha/zack-d-films-ai-video-generator) & [`zeshanyousaf/zeesh-skills`](https://github.com/zeshanyousaf/zeesh-skills) — Zack D. Films 3D curiosity-loop cutaways & polymer clay SSS shaders
63. [`adilfuza94-cpu/pixar-cinematic-prompts-skill`](https://github.com/adilfuza94-cpu/pixar-cinematic-prompts-skill) & [`artemnovitckii/claude-animation-skills`](https://github.com/artemnovitckii/claude-animation-skills) — Theatrical 3D 10-lighting matrix + 11 stylized explainer formats
64. [`JohnHeibel/ClaudeAnimationBase`](https://github.com/JohnHeibel/ClaudeAnimationBase) & [`JohnHeibel/PDoomVideo`](https://github.com/JohnHeibel/PDoomVideo) — Hand-painted watercolour cartoons (`p5.js` + `p5.brush`, 31 acted emotions)

### 7. Dedicated 10-Genre Vaults: Anime Battles, Horror, Comedy, Fantasy/Myth, Action, Wildlife & Storytelling (22 Repos)
65. [`Kingsley-Cyber/Movement_Prose`](https://github.com/Kingsley-Cyber/Movement_Prose) — `SAKUGA-MLLM-3.1-CAUSAL` + BLOCK Fight Engine martial-arts & anime battle prompt compiler
66. [`beshuaxian/higgsfield-seedance2-jineng`](https://github.com/beshuaxian/higgsfield-seedance2-jineng) (`08-anime-action`) — Anime battle & mecha cockpit dual-light action skill
67. [`Aribk7/awesome-seedance`](https://github.com/Aribk7/awesome-seedance) — High-fidelity anime crossover dialogue, 10 animation styles & short-drama vault
68. [`thoxakihiko/seedance-prompt-forge`](https://github.com/thoxakihiko/seedance-prompt-forge) — Structured Seedance 2.5 / dark-anime / cyberpunk CLI compiler & validator
69. [`jinbaozi/awesome-seedance`](https://github.com/jinbaozi/awesome-seedance) & [`MatrixNeoKozak/awesome-seedance`](https://github.com/MatrixNeoKozak/awesome-seedance) — 600+ verified cases, 260+ cross-model retests & 30+ genre skills (comedy, horror, fantasy, stunts, pets)
70. [`HuyLe82US/awesome-seedance-prompts`](https://github.com/HuyLe82US/awesome-seedance-prompts) & [`szj2ys/awesome-seedance-prompts`](https://github.com/szj2ys/awesome-seedance-prompts) — Mirror-Latency Horror, Fluid/Plasma Fantasy Sword, Tollywood Action Stunts, Comedy & Memes
71. [`opensource-works/awesome-ai-video-effect-prompts`](https://github.com/opensource-works/awesome-ai-video-effect-prompts) — Viral found-footage paranormal & tonal-whiplash comedy effects
72. [`makesupday/Awesome-Seedance-2.0-Prompt-and-Examples`](https://github.com/makesupday/Awesome-Seedance-2.0-Prompt-and-Examples) — Meme comedy, high-society viral short drama & multi-shot storytelling arcs
73. [`siuserxiaowei/ai-dance-video-prompts`](https://github.com/siuserxiaowei/ai-dance-video-prompts) — Photo-to-dance viral meme moves & natural pet-anatomy dance locks
74. [`tong0619453646-dev/awesome-seedance-2.0-prompts`](https://github.com/tong0619453646-dev/awesome-seedance-2.0-prompts) — 175 verified clips across Dragons/Fantasy, Claymation Mythology (Odysseus), Anime & Lifestyle
75. [`kingvid-ai/awesome-kling-4-prompts`](https://github.com/kingvid-ai/awesome-kling-4-prompts) — Kling 4.0 Dragon Attack, Bullet-Time Rural Thriller Explosion, Natural Vloggers & Film-Set Ensemble
76. [`apimodels/kling-4-0-prompts`](https://github.com/apimodels/kling-4-0-prompts) — 275 real Kling 4.0 prompts covering Martial Arts Brawls, Superpowers, Parkour & Car Chases
77. [`divolleggett/awesome-seedance-2-prompts`](https://github.com/divolleggett/awesome-seedance-2-prompts) — Dojo Martial Arts speed-ramping, Marketplace Obstacle Chase & Hitchcock Elevator Vertigo
78. [`Goku-OpenLab/seedance-2-prompts-datasets`](https://github.com/Goku-OpenLab/seedance-2-prompts-datasets) — 2,110+ open-source prompt dataset (BBC wildlife documentary telephoto blueprints)
79. [`luhui111/awesome-seedance-2-5-prompts`](https://github.com/luhui111/awesome-seedance-2-5-prompts) — Deep-sea coral reef / jellyfish, multi-keyframe concept films & safari drone-removal inpainting
80. [`ZeroLu/awesome-seedance`](https://github.com/ZeroLu/awesome-seedance) — Hollywood Le Mans racing, Kurosawa samurai dolly-zoom & aerial fantasy glider
81. [`SauronHan/hs-seedance-2-5`](https://github.com/SauronHan/hs-seedance-2-5) — Native Doubao Seedance 2.5 4-stage compiler, dual-color trajectory & 3D animatic driving
82. [`CSd0109/dark-cinematic-movie-still-prompts`](https://github.com/CSd0109/dark-cinematic-movie-still-prompts) — Nolan, Villeneuve & Fincher 2.39:1 dark anamorphic movie still prompts
83. [`chipfighter/video-prompt-skill`](https://github.com/chipfighter/video-prompt-skill) — Physical-fact camera staging, restrained acting & 3-view character ref orchestration
84. [`geekjourneyx/awesome-ai-video-prompts`](https://github.com/geekjourneyx/awesome-ai-video-prompts) & [`laofa668/awesome-seedance-prompts`](https://github.com/laofa668/awesome-seedance-prompts) — Cross-model audio-visual sync & multi-genre prompt vaults
85. [`oh-ashen-one/animated-short-storytelling`](https://github.com/oh-ashen-one/animated-short-storytelling) — Living `SKILL.md` + `LEARNINGS.md` scored production log for animated short films
86. [`Johncross-Marvin/videoexpress-viral-story-agent`](https://github.com/Johncross-Marvin/videoexpress-viral-story-agent) — 5–20 minute multi-character long-form storytelling, Script Retention QA Gate & Two-Slot Cast Rotation

---

## 📬 Contact

Have questions, custom AI video requests, or collaborations? Reach out directly:

<p>
  <a href="https://t.me/zade4everbot">
    <img src="assets/icons/telegram.svg" width="28" height="28" alt="Telegram" align="absmiddle" />
  </a>
  &nbsp;
  <strong>Telegram:</strong> <a href="https://t.me/zade4everbot">@zade4everbot</a>
  &nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://instagram.com/zade.py">
    <img src="assets/icons/instagram.svg" width="28" height="28" alt="Instagram" align="absmiddle" />
  </a>
  &nbsp;
  <strong>Instagram:</strong> <a href="https://instagram.com/zade.py">@zade.py</a>
</p>

<p>
  <a href="https://t.me/zade4everbot"><img src="https://img.shields.io/badge/Telegram-@zade4everbot-26A5E4?style=for-the-badge&logo=telegram&logoColor=white" alt="Telegram @zade4everbot" /></a>
  &nbsp;
  <a href="https://instagram.com/zade.py"><img src="https://img.shields.io/badge/Instagram-@zade.py-E4405F?style=for-the-badge&logo=instagram&logoColor=white" alt="Instagram @zade.py" /></a>
</p>

---

## License
MIT — free to fork, install, adapt, and hook into any AI agent or studio pipeline.
