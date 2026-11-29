# AI Video Prompt Master (v3.0) — Complete Multi-Model Video Studio Skill

A unified, modular **Agent Skill Repository** combining **25+ top open-source GitHub repositories** into one battle-tested video production brain for **Claude Code, Cursor, Codex, Cline, Hermes Agent, and Arena**.

Covers the entire modern AI video stack: **Prompt Compilation** (`Seedance 2.5`, `Veo 3.1/Flow`, `Sora 2/Pro`, `LTX-2.5`, `Kling 3.0`, `Wan 2.7`, `MiniMax H3`, `Runway Gen-4.5`), **Video Editing & Post-Production** (`FFmpeg`, `Remotion`, `HyperFrames`, V2V editing), **Ads & Viral UGC**, **SaaS/Product Mockups**, **Cartoon / 3D / Pixar / Zack-D / Anime / Claymation**, and **Multilingual Voice Consistency & Lip-Sync**.

---

## Repository Structure

```text
ai-video-prompt-master/
├── SKILL.md                                 # Master router, model matrix, 8 Hard Laws & 12-Point Audit
├── README.md                                # Repo documentation, install guide & full source credits
└── references/
    ├── models-compilers.md                  # Native compilers for Seedance 2.5, Veo 3.1, Sora 2, LTX-2.5, Kling, Wan, H3, Runway
    ├── video-editing-postprod.md            # FFmpeg recipes, 10 movie color grades, -16 LUFS audio/ducking, cuts, Remotion/Disney 12 principles, AI V2V edits
    ├── ads-commercials-ugc.md               # 10 D2C ad formats, TikTok Shop hooks, Product Fidelity Guards, luxury/macro/car/UGC blueprints
    ├── mockups-product-motion.md            # 5-beat SaaS demo spine, HyperFrames/Remotion motion equations, 3D packaging/device/exploded mockups, poster-to-video
    ├── cartoon-3d-anime-vfx.md              # Pixar/Disney 3D (10 lighting recipes), Zack D. Films 3D cutaways, Anime, Claymation, Talking-Animal 3D dramas
    └── voice-lipsync-continuity.md          # Multi-shot continuity planner, Master Voice Lock, native-script Hindi/multilingual lip-sync, Zero-TTS @Audio chaining
```

---

## Quick Install (Any Agent)

```bash
# Claude Code (project or global)
cp -r ai-video-prompt-master ~/.claude/skills/ai-video-prompt-master

# Cursor / Codex / Generic Agent Skills folder
cp -r ai-video-prompt-master .agents/skills/ai-video-prompt-master
```

---

## Synthesized Open-Source Repositories (25+ Curated Sources)

