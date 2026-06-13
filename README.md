# Agent Memory

> 跨项目、跨 Agent 的团队记忆系统 — Claude Code 插件。
>
> 给团队的项目装一份**可提交到 Git、所有 agent 都读得到、自动检查漂移**的上下文。新人和 AI 不再重复踩坑。

## v2 的设计取舍

| 决定 | 原因 |
|---|---|
| **删除通用 rules**（code-style / git / testing 等） | ESLint / Prettier / commitlint / CI 已经强制，agent context 里再写一份是重复且会冲突 |
| **`project.md` → `current-state.md` + `decisions/`** | 技术栈/命令让 agent 自己读 `package.json`；只存"代码里读不出来的 why" |
| **新增 `MEMORY.md` 索引** | Agent 启动只读索引，按需展开。`v1` 全量加载约 1800 行，`v2` 通常 < 100 行 |
| **唯一入口 AGENTS.md** | `.cursorrules` / `GEMINI.md` / `CLAUDE.md` 都是 3 行指针 |
| **删除 grep hooks，新增可选语义 hook** | v1 hooks 写空 stub 没价值；v2 用 `claude -p` 做语义提炼，opt-in |
| **删除 `agent-memory-sync` skill** | 模板表面收敛后不再需要 |

## 目录

仓库根 = marketplace；插件本体在 `plugins/agent-memory/`（Claude Code plugin 系统要求插件必须是 marketplace 的子目录）。

```
agent-memory-repo/                         ← marketplace 根
├── README.md                              ← 本文件
├── .claude-plugin/
│   └── marketplace.json                   ← marketplace 元信息（指向 plugins/agent-memory）
└── plugins/
    └── agent-memory/                      ← 插件本体
        ├── .claude-plugin/plugin.json     ← 插件元信息
        ├── create-agent-memory.sh         ← 一键脚手架（不走插件机制也能用）
        ├── skills/
        │   ├── agent-memory-init/         ← 初始化（自动从 package.json 推导）
        │   └── agent-memory-audit/        ← 健康检查（含漂移检测）
        ├── hooks/                         ← 可选语义 Stop hook
        │   ├── README.md
        │   └── extract-learnings.sh
        └── templates/                     ← 复制到用户项目的模板（不作为插件自身上下文）
            ├── AGENTS.md                  ← 项目根模板（复制到用户项目根）
            ├── CLAUDE.md / .cursorrules / GEMINI.md  ← 3 行指针模板
            └── agent-memory/              ← 模板目录（复制到用户项目的 agent-memory/）
                ├── README.md
                ├── MEMORY.md              ← 索引
                ├── conventions.md
                ├── current-state.md
                ├── decisions/README.md
                └── local/developer.local.md
```

## 安装

本仓库同时是一个 **Claude Code marketplace**（单插件）+ 该插件本身。

### 方式 1：从 GitHub 安装（推荐，团队成员一行搞定）

```bash
/plugin marketplace add https://github.com/michael-renxiaobo/agent-memory
/plugin install agent-memory@agent-memory
```

### 方式 2：本地路径（开发模式，改一行立即生效）

```bash
/plugin marketplace add /path/to/this/cloned/repo
/plugin install agent-memory@agent-memory
```

### 方式 3：纯 CLI 不走 plugin 系统

`plugins/agent-memory/create-agent-memory.sh` 不依赖插件机制，可以独立运行：

```bash
cd /your/project
bash /path/to/agent-memory/plugins/agent-memory/create-agent-memory.sh
```

### 升级

```bash
/plugin marketplace update agent-memory
/plugin install agent-memory@agent-memory   # 重新装到最新
```

## 在项目中使用

```bash
# 1. 初始化（在你的项目根运行）
/agent-memory-init
# 或：bash /path/to/agent-memory/plugins/agent-memory/create-agent-memory.sh

# 2. 填 AGENTS.md / agent-memory/conventions.md / agent-memory/current-state.md
#    init skill 已经从 package.json 帮你预填了大部分，看 <!-- FILL --> 标记补剩下的

# 3. 提交到 Git，团队共享
git add AGENTS.md CLAUDE.md .cursorrules GEMINI.md agent-memory/
git commit -m "chore: add agent memory"

# 4. 周期性体检
/agent-memory-audit
```

## 优先级

```
agent-memory/conventions.md   ← 团队规范
agent-memory/decisions/        ← why
agent-memory/current-state.md  ← 当前状态
agent-memory/local/            ← 个人经验（不进 Git）
当前会话                       ← 临时上下文
```

## 多 Agent 兼容

| Agent | 入口 |
|---|---|
| Claude Code | `CLAUDE.md` → 指向 `AGENTS.md` |
| Cursor | `.cursorrules` → 指向 `AGENTS.md` |
| Gemini CLI | `GEMINI.md` → 指向 `AGENTS.md` |
| Copilot / Codex / 其他 | 直接读 `AGENTS.md`（已成行业共识） |

## 与 Anthropic auto-memory 的关系

Anthropic 的 auto-memory（`~/.claude/projects/<proj>/memory/`）是**个人记忆**，不进 Git。
本插件是**团队记忆**，进 Git。两者互补：

| 你的偏好 / 你踩的坑 | → auto-memory |
| 团队规范 / 项目决策 / 当前状态 | → agent-memory（本插件） |

## License

MIT
