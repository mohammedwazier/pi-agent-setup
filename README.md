# Pi Agent Setup

> Satu folder buat setup pi agent dari fresh machine sampai jadi kaya sekarang.

## 📁 Struktur Folder

```
pi-agent-setup/
├── README.md              ← ini
├── bootstrap.sh           ← auto-setup script (9 langkah)
├── settings.json          ← pi agent config (provider, model, packages, dll)
├── models.json            ← custom local model provider (Qwen via llama.cpp)
├── skills/                ← 20+ custom skills (from agent-pi)
│   ├── bun-over-npm/
│   ├── agent-browser/
│   ├── qa-automation/
│   ├── autoresearch/
│   ├── expo-*/            ← Expo dev skills (7 skills)
│   └── ...
├── agents/                ← 20+ agent configs (builder, reviewer, tester, dll)
│   ├── builder.md
│   ├── reviewer.md
│   ├── copilot-agent.md
│   ├── agent-chain.yaml
│   └── ...
├── themes/                ← 11 terminal themes (catppuccin, dracula, nord, dll)
│   ├── catppuccin-mocha.json
│   ├── dracula.json
│   └── ...
└── extensions/
    └── omni/
        ├── index.ts       ← OMNI semantic output distillation extension
        └── package.json
```

## ⚡ Yang Diinstall

| Package | Fungsi |
|---------|--------|
| **pi-rtk** | CLI proxy buat hemat token output (git, cargo, ls, dll) |
| **pi-subagents** | Delegasi task ke sub-agent (chain, parallel, dll) |
| **pi-web-access** | Web search, fetch content, research tools |
| **pi-hermes-memory** | Memory/persistent context |
| **pi-autoresearch** | Auto research capability |
| **context-mode** | Context management |

### Custom Skills (20+)

| Skill | Fungsi |
|-------|--------|
| **bun-over-npm** | Auto-ganti semua `npm` command ke `bun` |
| **agent-browser** | Browsing & web testing capability |
| **agent-memory** | Persistent memory management |
| **autoresearch** | Autonomous experiment loops |
| **qa-automation** | Automated QA/testing workflows |
| **just-bash** | Shell/bash execution patterns |
| **nano-banana** | Lightweight Banana SDK integration |
| **slack-web** | Slack webhook & messaging |
| **expo-*** (7) | Expo deployment, dev client, UI, CICD, etc. |

### Agent Configs (20+)

| Agent | Fungsi |
|-------|--------|
| **builder** | Code generation & building |
| **reviewer** | Code review & feedback |
| **tester** | Test generation & validation |
| **documenter** | Documentation generation |
| **planner** | Task planning & decomposition |
| **copilot-agent** | General coding assistant |
| **herald** | Announcements & notifications |
| **knight** | Security guard & defense |
| **paladin** | Validation & enforcement |
| **ranger** | Exploration & reconnaissance |
| **warden** | Monitoring & oversight |
| **scout** | Discovery & search |
| **red-team** | Security testing (adversarial) |
| **agent-chain.yaml** / **pipeline-team.yaml** | Multi-agent chains & pipelines |

### Themes (11)

| Theme |
|-------|
| catppuccin-mocha, cyberpunk, dracula, everforest, gruvbox, midnight-ocean, nord, ocean-breeze, rose-pine, synthwave, tokyo-night |

### Custom Extensions

| Extension | Fungsi |
|-----------|--------|
| **omni** | OMNI semantic output distillation (filter tool output biar lebih ringkas) |

### Settings Key

| Setting | Value |
|---------|-------|
| `defaultProvider` | `deepseek` |
| `defaultModel` | `deepseek-v4-flash` |
| `defaultThinkingLevel` | `high` |
| `npmCommand` | `["bun"]` |

### Custom Provider (Local Model)

| Provider | Model | Endpoint |
|----------|-------|----------|
| `local-llama` | `Qwen2.5-Coder-14B` | `http://100.64.0.5:8001/v1` |

