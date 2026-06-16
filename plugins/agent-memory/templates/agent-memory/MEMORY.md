# MEMORY

> 索引文件。Agent 启动时只读这里，按需展开具体文件。
> 每行 ≤ 150 字符。

## 必读
- [conventions](conventions.md) — 项目特有约定（工具强制不了的）
- [current-state](current-state.md) — 当前阶段 / 阻塞 / 下一步

## 决策
<!-- 按时间倒序，每行：日期 + 一句话总结 + link -->
<!-- 例：- 2026-03 选 ClickHouse 不选 BigQuery — [decisions/2026-03-clickhouse.md](decisions/2026-03-clickhouse.md) -->

## 个人经验（不进 Git）
- [local/developer.local.md](local/developer.local.md) — 我个人的踩坑和教训

---

**维护**：
- 新增 decision → 在"决策"加一行
- conventions/current-state 改了 → 不用改这里，索引不变
- 行数 > 50 → 考虑归档老 decisions
