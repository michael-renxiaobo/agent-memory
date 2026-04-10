#!/bin/bash
set -e

DIR="agent-memory"
RULES="${DIR}/rules"
LOCAL="${DIR}/local"
HOOKS="${DIR}/hooks"

mkdir -p "${RULES}/frontend" "${RULES}/backend" "${LOCAL}" "${HOOKS}"

echo "Creating agent-memory..."

# --- Root-level agent entry files (copy to project root) ---
cat > "${DIR}/AGENTS.md" << 'EOF'
# AGENTS.md

> Agent 入口。完整规范在 `agent-memory/`。

## 项目

<!-- FILL: 一句话描述 -->

## 命令

| 操作 | 命令 |
|------|------|
| 开发 | <!-- FILL --> |
| 构建 | <!-- FILL --> |

## 关键规则

<!-- FILL: 从 conventions.md 提取 3-5 条最重要的 -->

完整规范：`agent-memory/rules/`
EOF

cat > "${DIR}/.cursorrules" << 'EOF'
# Cursor Rules

> 完整规范在 `agent-memory/`。

## 项目

<!-- FILL: 一句话描述 -->

## 命令

| 操作 | 命令 |
|------|------|
| 开发 | <!-- FILL --> |
| 构建 | <!-- FILL --> |

## 关键规则

<!-- FILL: 从 conventions.md 提取 3-5 条最重要的 -->

完整规范：`agent-memory/rules/`
EOF

cat > "${DIR}/GEMINI.md" << 'EOF'
# GEMINI.md

> Gemini CLI 入口。完整规范在 `agent-memory/`。

## 项目

<!-- FILL: 一句话描述 -->

## 命令

| 操作 | 命令 |
|------|------|
| 开发 | <!-- FILL --> |
| 构建 | <!-- FILL --> |

## 关键规则

<!-- FILL: 从 conventions.md 提取 3-5 条最重要的 -->

完整规范：`agent-memory/rules/`
EOF

# --- README ---
cat > "${DIR}/README.md" << 'READMEEOF'
# Agent Memory

> 跨项目的 Agent 记忆系统。每个新项目复制此目录，按需填写。

## 快速开始（新项目）

```bash
cp -r agent-memory/ /path/to/new-project/agent-memory/
cp agent-memory/AGENTS.md /path/to/new-project/
cp agent-memory/.cursorrules /path/to/new-project/
cp agent-memory/GEMINI.md /path/to/new-project/
rm -rf /path/to/new-project/agent-memory/local/*
```

然后填写：
1. `project.md` — 项目身份、技术栈、架构、命令
2. `rules/conventions.md` — 项目级约定
3. `rules/deploy.md` — 构建和发布流程
4. 根级 `AGENTS.md` / `.cursorrules` / `GEMINI.md` — 填入项目名和关键规则
5. 不适用的 rules 文件删除（如非前端项目删 `frontend/`，无后端删 `backend/`）

## Agent 阅读顺序

| 顺序 | 文件 | 作用 |
|------|------|------|
| 1 | 根级 `AGENTS.md` / `CLAUDE.md` | 入口，指向 agent-memory |
| 2 | project.md | 项目身份、技术栈、当前状态 |
| 3 | rules/conventions.md | 项目级约定（必读） |
| 4 | rules/ 其他文件 | 通用规范约束 |
| 5 | local/developer.local.md | 历史踩坑、经验教训 |

## 优先级

```
rules/ > project.md > local/ > 当前会话
```

## 目录

```
agent-memory/
├── README.md
├── project.md                 # 项目身份（每个项目填写）
├── AGENTS.md                  # 多 Agent 入口（复制到项目根）
├── .cursorrules
├── GEMINI.md
├── rules/
│   ├── conventions.md         # 项目级约定（每个项目填写）
│   ├── code-style.md
│   ├── git.md
│   ├── testing.md
│   ├── api-design.md
│   ├── deploy.md
│   ├── security.md
│   ├── frontend/react.md
│   └── backend/
│       ├── python.md
│       └── node.md
├── hooks/                     # 自动捕获 hooks
│   ├── capture-decision.sh
│   └── capture-bugfix.sh
└── local/
    └── developer.local.md     # 不上传 Git
```

## 维护原则

