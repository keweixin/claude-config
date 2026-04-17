# Coding Style — Immutability & Craftsmanship

> 本 skill 基于 `~/.claude/rules/common/coding-style.md` 生成，Claude Code agents 应主动加载此 skill。

## 核心原则

### 1. 不可变性（Immutability）— 最高优先级

**始终创建新对象，永远不要修改现有对象：**

```typescript
// ❌ 错误：就地修改
function modify(original: User, field: string, value: unknown): void {
  (original as Record<string, unknown>)[field] = value;
}

// ✅ 正确：返回新副本
function update<T extends object>(original: T, field: keyof T, value: T[keyof T]): T {
  return { ...original, [field]: value };
}
```

**为什么重要：**
- 防止隐藏副作用
- 简化调试和测试
- 启用安全的并发
- 使状态变化可追溯

### 2. 文件组织

**多个小文件 > 少量大文件：**

| 指标 | 推荐 | 警告 |
|------|------|------|
| 函数长度 | < 50 行 | > 50 行 → 拆分 |
| 文件长度 | 200–400 行 | > 800 行 → 提取模块 |
| 嵌套深度 | ≤ 3 层 | > 4 层 → 重构 |
| 文件内聚 | 高（单一职责）| 多职责 → 拆分 |

**按功能/领域组织，而非按类型：**
```
# ✅ 按功能分
src/
  auth/
    login.ts
    tokens.ts
  orders/
    create.ts
    cancel.ts

# ❌ 按类型分
src/
  controllers/
  services/
  models/
```

### 3. 错误处理

**全面处理，不静默吞掉：**

```typescript
// ❌ 静默失败
async function getUser(id: string) {
  try {
    return await db.users.find(id);
  } catch {
    return null; // 错误去哪了？
  }
}

// ✅ 显式处理，每层负责自己的错误语义
async function getUser(id: string): Promise<Result<User, UserNotFoundError>> {
  try {
    const user = await db.users.find(id);
    if (!user) return Err(new UserNotFoundError(id));
    return Ok(user);
  } catch (e) {
    // 记录详细上下文，仅传播语义
    logger.error('DB error fetching user', { id, cause: e });
    return Err(new UserNotFoundError(id));
  }
}
```

### 4. 输入验证

**在系统边界验证，不信任任何外部数据：**

```typescript
// ✅ 使用 schema 验证
import { z } from 'zod';
const UserSchema = z.object({
  email: z.string().email(),
  age: z.number().int().positive().max(150),
});
const result = UserSchema.safeParse(input);

// ✅ Fail fast
function processOrder(input: unknown) {
  const order = OrderSchema.parse(input); // 验证失败直接抛错
  // ...
}
```

### 5. 命名规范

| 场景 | 规范 | 示例 |
|------|------|------|
| 变量/函数 | camelCase / lowercase_snake_case | `getUserById`, `order_count` |
| 类型/接口 | PascalCase | `UserProfile`, `OrderItem` |
| 常量 | UPPER_SNAKE_CASE | `MAX_RETRY_COUNT` |
| 文件 | kebab-case / lowercase | `user-service.ts`, `constants.ts` |

### 6. 代码质量检查清单

在标记工作完成前自检：

- [ ] 函数 < 50 行
- [ ] 文件 < 800 行
- [ ] 无 > 4 层嵌套
- [ ] 错误显式处理
- [ ] 无硬编码值（用常量/配置）
- [ ] 无 mutation（优先不可变操作）
- [ ] 变量名自描述

## 语言特定注意事项

### TypeScript
- 优先使用 `const`，避免 `let`
- 使用 `unknown` 而非 `any`
- 显式标注返回类型

### Python
- 使用 `dataclass` / `NamedTuple` 替代可变 dict
- 使用 `copy.deepcopy` 而非直接引用复制

### Go
- 优先值语义，必要时用指针
- 避免全局变量和包级可变状态

### Rust
- 默认 `&T`，必要时用 `&mut T`
- 优先 `iter()` 而非索引循环
