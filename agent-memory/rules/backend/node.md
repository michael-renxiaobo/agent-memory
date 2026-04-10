# Node.js Conventions

## Style
- **DO** ESLint + Prettier，提交前跑 lint
- **DO** 缩进 2 空格，字符串用单引号
- **DO** TypeScript strict mode，禁止 `any`
- **DON'T** `var`，用 `const` 优先，需要重赋值用 `let`

## Naming
- **DO** 变量/函数：camelCase `getUserInfo`
- **DO** 类：PascalCase `UserService`
- **DO** 常量：UPPER_SNAKE `MAX_RETRY_COUNT`
- **DO** 文件名：camelCase（`userService.ts`）或 kebab-case（`user-service.ts`），统一即可

## Structure
- **DO** ESM (`import/export`)，不用 CommonJS (`require`)
- **DO** 每个模块单一职责，单文件 ≤ 300 行
- **DON'T** index.ts 放业务逻辑，只做 re-export

## Async
- **DO** `async/await`，不用回调地狱
- **DON'T** 忘记 `await`（会导致 unhandled promise）
- **DO** 并发用 `Promise.all`，不用顺序 await

## Error Handling
- **DO** 自定义错误类 extends `Error`，带 `code` 属性
- **DON'T** `throw new Error('something went wrong')` — 带上下文
- **DO** 全局 unhandledRejection handler

## API
- **DO** 请求校验用 `zod` 或 `joi`
- **DO** 响应统一格式 `{ code, msg, data }`
- **DON'T** 直接返回数据库对象，做 DTO 映射

## Testing
- **DO** `vitest` 或 `jest`，测试名 `should xxx when xxx`
- **DO** mock 外部依赖（DB、API），不 mock 自身逻辑
