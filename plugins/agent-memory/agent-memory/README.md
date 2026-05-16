# agent-memory/

> 团队共享的项目记忆。提交到 Git。

## 文件

| 文件 | 作用 | 谁维护 |
|---|---|---|
| [`MEMORY.md`](MEMORY.md) | 索引。Agent 启动只读这个，按需展开下面 | 自动 / 偶尔人工 |
| [`conventions.md`](conventions.md) | 项目特有、工具强制不了的约定 | 团队 |
| [`current-state.md`](current-state.md) | 当前阶段、阻塞、下一步 | 团队（开 sprint 时改） |
| [`decisions/`](decisions/) | 关键技术决策，一个文件一个 | 谁做决策谁加 |
| `local/developer.local.md` | 你个人的踩坑（**不进 Git**） | 你 |

## 怎么用

**Agent**：先读项目根的 `AGENTS.md`，按需再读 `MEMORY.md` 索引展开具体文件。**不要一次性全读**。

**人**：
- 做了重要决策 → 加文件到 `decisions/`，更新 `MEMORY.md` 索引
- sprint 切换 → 改 `current-state.md`
- 发现工具拦不住的项目特有约定 → 加到 `conventions.md`
- 个人踩坑 → 写 `local/developer.local.md`，过段时间提炼有价值的到上面

## 不要写在这里

- 缩进、命名、commit 格式 → 给 ESLint / Prettier / commitlint / CI
- 技术栈版本、命令 → agent 自己读 `package.json` / `Makefile`
- "我们用 React" → 看依赖就知道
- 注释式的"做了什么" → 那是 git log 的事

写在这里的判据：**6 个月后会有人问 why、新人会踩、工具拦不住**。

## 维护

- 每 1–2 周跑 `/agent-memory-audit` 检查漂移
- `current-state.md` 超过 30 天没改 → 多半过时了
- 决策被推翻 → 旧文件改 `状态: superseded by xxx.md`，**不要删**
