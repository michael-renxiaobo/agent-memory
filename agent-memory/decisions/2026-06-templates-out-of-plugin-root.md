# 拷给用户项目的模板移出插件根，归入 `templates/`

- **日期**: 2026-06-13
- **状态**: active

## 背景

插件根（`plugins/agent-memory/`）原本直接放着 `AGENTS.md`、`CLAUDE.md`、`GEMINI.md`、`.cursorrules` 和整个 `agent-memory/` 目录。这些其实是 `agent-memory-init` skill 和 `create-agent-memory.sh` **拷贝到用户项目里**的模板，不是插件自身的组件。

`claude plugin validate --strict` 把插件根的 `CLAUDE.md` 报为告警："CLAUDE.md at the plugin root is not loaded as project context"。更糟的是：在本仓库开发时，这个模板 `CLAUDE.md` 真的被 Claude Code 当成本仓库的 agent 指引加载进了上下文——一个模板被误当成了实际指令。

## 决策

把全部"拷给用户项目"的模板移进 `plugins/agent-memory/templates/`：

```
templates/
├── AGENTS.md / CLAUDE.md / GEMINI.md / .cursorrules
└── agent-memory/   (MEMORY.md / conventions.md / current-state.md / decisions/ / local/)
```

插件根此后只保留真正的插件组件：`.claude-plugin/`、`skills/`、`hooks/`、`create-agent-memory.sh`。

同步更新三处引用：`create-agent-memory.sh`（`$SRC/templates/...`）、`agent-memory-init/SKILL.md` 拷贝表、`README.md` 目录树。

## 理由（Why）

- 一个插件根的 `CLAUDE.md`/`AGENTS.md` 会被 harness 当成开发该插件时的上下文加载——模板内容（"读 AGENTS.md"那种指针）会污染甚至误导。
- `--strict` 是发布前的硬门，留着这个告警等于带病发布。
- 概念上更干净：插件根 = 插件组件；`templates/` = 产物。

## 当时考虑过

- **只移 `CLAUDE.md`**（校验器只点名了它）：不一致，其余模板仍在根上有同样的误加载风险。放弃。
- **保持现状、只在非 strict 模式发布**：回避了告警但没解决"模板被误当上下文"的真实隐患。放弃。

## 已知代价

- 改插件的人要记住模板在 `templates/` 下，不在插件根（已写进根 `AGENTS.md` 约定）。
- 任何引用旧路径的外部脚本会失效——本仓库内已全部更新。
