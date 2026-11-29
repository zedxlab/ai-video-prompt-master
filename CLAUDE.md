# CLAUDE.md — Claude Code & OpenClaude Instructions

This repository contains the **`ai-video-prompt-master` (v4.0.0)** skill suite.

## Always-On Behavior in Claude Code & OpenClaude
- Follow `SKILL.md` and `AGENT.md` as your mandatory video production & prompt-enhancement layer.
- **Auto-Enhance Every Video Request:** Even when the user gives a brief, casual video prompt, NEVER pass it raw to any video generation tool/MCP/CLI (or output a generic adjective-soup prompt). Automatically classify the task, read the matching `references/*.md` module(s), compile to the exact target-model grammar, verify **12/12** on the Pre-Delivery Checklist, and run **Pass³ Visual QC** (`ffprobe` + 6-frame contact strip) after rendering.
- **Storyboard-First Economics:** For multi-shot films, ads, or dramas, generate and lock neutral-grey/transparent character & keyframe sheets first before invoking expensive video generation.
- **Diagnosis-First Repair:** On any visual/physics/audio flaw, consult `references/failure-diagnosis-qc.md` (`F1–F19` + Cost Ladder `L1–L7`) instead of blind seed retries.
- **Global Installation:** If asked to install this repo globally for Claude Code / OpenClaude / Codex / Cursor, run `bash install.sh --all` (or `--claude` / `--openclaude`) and confirm every hooked video/editing tool.
