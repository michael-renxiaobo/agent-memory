# Code Style

## Formatting
- **DO** 用项目配置的 ESLint + Prettier，提交前跑 lint
- **DO** 缩进：JS/TS 2空格，Python 4空格，Go Tab
- **DON'T** 混用 Tab 和空格

## Naming
- **DO** 变量/函数：小驼峰 `userName`，类/组件：PascalCase `UserProfile`
- **DO** 常量：全大写下划线 `MAX_RETRY_COUNT`
- **DO** 布尔用 `is/has/can/should` 前缀
- **DON'T** 无意义缩写（`uInf` → `userInfo`）

## Files
- **DO** 文件名 = 组件名：`UserProfile.tsx` 导出 `UserProfile`
- **DO** 单文件 ≤ 300 行，超过就拆
- **DO** barrel export 统一导出

## Comments
- **DO** 只注释"为什么"，不注释"做什么"
- **DON'T** 留 TODO/FIXME，要么做要么删
- **DON'T** 注释掉代码提交，删掉它（git 能找回）
