# Agent Memory

> 跨项目的 Coding Agent 记忆系统 — Claude Code 插件

让 Agent 在每次会话中自动加载项目上下文、编码规范、历史经验，行为一致，不再重复踩坑。

## 功能

| Skill | 命令 | 用途 |
|-------|------|------|
| 初始化 | `/agent-memory-init` | 在当前项目创建 agent-memory 目录并引导填写 |
| 审查 | `/agent-memory-audit` | 检查 memory 完整性、一致性、时效性 |
| 同步 | `/agent-memory-sync` | 将最新模板同步到已有项目（不覆盖已填内容） |

## 安装

```bash
# 本地安装（开发模式）
ln -s /path/to/agent-memory ~/.claude/plugins/agent-memory

# 或从 GitHub 安装
/plugin install agent-memory@your-marketplace
```

在 `~/.claude/settings.json` 启用：

```json
{
  "enabledPlugins": {
    "agent-memory@local": true
  }
}
```

## 快速使用

```bash
# 1. 在项目中初始化
/agent-memory-init

# 2. 定期审查
/agent-memory-audit

# 3. 模板更新后同步
/agent-memory-sync
```

## 目录结构

```
agent-memory/
├── .claude-plugin/
│   └── plugin.json              # 插件元数据
├── skills/
│   ├── agent-memory-init/
│   │   └── SKILL.md             # 初始化 skill
│   ├── agent-memory-audit/
│   │   └── SKILL.md             # 审查 skill
│   └── agent-memory-sync/
│       └── SKILL.md             # 同步 skill
├── agent-memory/                # 模板文件（复制到项目中）
│   ├── project.md               # 项目身份
│   ├── README.md                # 模板说明
│   ├── AGENTS.md                # 多 Agent 入口
│   ├── .cursorrules             # Cursor 入口
│   ├── GEMINI.md                # Gemini 入口
│   ├── rules/
│   │   ├── conventions.md       # 项目级约定
│   │   ├── code-style.md        # 代码风格
│   │   ├── git.md               # Git 工作流
│   │   ├── testing.md           # 测试要求
│   │   ├── api-design.md        # API 设计
│   │   ├── deploy.md            # 部署流程
│   │   ├── security.md          # 安全要求
│   │   ├── frontend/react.md    # React 约定
│   │   └── backend/
│   │       ├── python.md        # Python 约定
│   │       └── node.md          # Node.js 约定
│   ├── hooks/
│   │   ├── capture-decision.sh  # 捕获用户纠正
│   │   └── capture-bugfix.sh    # 捕获 bug 修复
│   └── local/
│       └── developer.local.md   # 经验记录
└── create-agent-memory.sh       # 一键初始化脚本
```

## 记忆优先级

```
rules/ 规范 > project.md 知识 > local/ 经验 > 当前会话
```

## 多 Agent 支持

一份规则，多平台使用：
- **Claude Code** — 通过此插件 + CLAUDE.md
- **Cursor** — .cursorrules 自动识别
- **Gemini CLI** — GEMINI.md 自动识别

## License

MIT
