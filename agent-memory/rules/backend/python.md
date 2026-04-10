# Python Conventions

## Style
- **DO** 遵循 PEP8，用 `black` 格式化，`ruff` lint
- **DO** 缩进 4 空格，字符串用双引号
- **DO** 类型注解：函数签名必须标注参数和返回值类型
- **DON'T** 用 `Any` 类型，除非有充分理由

## Naming
- **DO** 变量/函数：snake_case `get_user_info`
- **DO** 类：PascalCase `UserService`
- **DO** 常量：UPPER_SNAKE `MAX_RETRY_COUNT`
- **DON'T** 单字母变量（循环计数器 `i` 除外）

## Structure
- **DO** 每个模块单一职责
- **DO** `__init__.py` 明确导出，不放业务逻辑
- **DON'T** 循环导入 — 用依赖注入或延迟导入

## Async
- **DO** I/O 密集操作用 `async/await`
- **DON'T** 在 async 函数中用阻塞调用（如 `time.sleep` → `asyncio.sleep`）

## Testing
- **DO** `pytest`，测试函数名 `test_should_xxx_when_xxx`
- **DO** fixture 管理测试数据，不硬编码
- **DON'T** 测试依赖执行顺序

## Error Handling
- **DO** 自定义异常继承 `Exception`，语义化命名
- **DON'T** 裸 `except:`，至少捕获 `Exception`
- **DO** 日志用 `logging`，不用 `print`