### Seedance 2.5 / 2.0
- [`dexhunter/seedance2-skill`](https://github.com/dexhunter/seedance2-skill) — Official `@reference` syntax, camera dictionary, video edit & extend patterns
- [`ZeroLu/awesome-seedance-2.5`](https://github.com/ZeroLu/awesome-seedance-2.5) — Hyper-realistic UGC handheld selfie/vlog & micro-expression benchmarks
- [`BeatAPI/awesome-seedance-2-5-prompts`](https://github.com/BeatAPI/awesome-seedance-2-5-prompts) — Curated Seedance 2.5 gallery across trailers, travel vlogs, anime & UGC
- [`ToseaAI/awesome-seedance-2.5-prompts`](https://github.com/ToseaAI/awesome-seedance-2.5-prompts) — 50-reference character/brand kits, 30s oners & region editing
- [`apimodels/awesome-seedance2.5-prompts`](https://github.com/apimodels/awesome-seedance2.5-prompts) — 30-second `[STAGE 1–3 / KEEP CONSISTENT]` long-clip architecture
- [`imagineVid/Awesome-seedance-2-5-prompts-and-skills`](https://github.com/imagineVid/Awesome-seedance-2-5-prompts-and-skills) — Continuous long-take blocking & ASMR foley timing
- [`YouMind-OpenLab/awesome-seedance-2-prompts`](https://github.com/YouMind-OpenLab/awesome-seedance-2-prompts) & [`issastash/AI_Complete_Prompting_Guides`](https://github.com/issastash/AI_Complete_Prompting_Guides) — 2,000+ community patterns & 6-step prompt formula

### Google Veo 3 / 3.1, OpenAI Sora 2 & Lightricks LTX-2.5
- [`agbelemi/google-flow-scripting-skill`](https://github.com/agbelemi/google-flow-scripting-skill) — `@PascalCase` continuity handles, storyboard-first QA, Flow production profiles
- [`mxcapellani/veo3-cinematic-prompt-skill`](https://github.com/mxcapellani/veo3-cinematic-prompt-skill) — Verbatim non-English dialogue & Veo 3 audiovisual hierarchy
- [`Creatify-AI/ai-ad-prompt-guide`](https://github.com/Creatify-AI/ai-ad-prompt-guide) — Dedicated `veo-3.md` & `sora-2.md` guides, SLCT framework & Pass³ QC
- [`ai-boost/awesome-prompts`](https://github.com/ai-boost/awesome-prompts) & [`saren-ai/claude-skills`](https://github.com/saren-ai/claude-skills) — Official Sora 2 5-block template & multi-model production templates
- [`Lightricks/LTX-2`](https://github.com/Lightricks/LTX-2) & [`Lightricks/LTX-Video`](https://github.com/Lightricks/LTX-Video) — Official Lightricks chronological prose rules, DFR/Distilled/Retake/DubIt pipelines
- [`benjiyaya/LTX-2.5-Agent-Prompt-Skill`](https://github.com/benjiyaya/LTX-2.5-Agent-Prompt-Skill) — LTX-2.5 6-part prose flow, native multishot transitions & Gemma 4 12B constraints

### Video Editing, Post-Production & Motion Craft
- [`Rajbharti06/Ultimate-Video-Editing-Skills`](https://github.com/Rajbharti06/Ultimate-Video-Editing-Skills) — 12-part master editor: cuts, transitions, 10 FFmpeg film grades, `-16 LUFS` mixing, Disney's 12 motion principles
- [`Donieaf1/ffmpeg-skill`](https://github.com/Donieaf1/ffmpeg-skill) — Two-tier agent architecture & deterministic `probe → edit → verify` FFmpeg workflow
- [`haidrrrry/claude-remotion-skill`](https://github.com/haidrrrry/claude-remotion-skill) — Remotion motion craft + mandatory frame-inspection verification loop
- [`affaan-m/ECC`](https://github.com/affaan-m/ECC) (`video-editing/SKILL.md`) — 6-layer editing stack, EDL cutting, silence/scene detection & social reframing

### Commercials, Ads & Viral UGC
- [`LichAmnesia/awesome-ad-video-prompts`](https://github.com/LichAmnesia/awesome-ad-video-prompts) — 52 high-craft video ad prompts across 10 D2C formats + fidelity guards
- [`Clipcat-ai/awesome-tiktok-shop-video-prompts`](https://github.com/Clipcat-ai/awesome-tiktok-shop-video-prompts) — Reverse-engineered high-GMV TikTok Shop ad hooks & structures
- [`DSeaStar/awesome-kling`](https://github.com/DSeaStar/awesome-kling) & [`uniqaiapp/awesome-ai-video-prompts`](https://github.com/uniqaiapp/awesome-ai-video-prompts) — Kling 3.0 / multi-model ad & camera movement libraries
- [`holy-templar/AD-RESTYLER`](https://github.com/holy-templar/AD-RESTYLER) & [`cliprise/awesome-ai-video-ads-prompts`](https://github.com/cliprise/awesome-ai-video-ads-prompts) — Ad V2V restyling & UGC ad templates

### Mockups, SaaS Demos & Product Motion
- [`Reqeique/hyperframes-saas-demo`](https://github.com/Reqeique/hyperframes-saas-demo) — 5-beat SaaS story spine, motion equations, per-letter geometry & easing rules
- [`AKCodez/promo-video-skill`](https://github.com/AKCodez/promo-video-skill) — Rage Hook / Demo First narratives, 3D browser mockups & multi-format `16:9 + 9:16`
- [`oil-oil/oil-showcase`](https://github.com/oil-oil/oil-showcase), [`Alexwtlf/agentic-product-demo`](https://github.com/Alexwtlf/agentic-product-demo), [`OutOfAmine/hype-reel`](https://github.com/OutOfAmine/hype-reel), [`LeechQAQ/poster-to-video`](https://github.com/LeechQAQ/poster-to-video) — UI-as-code demos, screenshot mockups & poster-to-video workflows

### Cartoon, 3D Animation, Anime & Explainers
- [`Anil-matcha/zack-d-films-ai-video-generator`](https://github.com/Anil-matcha/zack-d-films-ai-video-generator) & [`zeshanyousaf/zeesh-skills`](https://github.com/zeshanyousaf/zeesh-skills) — Zack D. Films 3D curiosity-loop script, polymer clay SSS shaders & anatomical/mechanical cutaways
- [`artemnovitckii/claude-animation-skills`](https://github.com/artemnovitckii/claude-animation-skills) — 11 stylized animation formats (3D explainer, Kurzgesagt, voxel, low-poly, line-art, exploded views)
- [`adilfuza94-cpu/pixar-cinematic-prompts-skill`](https://github.com/adilfuza94-cpu/pixar-cinematic-prompts-skill) — Pixar/Disney 3D cinema consistency locks & 10-technique lighting reference
- [`jnMetaCode/ai-shortfilm-prompts`](https://github.com/jnMetaCode/ai-shortfilm-prompts) — Mx-Shell 5-stage director system, 7 Hard Rules, 21 genre templates (claymation, anime-to-real, talking-animal vlog, micro-drama)
