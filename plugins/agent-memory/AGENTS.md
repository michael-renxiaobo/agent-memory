# AGENTS.md

> 所有 Agent（Claude Code / Cursor / Gemini CLI / Copilot）读此文件。
> 这是唯一入口；`.cursorrules` / `GEMINI.md` / `CLAUDE.md` 都只是指向这里的短指针。

## 项目

<!-- FILL: 一句话描述。例如 "内部数据中台 — 把多源业务数据汇到 ClickHouse，供分析师自助查询" -->

## 关键约定（必读）

<!-- FILL: 从 agent-memory/conventions.md 提取 2-4 条最重要的项目特有约定 -->
<!-- 工具能强制的（lint/format/commit hook/CI）不要写这里 -->

1. <!-- FILL -->
2. <!-- FILL -->

## 命令

<!-- FILL: 只列 agent 跑得到的关键命令。其他让 agent 自己读 package.json/Makefile -->

| 操作 | 命令 |
|------|------|
| 开发 | <!-- FILL --> |
| 测试 | <!-- FILL --> |
| 类型检查 | <!-- FILL --> |

## 更多

需要更深的上下文时，按需读：

- [`agent-memory/MEMORY.md`](agent-memory/MEMORY.md) — 索引，决定下一步看什么
- [`agent-memory/conventions.md`](agent-memory/conventions.md) — 项目特有约定全文
- [`agent-memory/current-state.md`](agent-memory/current-state.md) — 当前阶段 / 阻塞 / 谁在做什么
- [`agent-memory/decisions/`](agent-memory/decisions/) — 关键技术决策 + why

**不要一次性全读**——按 MEMORY.md 索引按需展开。