1. 规则必须**可执行** — "代码要优雅"是废话，"单文件不超过300行"是规则
2. 单文件**不超过 200 行** — 超了就拆分
3. 规则不能**自相矛盾** — 不同文件对同一行为的要求必须一致
4. `local/` 经验**定期清理** — 过时的删掉，有价值的提炼到 rules/
5. **先改再记** — 改了规则/架构，同步更新 memory 文件
READMEEOF

# --- project.md ---
cat > "${DIR}/project.md" << 'EOF'
# Project Memory

> 每个新项目必须填写。按 `<!-- FILL -->` 标记填写。

## Identity

- **项目名**: <!-- FILL -->
- **仓库**: <!-- FILL -->
- **描述**: <!-- FILL -->

## Tech Stack

| 层级 | 技术 | 版本/备注 |
|------|------|-----------|
| 框架 | <!-- FILL --> | <!-- FILL --> |
| 语言 | <!-- FILL --> | <!-- FILL --> |
| 构建 | <!-- FILL --> | <!-- FILL --> |
| 样式 | <!-- FILL --> | <!-- FILL --> |
| 状态管理 | <!-- FILL --> | <!-- FILL --> |

## Architecture

```
<!-- FILL: 只列关键目录 -->
src/
├── ...
```

## Commands

| 操作 | 命令 |
|------|------|
| 安装依赖 | <!-- FILL --> |
| 开发 | <!-- FILL --> |
| 类型检查 | <!-- FILL --> |
| 构建 | <!-- FILL --> |
| Lint | <!-- FILL --> |
| 测试 | <!-- FILL --> |

## Current State

- **阶段**: <!-- FILL -->
- **阻塞项**: <!-- FILL 或 无 -->
- **下一步**: <!-- FILL -->

## Key Decisions

1. **决策**: <!-- FILL -->
   - 原因: <!-- FILL -->
   - 当时考虑过: <!-- FILL -->
EOF

# --- rules/conventions.md ---
cat > "${RULES}/conventions.md" << 'EOF'
# Project Conventions

> 项目级约定。区别于通用规则，这里是这个项目特有的做法。
> 每个新项目必须填写。

## 导出

<!-- FILL: 如 "named export，不用 default export" -->

## 状态管理

<!-- FILL: 如 "全局用 zustand，组件内用 useState" -->

## API 通信

<!-- FILL: 如 "统一 fetch 封装，禁止组件内直接调用" -->

## 目录组织

<!-- FILL: 如 "按功能模块组织" -->

## 样式方案

<!-- FILL: 如 "TailwindCSS 优先，不用内联 style" -->

## 其他

<!-- FILL: 任何项目特有规则 -->
EOF

# --- rules/code-style.md ---
cat > "${RULES}/code-style.md" << 'EOF'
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
EOF

# --- rules/git.md ---
cat > "${RULES}/git.md" << 'EOF'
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
EOF

# --- rules/testing.md ---
cat > "${RULES}/testing.md" << 'EOF'
# Testing

## 原则
- **DO** 核心逻辑必须有单测，覆盖率 ≥ 80%
- **DO** 用例名 = 场景 + 预期：`"should return error when input is empty"`
- **DON'T** 走过场测试 / 跳过用例

## 层级

| 层级 | 覆盖范围 | 执行时机 |
|------|---------|---------|
| 单元 | 工具函数、hooks、纯逻辑 | 本地 + pre-commit |
| 集成 | 组件交互、API 对接 | PR 前 |
| E2E | 核心业务流程 | 发布前 |

## 编写
- **DO** 用例独立运行，不依赖其他用例
- **DO** 覆盖异常场景：空输入、格式错误、超时
- **DON'T** 依赖外部环境（真实 DB/API）

## 通过率
- 核心路径：**100%**
- 非核心：**≥ 95%**
- CI 失败 **禁止合入**
EOF

# --- rules/api-design.md ---
cat > "${RULES}/api-design.md" << 'EOF'
# API Design

## 风格
- **DO** RESTful，资源名词复数，HTTP method 表操作
- **DO** 路径版本号：`/v1/users`
- **DON'T** 路径用驼峰，用 kebab-case

## 响应
```json
{ "code": 0, "msg": "success", "data": {} }       // 成功
{ "code": 400, "msg": "原因描述", "data": {} }      // 失败
```

