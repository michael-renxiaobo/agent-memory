# Hooks

> 配合 Claude Code hooks 使用，自动捕获经验到 local/developer.local.md。

## 安装

在项目根目录的 `.claude/settings.json` 中添加：

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "command": "bash agent-memory/agent-memory/hooks/capture-decision.sh"
      }
    ]
  }
}
```

## 脚本

| 脚本 | 用途 | 触发方式 |
|------|------|---------|
| `capture-decision.sh` | 捕获用户纠正（"不要这样做"→ 记录到 Gotchas） | PostToolUse hook |
| `capture-bugfix.sh` | 捕获 bug 修复过程（error + fix） | PostToolUse hook |

## 原理

hook 脚本监听工具调用结果，当检测到：
- 用户纠正模式（"不对"、"不要"、"改用"）
- 错误修复模式（error → fix）

自动追加一条记录到 `agent-memory/local/developer.local.md`。
