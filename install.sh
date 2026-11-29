#!/usr/bin/env bash
set -euo pipefail

# Universal Installer for ai-video-prompt-master (v4.0.0)
# Supports: Claude Code, OpenClaude, OpenAI Codex CLI, OpenCode, OpenClaw, Cursor, Windsurf, Cline, Hermes, and generic .agents/

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="ai-video-prompt-master"

usage() {
  cat <<EOF
AI Video Prompt Master v4.0 — Universal Multi-Agent Installer

Usage:
  bash install.sh [OPTIONS]

Options:
  --all           Install for ALL supported agents (Claude Code, OpenClaude, Codex, OpenCode, OpenClaw, Cursor, Hermes, .agents)
  --auto          Auto-detect installed agents on this machine and install for each (default if no flag passed)
  --claude        Install for Claude Code (~/.claude/skills/${SKILL_NAME})
  --openclaude    Install for OpenClaude (~/.openclaude/skills/${SKILL_NAME} + ~/.claude/skills/${SKILL_NAME})
  --codex         Install for OpenAI Codex CLI (~/.codex/skills/${SKILL_NAME})
  --opencode      Install for OpenCode (~/.opencode/skills/${SKILL_NAME} + ~/.config/opencode/skills/${SKILL_NAME})
  --openclaw      Install for OpenClaw (~/.openclaw/skills/${SKILL_NAME})
  --cursor        Install Cursor rule into current project (.cursor/rules/ + .agents/skills/)
  --hermes        Install for Hermes Agent (~/.hermes/skills/creative/${SKILL_NAME})
  --project       Install into current directory (.claude/skills/, .codex/skills/, .agents/skills/, .cursor/rules/)
  -h, --help      Show this help message
EOF
}

copy_skill() {
  local dest="$1"
  mkdir -p "$dest"
  cp -f "$SCRIPT_DIR/SKILL.md" "$dest/SKILL.md"
  cp -f "$SCRIPT_DIR/AGENT.md" "$dest/AGENT.md"
  cp -f "$SCRIPT_DIR/AGENTS.md" "$dest/AGENTS.md"
  cp -f "$SCRIPT_DIR/CLAUDE.md" "$dest/CLAUDE.md"
  cp -f "$SCRIPT_DIR/README.md" "$dest/README.md"
  cp -f "$SCRIPT_DIR/LICENSE" "$dest/LICENSE"
  rm -rf "$dest/references"
  cp -r "$SCRIPT_DIR/references" "$dest/references"
  echo "  ✓ Installed -> $dest"
}

install_claude()     { copy_skill "$HOME/.claude/skills/$SKILL_NAME"; }
install_openclaude() { copy_skill "$HOME/.openclaude/skills/$SKILL_NAME"; copy_skill "$HOME/.claude/skills/$SKILL_NAME"; }
install_codex()      { copy_skill "$HOME/.codex/skills/$SKILL_NAME"; }
install_opencode()   { copy_skill "$HOME/.opencode/skills/$SKILL_NAME"; copy_skill "$HOME/.config/opencode/skills/$SKILL_NAME"; }
install_openclaw()   { copy_skill "$HOME/.openclaw/skills/$SKILL_NAME"; }
install_hermes()     { copy_skill "$HOME/.hermes/skills/creative/$SKILL_NAME"; }
install_agents_std() { copy_skill "$HOME/.agents/skills/$SKILL_NAME"; }

install_cursor() {
  mkdir -p ".cursor/rules"
  cp -f "$SCRIPT_DIR/.cursor/rules/ai-video-prompt-master.mdc" ".cursor/rules/ai-video-prompt-master.mdc"
  copy_skill ".agents/skills/$SKILL_NAME"
  echo "  ✓ Installed Cursor always-on rule -> .cursor/rules/ai-video-prompt-master.mdc"
}

install_project() {
  copy_skill ".claude/skills/$SKILL_NAME"
  copy_skill ".codex/skills/$SKILL_NAME"
  copy_skill ".agents/skills/$SKILL_NAME"
  mkdir -p ".cursor/rules"
  cp -f "$SCRIPT_DIR/.cursor/rules/ai-video-prompt-master.mdc" ".cursor/rules/ai-video-prompt-master.mdc"
  echo "  ✓ Installed project-level multi-agent skill & rules."
}

install_auto() {
  echo "Auto-detecting AI coding agents on this machine..."
  local found=0
  if [ -d "$HOME/.claude" ] || command -v claude >/dev/null 2>&1; then install_claude; found=1; fi
  if [ -d "$HOME/.openclaude" ] || command -v openclaude >/dev/null 2>&1; then install_openclaude; found=1; fi
  if [ -d "$HOME/.codex" ] || command -v codex >/dev/null 2>&1; then install_codex; found=1; fi
  if [ -d "$HOME/.opencode" ] || [ -d "$HOME/.config/opencode" ] || command -v opencode >/dev/null 2>&1; then install_opencode; found=1; fi
  if [ -d "$HOME/.openclaw" ] || command -v openclaw >/dev/null 2>&1; then install_openclaw; found=1; fi
  if [ -d "$HOME/.hermes" ] || command -v hermes >/dev/null 2>&1; then install_hermes; found=1; fi
  install_agents_std
  if [ "$found" -eq 0 ]; then
    echo "No specific harness binary detected — installing into standard ~/.claude, ~/.codex, ~/.openclaude & ~/.agents paths."
    install_claude
    install_openclaude
    install_codex
  fi
}

if [ $# -eq 0 ]; then
  install_auto
  exit 0
fi

for arg in "$@"; do
  case "$arg" in
    --all)
      install_claude
      install_openclaude
      install_codex
      install_opencode
      install_openclaw
      install_hermes
      install_agents_std
      ;;
    --auto)       install_auto ;;
    --claude)     install_claude ;;
    --openclaude) install_openclaude ;;
    --codex)      install_codex ;;
    --opencode)   install_opencode ;;
    --openclaw)   install_openclaw ;;
    --cursor)     install_cursor ;;
    --hermes)     install_hermes ;;
    --project)    install_project ;;
    -h|--help)    usage; exit 0 ;;
    *)            echo "Unknown option: $arg"; usage; exit 1 ;;
  esac
done

echo ""
echo "🎬 AI Video Prompt Master v4.0 installed! Restart or start a new agent session to activate."
