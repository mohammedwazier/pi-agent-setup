# Pi Agent Setup

> Everything you need to set up [Pi Coding Agent](https://github.com/earendil-works/pi-coding-agent) on a fresh machine — configs, skills, agents, themes, and a one-command bootstrap script.

## 📁 What's Inside

```
pi-agent-setup/
├── README.md              ← this file
├── bootstrap.sh           ← one-command setup (9 steps)
├── settings.json          ← pi agent config (provider, model, packages, etc.)
├── models.json            ← custom local model provider (Qwen via llama.cpp)
├── skills/                ← 20+ custom skills
│   ├── bun-over-npm/
│   ├── agent-browser/
│   ├── qa-automation/
│   ├── autoresearch/
│   ├── expo-*/            ← Expo dev skills (7)
│   └── ...
├── agents/                ← 20+ agent configs (builder, reviewer, tester, etc.)
│   ├── builder.md
│   ├── reviewer.md
│   ├── copilot-agent.md
│   ├── agent-chain.yaml
│   └── ...
├── themes/                ← 11 terminal themes
│   ├── catppuccin-mocha.json
│   ├── dracula.json
│   └── ...
└── extensions/
    └── omni/              ← OMNI semantic output distillation
        ├── index.ts
        └── package.json
```

---

## ⚡ Installed Packages

| Package | Purpose |
|---------|---------|
| **pi-rtk** | CLI proxy that reduces token usage (git, cargo, ls, etc.) |
| **pi-subagents** | Task delegation to sub-agents (chain, parallel, etc.) |
| **pi-web-access** | Web search, content fetching, research tools |
| **pi-hermes-memory** | Persistent memory / context |
| **pi-autoresearch** | Autonomous research loops |
| **context-mode** | Context management & indexing |
| **pi-claude-style-tools** | Claude-style tool integrations |
| **pi-multiagent** | Multi-agent orchestration |
| **pi-rtk-optimizer** | RTK output optimization |
| **pi-json-tools** | JSON utilities |
| **rpiv-todo** | Task/todo management |

### Custom Skills (20+)

| Skill | Purpose |
|-------|---------|
| **bun-over-npm** | Auto-replace `npm` commands with `bun` |
| **agent-browser** | Browser-based testing & automation |
| **autoresearch** | Autonomous experiment loops |
| **qa-automation** | Automated QA & testing workflows |
| **just-bash** | Shell/bash execution patterns |
| **nano-banana** | Image generation via Banana SDK |
| **slack-web** | Slack webhook & messaging |
| **building-native-ui** | Native UI component patterns |
| **expo-*** (7) | Expo deployment, dev client, UI, CICD, etc. |

### Agent Configs (20+)

| Agent | Role |
|-------|------|
| **builder** | Code generation |
| **reviewer** | Code review & feedback |
| **tester** | Test generation & validation |
| **documenter** | Documentation |
| **planner** | Task planning & decomposition |
| **copilot-agent** | General coding assistant |
| **herald** | Announcements & notifications |
| **knight** | Security scanning |
| **paladin** | Security remediation |
| **ranger** | Code exploration |
| **warden** | Monitoring & oversight |
| **scout** | Discovery & search |
| **red-team** | Adversarial security testing |
| **network-scout** | Network reconnaissance |
| **security-news-analyst** | Security advisory analysis |
| **port-scan-analyst** | Port scan analysis |

### Themes (11)

catppuccin-mocha · cyberpunk · dracula · everforest · gruvbox · midnight-ocean · nord · ocean-breeze · rose-pine · synthwave · tokyo-night

---

## 🚀 Quick Start

### Prerequisites

- **Linux / macOS / WSL**
- **Internet connection**
- **Git**

### 1. Install Bun

Follow the official instructions at **[bun.sh](https://bun.sh)** to install Bun, then verify:

```bash
bun --version   # should be >= 1.3.x
```

### 2. Clone & Bootstrap

```bash
git clone https://github.com/mohammedwazier/pi-agent-setup.git
cd pi-agent-setup
chmod +x bootstrap.sh && ./bootstrap.sh
```

The bootstrap script will:
1. ✅ Verify bun & git are installed
2. ✅ Install Pi Agent globally
3. ✅ Copy `settings.json` & `models.json` to `~/.pi/agent/`
4. ✅ Copy 20+ custom skills to `~/.pi/agent/skills/`
5. ✅ Copy custom extensions to `~/.pi/agent/extensions/`
6. ✅ Copy 11 themes to `~/.pi/themes/`
7. ✅ Copy 20+ agent configs to `~/.pi/agent/agents/`
8. ✅ Install all Pi packages
9. ✅ Verify installation

### 3. Configure API Key

```bash
pi provider set deepseek <your-api-key>
```

Or edit `~/.pi/agent/auth.json` manually:

```json
{
  "deepseek": {
    "type": "api_key",
    "key": "sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  }
}
```

### 4. Choose a Model

Inside Pi, type `/model` to switch models.

| Provider | Model | Best For |
|----------|-------|----------|
| `deepseek` | `deepseek-v4-flash` | Default — fast, online |
| `local-llama` | `Qwen2.5-Coder-14B` | Local coding, free, offline |

### 5. Start

```bash
pi
```

---

## 🔧 Manual Setup (Without Bootstrap)

```bash
# 1. Install Bun — see https://bun.sh

# 2. Install Pi globally
bun install -g @earendil-works/pi-coding-agent

# 3. Set up config directories
mkdir -p ~/.pi/agent/skills ~/.pi/agent/extensions ~/.pi/themes ~/.pi/agent/agents

# 4. Copy configs
cp settings.json ~/.pi/agent/settings.json
cp models.json ~/.pi/agent/models.json
cp -r skills/* ~/.pi/agent/skills/
cp -r extensions/* ~/.pi/agent/extensions/
cp themes/*.json ~/.pi/themes/
cp agents/*.md agents/*.yaml agents/*.json ~/.pi/agent/agents/

# 5. Install packages
pi install git:github.com/capyup/pi-rtk
pi install npm:pi-subagents
pi install npm:pi-web-access
pi install npm:pi-hermes-memory
pi install npm:pi-autoresearch
pi install npm:context-mode
pi install npm:pi-claude-style-tools
pi install npm:pi-multiagent
pi install npm:pi-rtk-optimizer
pi install npm:pi-json-tools
pi install npm:@juicesharp/rpiv-todo

# 6. Set API key
pi provider set deepseek <your-api-key>
```

---

## 🔄 Updating

```bash
pi update                 # update pi + packages
pi update --self          # update pi only
pi update --self --force  # force reinstall
```

---

## 📝 Notes

- **API keys** are NOT included in this repo — configure your own via `pi provider set`
- **Session data** (`~/.pi/agent/sessions/`) is not included
- **pi-rtk** is installed from Git; everything else from npm
- Default provider is **DeepSeek** — change via `/model` or edit `settings.json`
- The **local-llama** provider points to a local llama.cpp server at `http://100.64.0.5:8001/v1` — adjust the endpoint in `models.json` if yours differs