Llama.cpp server via OpenAI-compatible API. No API key needed. 32K context window. Cost: $0 (local).

---

## 🚀 Step-by-Step Integrasi (Fresh Machine)

### Prerequisites

- **Linux / macOS / WSL**
- **Internet connection**
- **Git** (buat clone repo ini)
- **sudo access** (optional, cuma kalo perlu install system packages)

### Step 1: Install Bun

Bun dipake sebagai package manager buat install pi dan semua packages.

```bash
curl -fsSL https://bun.sh/install | bash
```

Tutup dan buka terminal lagi (atau `source ~/.bashrc`).

Verifikasi:
```bash
bun --version   # harusnya >= 1.3.x
```

### Step 2: Clone Setup Repo

```bash
git clone <url-repo-ini> pi-agent-setup
cd pi-agent-setup
```

### Step 3: Jalanin Bootstrap

```bash
chmod +x bootstrap.sh
./bootstrap.sh
```

Script ini bakal:
1. ✅ Cek bun & git udah terinstall
2. ✅ Install pi agent secara global (`bun install -g @earendil-works/pi-coding-agent`)
3. ✅ Copy `settings.json` & `models.json` ke `~/.pi/agent/`
4. ✅ Copy 20+ custom skills ke `~/.pi/agent/skills/`
5. ✅ Copy custom extensions ke `~/.pi/agent/extensions/`
6. ✅ Copy 11 themes ke `~/.pi/themes/`
7. ✅ Copy 20+ agent configs ke `~/.pi/agent/agents/`
8. ✅ Install semua pi packages (rtk, subagents, web-access, dll)
9. ✅ Verify installation

### Step 4: Setup API Key

```bash
pi provider set deepseek <api-key>
```

Atau edit manual:
```bash
nano ~/.pi/agent/auth.json
```

Format auth.json:
```json
{
  "deepseek": {
    "type": "api_key",
    "key": "sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  }
}
```

### Step 5: Verifikasi

```bash
pi list           # cek semua packages terinstall
pi --version      # harus 0.75.5
```

### Step 6: Pilih Model

Di dalem pi, ketik `/model` buat ganti model.

| Provider | Model | Cocok buat |
|----------|-------|------------|
| `deepseek` | `deepseek-v4-flash` | Default — cepet, online |
| `local-llama` | `Qwen2.5-Coder-14B` | Coding lokal, gratis, offline |

### Step 7: Mulai Pake

```bash
pi
```

---

## 🔧 Manual Setup (Without Bootstrap)

Kalo mau setup step-by-step manual:

```bash
# 1. Install bun
curl -fsSL https://bun.sh/install | bash

# 2. Install pi global
bun install -g @earendil-works/pi-coding-agent

# 3. Setup config dir
mkdir -p ~/.pi/agent/skills ~/.pi/agent/extensions

# 4. Copy config
cp settings.json ~/.pi/agent/settings.json
cp models.json ~/.pi/agent/models.json          # custom local model provider
cp -r skills/* ~/.pi/agent/skills/
cp -r extensions/* ~/.pi/agent/extensions/
cp themes/*.json ~/.pi/themes/                  # 11 themes
cp agents/*.md agents/*.yaml agents/*.json ~/.pi/agent/agents/  # 20+ agent configs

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

# 6. Setup API key
pi provider set deepseek <your-key>
```

---

## 🔄 Update Pi

```bash
pi update              # update pi + packages
pi update --self       # update pi aja
pi update --self --force  # force reinstall
```

---

## 📝 Catatan

- **Auth file** (`auth.json`) **tidak** termasuk di folder ini — isi API key sendiri
- **Sessions** (`~/.pi/agent/sessions/`) juga gak diinclude
- **pi-rtk** diambil dari git, sisanya dari npm
- Settings pake **deepseek** sebagai default provider — ganti kalo mau pake provider lain
