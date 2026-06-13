# Conventions

> 改本插件时的项目特有约定。工具能强制的（lint/CI）不写这里。

## 目录布局

- **插件根 = 真正的插件组件**：`.claude-plugin/`、`skills/`、`hooks/`、`create-agent-memory.sh`。
- **拷给用户项目的模板 = `plugins/agent-memory/templates/`**：`AGENTS.md`/`CLAUDE.md`/`GEMINI.md`/`.cursorrules` + `agent-memory/`。不要把模板放回插件根（会被 `--strict` 报警、且会被 harness 误当成本仓上下文加载）。见 [decisions/2026-06-templates-out-of-plugin-root.md](decisions/2026-06-templates-out-of-plugin-root.md)。
- 模板路径有三处引用要同步：`create-agent-memory.sh`、`skills/agent-memory-init/SKILL.md` 拷贝表、`README.md` 目录树。

## 发布前硬门

- 改任何 manifest（`plugin.json` / `marketplace.json`）→ 跑 `claude plugin validate ./plugins/agent-memory --strict`，必须 `✔ passed`。
- manifest 的 `$schema` 用真实的 schemastore URL（`https://json.schemastore.org/claude-code-plugin-manifest.json` / `...-marketplace.json`），别编 `anthropic.com/...`（会 404）。

## 设计取舍

- **语义 Stop hook 永远 opt-in**：不写进 `plugin.json` 自动启用（每 session 有 API 成本）；只在 `hooks/README.md` 文档化手动安装。
- **不写通用 rules**（code-style/git/testing）：ESLint/Prettier/CI 已强制，再写一份是重复且会冲突。
