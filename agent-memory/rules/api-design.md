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
