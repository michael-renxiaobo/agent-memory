# MEMORY

> 索引文件。Agent 启动时只读这里，按需展开具体文件。
> 每行 ≤ 150 字符。

## 必读
- [conventions](conventions.md) — 改本插件时的项目特有约定（校验、模板位置、hook opt-in）
- [current-state](current-state.md) — 当前阶段 / 下一步

## 决策
<!-- 按时间倒序，每行：日期 + 一句话总结 + link -->
- 2026-06 拷给用户项目的模板移出插件根、归入 `templates/`（修 `--strict` 告警 + 防误加载）— [decisions/2026-06-templates-out-of-plugin-root.md](decisions/2026-06-templates-out-of-plugin-root.md)

---

**维护**：
- 新增 decision → 在"决策"加一行
- conventions/current-state 改了 → 不用改这里，索引不变
