#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Pi Agent Bootstrap — dari fresh machine sampai siap pake
# ============================================================
# Cara pake:
#   curl -fsSL https://bun.sh/install | bash   # kalo belom ada bun
#   git clone <repo-url> pi-agent-setup
#   cd pi-agent-setup
#   chmod +x bootstrap.sh && ./bootstrap.sh
# ============================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
echo "🚀 Pi Agent Bootstrap — starting from $SCRIPT_DIR"

# ── 1. Cek prerequisites ──
echo ""
echo "========================================"
echo "[1/7] Checking prerequisites..."
echo "========================================"

# Bun
if ! command -v bun &>/dev/null; then
  echo "  ❌ bun not found. Install it first:"
  echo "     curl -fsSL https://bun.sh/install | bash"
  echo "     Then reopen your terminal and re-run this script."
  exit 1
fi
BUN_VER=$(bun --version)
echo "  ✅ bun v$BUN_VER"

# Git
if ! command -v git &>/dev/null; then
  echo "  ❌ git not found. Install it:"
  echo "     sudo apt install git   # Debian/Ubuntu"
  echo "     sudo pacman -S git     # Arch"
  echo "     brew install git       # macOS"
  exit 1
fi
echo "  ✅ git $(git --version | cut -d' ' -f3)"

# ── 2. Install pi globally via bun ──
echo ""
echo "========================================"
echo "[2/7] Installing Pi Agent..."
echo "========================================"
bun install -g @earendil-works/pi-coding-agent
echo "  ✅ pi $(pi --version 2>&1 || true)"

# ── 3. Copy settings.json & models.json ──
echo ""
echo "========================================"
echo "[3/7] Copying settings & models config..."
echo "========================================"
mkdir -p "$HOME/.pi/agent"
if [ -f "$HOME/.pi/agent/settings.json" ]; then
  echo "  ⚠️  Existing settings.json found — backing up to settings.json.bak"
  cp "$HOME/.pi/agent/settings.json" "$HOME/.pi/agent/settings.json.bak"
fi
cp "$SCRIPT_DIR/settings.json" "$HOME/.pi/agent/settings.json"
echo "  ✅ settings.json copied"

if [ -f "$SCRIPT_DIR/models.json" ]; then
  cp "$SCRIPT_DIR/models.json" "$HOME/.pi/agent/models.json"
  echo "  ✅ models.json copied (custom providers/models)"
fi

# ── 4. Copy custom skills ──
echo ""
echo "========================================"
echo "[4/9] Copying custom skills..."
echo "========================================"
SKILLS_DIR="$HOME/.pi/agent/skills"
mkdir -p "$SKILLS_DIR"

if [ -d "$SCRIPT_DIR/skills" ]; then
  for skill_dir in "$SCRIPT_DIR/skills"/*/; do
    skill_name="$(basename "$skill_dir")"
    if [ -f "$skill_dir/SKILL.md" ]; then
      mkdir -p "$SKILLS_DIR/$skill_name"
      cp "$skill_dir/SKILL.md" "$SKILLS_DIR/$skill_name/"
      echo "  ✅ skill: $skill_name"
    fi
  done
fi

# ── 5. Copy custom extensions ──
echo ""
echo "========================================"
echo "[5/9] Copying custom extensions..."
echo "========================================"
if [ -d "$SCRIPT_DIR/extensions" ]; then
  EXT_DIR="$HOME/.pi/agent/extensions"
  mkdir -p "$EXT_DIR"
  for ext_dir in "$SCRIPT_DIR/extensions"/*/; do
    ext_name="$(basename "$ext_dir")"
    if [ -f "$ext_dir/package.json" ]; then
      mkdir -p "$EXT_DIR/$ext_name"
      cp "$ext_dir"/*.ts "$ext_dir"/*.json "$EXT_DIR/$ext_name/" 2>/dev/null || true
      echo "  ✅ extension: $ext_name"
    fi
  done
fi

# ── 6. Copy themes ──
echo ""
echo "========================================"
echo "[6/9] Copying themes..."
echo "========================================"
if [ -d "$SCRIPT_DIR/themes" ]; then
  THEMES_DIR="$HOME/.pi/themes"
  mkdir -p "$THEMES_DIR"
  cp "$SCRIPT_DIR/themes"/*.json "$THEMES_DIR/" 2>/dev/null || true
  theme_count=$(ls "$THEMES_DIR"/*.json 2>/dev/null | wc -l)
  echo "  ✅ $theme_count themes copied"
fi

# ── 7. Copy agents ──
echo ""
echo "========================================"
echo "[7/9] Copying agent configs..."
echo "========================================"
if [ -d "$SCRIPT_DIR/agents" ]; then
  AGENTS_DIR="$HOME/.pi/agent/agents"
  mkdir -p "$AGENTS_DIR"
  cp "$SCRIPT_DIR/agents"/*.md "$SCRIPT_DIR/agents"/*.yaml "$SCRIPT_DIR/agents"/*.json "$AGENTS_DIR/" 2>/dev/null || true
  agent_count=$(ls "$AGENTS_DIR"/*.md "$AGENTS_DIR"/*.yaml 2>/dev/null | wc -l)
  echo "  ✅ $agent_count agent configs copied"
fi

# ── 8. Install pi packages ──
echo ""
echo "========================================"
echo "[8/9] Installing pi packages (this may take a while)..."
echo "========================================"

cd "$HOME"

packages=(
  "git:github.com/capyup/pi-rtk"
  "npm:pi-subagents"
  "npm:pi-web-access"
  "npm:pi-hermes-memory"
  "npm:pi-autoresearch"
  "npm:context-mode"
  "npm:pi-claude-style-tools"
  "npm:pi-multiagent"
  "npm:pi-rtk-optimizer"
  "npm:pi-json-tools"
  "npm:@juicesharp/rpiv-todo"
)

for pkg in "${packages[@]}"; do
  echo "  Installing $pkg ..."
  pi install "$pkg" 2>&1 | tail -3
  echo ""
done

echo ""
echo "========================================"
echo "[9/9] Verifying installation..."
echo "========================================"
echo ""
echo "✅ Pi Agent setup complete!"
echo ""
echo "Next steps:"
echo "  1. Run 'pi' to start the agent"
echo "  2. Switch model: /model (look for local-llama/Qwen2.5-Coder-14B)"
echo "  3. Configure API keys in ~/.pi/agent/auth.json if needed"
echo "     (use: pi provider set <provider> <key>)"
echo ""
echo "Installed packages:"
pi list 2>&1 | grep -E "^\s+" | head -20
