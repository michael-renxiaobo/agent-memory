# AGENTS.md

> 所有 Agent（Claude Code / Cursor / Gemini CLI / Copilot）读此文件。
> 这是唯一入口；`.cursorrules` / `GEMINI.md` / `CLAUDE.md` 都只是指向这里的短指针。

## 项目

`agent-memory` — 一个 Claude Code marketplace（单插件）+ 该插件本身。给团队项目装一份可提交到 Git、所有 agent 都读得到、自动检查漂移的上下文。本仓库自身也 dogfood 该插件。

## 关键约定（必读）

1. **模板放 `plugins/agent-memory/templates/`，不放插件根** —— 插件根只放真正的插件组件（`skills/`、`hooks/`、`.claude-plugin/`）。详见 [decisions/2026-06-templates-out-of-plugin-root.md](agent-memory/decisions/2026-06-templates-out-of-plugin-root.md)。
2. **改 manifest 后跑 `claude plugin validate ./plugins/agent-memory --strict`** —— `--strict` 把告警当错误，是发布前的硬门。
3. **语义 Stop hook 永远 opt-in** —— 不写进 `plugin.json` 自动启用（有 per-session API 成本）。

## 命令

| 操作 | 命令 |
|------|------|
| 校验插件 | `claude plugin validate ./plugins/agent-memory --strict` |
| 脚手架（不走插件机制） | `cd <target-project> && bash plugins/agent-memory/create-agent-memory.sh` |

## 更多

需要更深的上下文时，按需读：

- [`agent-memory/MEMORY.md`](agent-memory/MEMORY.md) — 索引，决定下一步看什么
- [`agent-memory/decisions/`](agent-memory/decisions/) — 关键技术决策 + why

**不要一次性全读**——按 MEMORY.md 索引按需展开。
