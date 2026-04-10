# Agent Memory

> 跨项目的 Agent 记忆系统。每个新项目复制此目录，按需填写。

## 快速开始（新项目）

**方式一：用 skill 自动初始化**（推荐）

在 Claude Code 中调用 `/agent-memory-init` skill，自动完成目录创建和填写引导。

**方式二：手动**

```bash
cp -r agent-memory/ /path/to/new-project/agent-memory/
cp agent-memory/AGENTS.md /path/to/new-project/
cp agent-memory/.cursorrules /path/to/new-project/
cp agent-memory/GEMINI.md /path/to/new-project/
rm -rf /path/to/new-project/agent-memory/local/*
```

然后填写：
1. `project.md` — 项目身份、技术栈、架构、命令
2. `rules/conventions.md` — 项目级约定
3. `rules/deploy.md` — 构建和发布流程
4. 根级 `AGENTS.md` / `.cursorrules` / `GEMINI.md` — 填入项目名和关键规则
5. 不适用的 rules 文件删除（如非前端项目删 `frontend/`，无后端删 `backend/`）

## Skills

| Skill | 命令 | 用途 |
|-------|------|------|
| agent-memory-init | `/agent-memory-init` | 初始化 agent-memory 目录并引导填写 |
| agent-memory-audit | `/agent-memory-audit` | 审查 memory 完整性、一致性、时效性 |
| agent-memory-sync | `/agent-memory-sync` | 同步最新模板到已有项目（不覆盖已填内容） |

Skills 在 `skills/` 目录，配置到 Claude Code 后可直接用斜杠命令调用。

## Agent 阅读顺序

| 顺序 | 文件 | 作用 |
|------|------|------|
| 1 | 根级 `AGENTS.md` / `CLAUDE.md` | 入口，指向 agent-memory |
| 2 | [project.md](project.md) | 项目身份、技术栈、当前状态 |
| 3 | [rules/conventions.md](rules/conventions.md) | 项目级约定（**必读**） |
| 4 | [rules/](rules/) 其他文件 | 通用规范约束 |
| 5 | [local/developer.local.md](local/developer.local.md) | 历史踩坑、经验教训 |

## 优先级

```
rules/ > project.md > local/ > 当前会话
```

## 目录

```
agent-memory/
├── README.md                  # 本文件
├── project.md                 # 项目身份（每个项目填写）
├── AGENTS.md                  # 根级入口（复制到项目根）
├── .cursorrules               # Cursor 入口（复制到项目根）
├── GEMINI.md                  # Gemini 入口（复制到项目根）
├── rules/                     # 程序记忆（跨项目复用）
│   ├── conventions.md         # 项目级约定（每个项目填写）
│   ├── code-style.md          # 代码风格
│   ├── git.md                 # Git 工作流
│   ├── testing.md             # 测试要求
│   ├── api-design.md          # API 设计
│   ├── deploy.md              # 部署流程
│   ├── security.md            # 安全要求
│   ├── frontend/react.md      # React 约定
│   └── backend/
│       ├── python.md          # Python 约定
│       └── node.md            # Node.js 约定
├── hooks/                     # 自动捕获 hooks
│   ├── capture-decision.sh    # 捕获用户纠正
│   └── capture-bugfix.sh      # 捕获 bug 修复
└── local/                     # 情景记忆（不上传 Git，不迁移）
    └── developer.local.md     # 踩坑 + 决策 + 教训
```

## 维护原则

1. 规则必须**可执行** — "代码要优雅"是废话，"单文件不超过300行"是规则
2. 单文件**不超过 200 行** — 超了就拆分
3. 规则不能**自相矛盾** — 不同文件对同一行为的要求必须一致
4. `local/` 经验**定期清理** — 过时的删掉，有价值的提炼到 rules/
5. **先改再记** — 改了规则/架构，同步更新 memory 文件
