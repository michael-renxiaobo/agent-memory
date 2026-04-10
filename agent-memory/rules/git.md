# Git Workflow

## 分支
- **main**: 生产，只接受 PR
- **feature/\***: 功能分支，从 main 切出，PR 合回
- **DON'T** 直接在 main 上开发

## Commit
- **DO** 格式：`type: 简短描述`（feat/fix/refactor/docs/test/chore）
- **DO** 首字母小写，不加标点，≤ 50字
- **DON'T** 一个提交含多个不相关改动
- **DO** 原子提交：每个提交是完整可理解的变更

## PR
- **DO** 标题 < 70字符，正文说明 What + Why
- **DO** PR 前自测通过
- **DON'T** 合入 CI 失败的代码
- **DO** 合并后删功能分支
