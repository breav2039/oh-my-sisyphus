# oh-my-sisyphus

Sisyphus multi-agent orchestration for Claude Code.

Port of [oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)'s core orchestration patterns — the agent behavior system, delegation model, and specialist agents — adapted for Claude Code.

> **中文说明见下方** [中文](#中文说明)

## What's Included

### Agents (6)

| Agent | Model | Role |
|-------|-------|------|
| **Sisyphus** | Opus | Main orchestrator — plans, delegates, verifies, ships |
| **Oracle** | Opus | Read-only strategic consultant — architecture, debugging |
| **Explore** | Haiku | Fast codebase search (contextual grep) |
| **Librarian** | Haiku | External docs & reference search |
| **Metis** | Opus | Pre-planning requirements analyst |
| **Momus** | Opus | Plan reviewer & ruthless critic |

### Skills (3)

| Skill | Description |
|-------|-------------|
| `/commit` | Smart git commit — analyzes changes, generates meaningful commit messages |
| `/review-work` | Post-implementation quality review — code quality, security, tests, build |
| `/git-master` | Advanced git operations — rebase, squash, blame, bisect, cherry-pick |

## Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI installed and working
- Run `claude --version` to verify

## Installation

```bash
# 1. Clone the repo
git clone https://github.com/breav2039/oh-my-sisyphus.git ~/oh-my-sisyphus

# 2. Run the installer
cd ~/oh-my-sisyphus
./install.sh
```

The installer copies agents and skills into `~/.claude/` (Claude Code's global config directory):

```
~/.claude/
├── agents/          ← Agent definitions (.md)
│   ├── sisyphus.md
│   ├── oracle.md
│   ├── explore.md
│   ├── librarian.md
│   ├── metis.md
│   └── momus.md
└── skills/          ← Skill definitions
    ├── commit/SKILL.md
    ├── review-work/SKILL.md
    └── git-master/SKILL.md
```

### Optional: Add shell alias

```bash
./install.sh --alias
```

This adds `si` as a shortcut for `claude --agent sisyphus` to your `.zshrc` / `.bashrc`.

### Uninstall

```bash
./install.sh --uninstall
```

Removes all installed agents, skills, and shell aliases.

## Usage

### Launch Sisyphus Agent

Start a Claude Code session with Sisyphus as the main orchestrator:

```bash
claude --agent sisyphus

# Or if you installed the alias:
si
```

Sisyphus will automatically delegate to specialist agents as needed:

- **Oracle** — consulted for architecture decisions and tricky debugging
- **Explore** / **Librarian** — run in background for codebase and external reference search
- **Metis** — analyzes requirements before planning complex tasks
- **Momus** — reviews plans before implementation begins

### Use Skills (in any Claude Code session)

Skills work in any Claude Code session, with or without the Sisyphus agent:

```bash
/commit                # Analyze changes and create a smart commit
/review-work           # Run post-implementation quality checks
/git-master rebase     # Advanced git operations with safety checks
```

## How It Works

```
You ──→ Sisyphus (Orchestrator)
             │
             ├──→ Metis      (Requirements analysis)
             ├──→ Momus      (Plan review)
             ├──→ Explore    (Codebase search)     ← runs in background
             ├──→ Librarian  (External docs search) ← runs in background
             └──→ Oracle     (Architecture consult) ← used sparingly
```

1. **Intent Gate** — Sisyphus classifies your request (question, bug, feature, refactor...)
2. **Explore** — Delegates search to Explore/Librarian agents in parallel
3. **Plan** — For complex tasks, consults Metis for requirements, then Momus reviews the plan
4. **Implement** — Writes code, runs tests, tracks progress
5. **Verify** — Runs diagnostics, ensures nothing is broken
6. **Ship** — Commits only when explicitly asked

## Language Support

All agents and skills auto-detect the user's language and respond accordingly. Default is **Simplified Chinese (简体中文)**. Code, file paths, and commit messages remain in English.

## Project Structure

```
oh-my-sisyphus/
├── agents/
│   ├── sisyphus.md      # Main orchestrator (Opus)
│   ├── oracle.md        # Strategic consultant (Opus)
│   ├── explore.md       # Codebase search (Haiku)
│   ├── librarian.md     # External docs search (Haiku)
│   ├── metis.md         # Requirements analyst (Opus)
│   └── momus.md         # Plan reviewer (Opus)
├── skills/
│   ├── commit/          # /commit skill
│   ├── review-work/     # /review-work skill
│   └── git-master/      # /git-master skill
├── install.sh           # Installer / uninstaller
└── README.md
```

## Credits

Inspired by [oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent) by YeonGyu Kim.

---

## 中文说明

### 这是什么？

oh-my-sisyphus 是一个 Claude Code 多智能体编排插件。安装后，你将拥有一个由 6 个专业 Agent 和 3 个 Skill 组成的编程助手团队。

### 前置要求

- 已安装 [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI
- 终端运行 `claude --version` 确认可用

### 安装

```bash
# 1. 克隆仓库
git clone https://github.com/breav2039/oh-my-sisyphus.git ~/oh-my-sisyphus

# 2. 运行安装脚本
cd ~/oh-my-sisyphus
./install.sh
```

#### 可选：添加快捷命令

```bash
./install.sh --alias
```

之后可以直接输入 `si` 来启动 Sisyphus（等同于 `claude --agent sisyphus`）。

#### 卸载

```bash
./install.sh --uninstall
```

### 使用方法

#### 启动主 Agent

```bash
claude --agent sisyphus
# 或
si
```

Sisyphus 会自动调度其他 Agent：

| Agent | 职责 |
|-------|------|
| **Sisyphus** | 主编排器 — 规划、分发、验证、交付 |
| **Oracle** | 只读顾问 — 架构决策、疑难调试 |
| **Explore** | 代码搜索 — 快速 grep，后台运行 |
| **Librarian** | 外部文档搜索 — 官方文档、OSS 示例 |
| **Metis** | 需求分析 — 实现前的需求梳理 |
| **Momus** | 方案评审 — 实现前的方案审查 |

#### 使用 Skill（任意 Claude Code 会话中可用）

```bash
/commit              # 智能提交 — 分析变更，生成有意义的提交信息
/review-work         # 实现后审查 — 代码质量、安全、测试、构建
/git-master rebase   # 高级 Git 操作 — rebase、squash、blame 等
```

### 语言支持

所有 Agent 和 Skill 会自动检测用户语言并以相同语言回复，默认为**简体中文**。代码、文件路径和 commit message 保持英文。