## 参数
- **DO** 入参严格校验（类型、格式、长度、范围）
- **DO** 日期 `yyyy-MM-dd HH:mm:ss`，布尔用 `true/false`
- **DO** 查询参数小驼峰：`?pageSize=10`

## 其他
- **DO** 关键接口加限流
- **DO** 所有接口写文档
- **DO** POST 保证幂等性（token 防重复）
EOF

# --- rules/deploy.md ---
cat > "${RULES}/deploy.md" << 'EOF'
# Deploy

## 构建
- **命令**: <!-- FILL -->
- **产物**: <!-- FILL -->
- **前置检查**: <!-- FILL -->

## 发布
<!-- FILL: 发布流程 -->

## 环境

| 环境 | 用途 | 触发 |
|------|------|------|
| dev | 本地开发 | <!-- FILL --> |
| staging | 预发布 | <!-- FILL --> |
| production | 生产 | <!-- FILL --> |

## 回滚
<!-- FILL -->

## 注意事项
- **DON'T** 生产开 debug 模式
- **DO** 发布前确认环境变量
EOF

# --- rules/security.md ---
cat > "${RULES}/security.md" << 'EOF'
# Security

## 数据
- **DON'T** 硬编码密码/token/密钥，用环境变量
- **DO** 敏感数据脱敏，传输用 HTTPS

## 接口
- **DO** 关键接口鉴权，Token 设有效期
- **DO** 防注入：SQL 参数化、XSS 过滤、CSRF 令牌
- **DO** 限流，超限 429

## 权限
- **DO** 最小权限原则，角色分级
- **DON'T** 日志/返回中暴露敏感信息

## 依赖 & 环境
- **DO** `npm audit` 定期检查
- **DO** 开发/测试/生产环境隔离
EOF

# --- rules/frontend/react.md ---
cat > "${RULES}/frontend/react.md" << 'EOF'
# React Conventions

## Components
- **DO** 函数组件 + Hooks，禁用 class
- **DO** Props 用 TypeScript interface，放文件顶部
- **DO** 单文件一个主组件，子组件 > 30行就拆
- **DON'T** Props > 10个 — 考虑组合模式或拆分
- **DO** named export，不用 default export

## Hooks
- **DO** 自定义 hook 以 `use` 开头，单一职责
- **DON'T** 在循环/条件/嵌套函数中调用 Hooks
- **DON'T** 滥用 useMemo/useCallback，有性能问题再加

## State
- **DO** 状态名语义化：`isVisible`, `isLoading`
- **DO** 跨组件共享用 Context 或状态库
- **DON'T** 直接修改 state，用 setState

## Styling
- **DO** TailwindCSS 优先
- **DON'T** 内联 style 对象

## Performance
- **DO** 大列表虚拟滚动
- **DO** 非首屏组件 lazy load
EOF

# --- rules/backend/python.md ---
cat > "${RULES}/backend/python.md" << 'EOF'
# Python Conventions

## Style
- **DO** PEP8 + `black` + `ruff`
- **DO** 缩进 4 空格
- **DO** 类型注解：函数签名必须标注参数和返回值
- **DON'T** 用 `Any`

## Naming
- **DO** 变量/函数：snake_case
- **DO** 类：PascalCase
- **DO** 常量：UPPER_SNAKE
- **DON'T** 单字母变量（`i` 除外）

## Structure
- **DO** 每个模块单一职责
- **DO** `__init__.py` 明确导出，不放业务逻辑
- **DON'T** 循环导入

## Async
- **DO** I/O 密集用 `async/await`
- **DON'T** async 中用阻塞调用（`time.sleep` → `asyncio.sleep`）

## Testing
- **DO** `pytest`，测试名 `test_should_xxx_when_xxx`
- **DON'T** 测试依赖执行顺序

## Error Handling
- **DO** 自定义异常，语义化命名
- **DON'T** 裸 `except:`，至少捕获 `Exception`
- **DO** 用 `logging`，不用 `print`
EOF

# --- rules/backend/node.md ---
cat > "${RULES}/backend/node.md" << 'EOF'
# Node.js Conventions

