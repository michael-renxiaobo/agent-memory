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
