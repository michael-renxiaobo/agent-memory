# Conventions

> **项目特有、工具强制不了**的约定。
>
> 不写：缩进、命名、import 顺序 → 这些归 ESLint / Prettier / Ruff / gofmt
> 不写：commit message 格式 → 这些归 commitlint / commit-msg hook
> 不写：测试覆盖率门槛 → 这些归 CI
>
> 只写：**人看代码看不出来、工具拦不住、新人会踩坑**的事。

## 怎么判断要不要写在这里

问自己：如果新人不读这个文件，**他们会写出什么样的代码？工具能挡住吗？**
- 工具能挡 → 配工具，不写这里
- 工具挡不住、但 code review 能挡 → 写在 PR template，不写这里
- 工具和 review 都难挡、靠口耳相传 → **写在这里**

## 模板

<!-- FILL: 删除不适用的小节，按下面格式写 -->

### <主题>
<!-- 一句话规则 -->
**Why**: <!-- 为什么这样 -->
**例外**: <!-- 什么情况下可以不遵守，或"无" -->

---

## 示例（可删）

### API 错误格式
所有 API 错误统一返回 `{ code: string, message: string, details?: object }`，**不**直接抛 HTTP status code。
**Why**: 前端有统一的错误处理中间件，依赖这个结构。
**例外**: 健康检查接口可以直接 200/503。

### 数据库迁移
新增字段必须 nullable 或带 default，**禁止** NOT NULL without default 的迁移。
**Why**: 生产表 5000 万行，加 NOT NULL 会锁表 ~3 分钟，去年因此挂过一次。
**例外**: 新表无所谓。