## Style
- **DO** ESLint + Prettier，TypeScript strict
- **DO** `const` 优先，需要重赋值用 `let`
- **DON'T** `var`，禁止 `any`

## Naming
- **DO** 变量/函数：camelCase
- **DO** 类：PascalCase
- **DO** 常量：UPPER_SNAKE

## Structure
- **DO** ESM (`import/export`)，不用 CommonJS
- **DO** 单文件 ≤ 300 行
- **DON'T** index.ts 放业务逻辑

## Async
- **DO** `async/await`，不用回调
- **DO** 并发用 `Promise.all`
- **DON'T** 忘记 `await`

## Error Handling
- **DO** 自定义错误类 extends `Error`，带 `code`
- **DO** 全局 unhandledRejection handler

## Testing
- **DO** `vitest` 或 `jest`
- **DO** mock 外部依赖，不 mock 自身逻辑
EOF

# --- hooks ---
cat > "${HOOKS}/README.md" << 'EOF'
# Hooks

> 配合 Claude Code hooks 使用，自动捕获经验到 local/developer.local.md。

## 安装

在项目根目录 `.claude/settings.json` 中添加：

```json
{
  "hooks": {
    "PostToolUse": [
      { "command": "bash agent-memory/agent-memory/hooks/capture-decision.sh" },
      { "command": "bash agent-memory/agent-memory/hooks/capture-bugfix.sh" }
    ]
  }
}
```

## 脚本

| 脚本 | 用途 |
|------|------|
| `capture-decision.sh` | 捕获用户纠正（"不要"→ 记录到 Gotchas） |
| `capture-bugfix.sh` | 捕获 bug 修复过程（error + fix） |
EOF

cat > "${HOOKS}/capture-decision.sh" << 'HOOKEOF'
#!/bin/bash
LOG_FILE="${CLAUDE_PROJECT_DIR:-.}/agent-memory/agent-memory/local/developer.local.md"
[ -f "$LOG_FILE" ] || exit 0
INPUT=$(cat)
if echo "$INPUT" | grep -qiE '"(不要|不对|改用|别这样|应该用|换用|not that|use .* instead|don.t|改一下)"'; then
  echo "" >> "$LOG_FILE"
  echo "### [$(date '+%Y-%m-%d %H:%M')] 自动捕获的纠正" >> "$LOG_FILE"
  echo "<!-- 请补充完整上下文 -->" >> "$LOG_FILE"
fi
exit 0
HOOKEOF

cat > "${HOOKS}/capture-bugfix.sh" << 'HOOKEOF'
#!/bin/bash
LOG_FILE="${CLAUDE_PROJECT_DIR:-.}/agent-memory/agent-memory/local/developer.local.md"
[ -f "$LOG_FILE" ] || exit 0
INPUT=$(cat)
if echo "$INPUT" | grep -qiE '(error TS|Error:|FAILED|Cannot find|Module not found|Type.*is not assignable)'; then
  ERROR_LINE=$(echo "$INPUT" | grep -oiE '.{0,100}(error TS|Error:|Cannot find|Module not found).{0,100}' | head -1)
  echo "" >> "$LOG_FILE"
  echo "### [$(date '+%Y-%m-%d %H:%M')] 自动捕获的错误" >> "$LOG_FILE"
  echo "- 错误: \`${ERROR_LINE}\`" >> "$LOG_FILE"
  echo "- 状态: 待补充修复方案" >> "$LOG_FILE"
fi
exit 0
HOOKEOF

chmod +x "${HOOKS}/capture-decision.sh" "${HOOKS}/capture-bugfix.sh"

# --- local/developer.local.md ---
cat > "${LOCAL}/developer.local.md" << 'EOF'
# Experience Log

> 项目特定经验。不上传 Git，不迁移。

## Bugs & Fixes

<!-- 格式：问题 → 原因 → 修复 → 文件 -->

---

## Decisions

<!-- 技术选型和权衡 -->

---

## Gotchas

<!-- 不报错但浪费时间的坑 -->

---

## Lessons

<!-- 通用教训，跨项目也能用 -->
EOF

echo "Done. $(pwd)/${DIR}/"
echo "Next: fill in project.md, rules/conventions.md, rules/deploy.md"
echo "Copy AGENTS.md/.cursorrules/GEMINI.md to project root and fill in"
