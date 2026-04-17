# 安全加固规则

## 概述

本规则集定义了 Claude Code 在处理敏感操作时应遵循的安全最佳实践，采用 **零信任架构** 理念。

## 零信任原则

1. **永不信任**: 所有用户输入都应被视为潜在恶意
2. **最小权限**: 仅请求完成任务所需的最小权限
3. **持续验证**: 在关键操作前进行多次确认
4. **日志审计**: 记录所有敏感操作的完整上下文

## JWT 安全规范

### 禁止事项
- 不在日志中输出完整的 JWT token
- 不将 JWT 存储在代码或配置文件中
- 不使用硬编码的 secret key
- 不依赖 client-side JWT 验证

### 推荐做法
```typescript
// 使用环境变量
const secret = process.env.JWT_SECRET;

// 验证时检查过期时间
const decoded = jwt.verify(token, secret, { algorithms: ['HS256'] });

// 实施 token 刷新策略
if (isExpiringSoon(decoded)) {
  await refreshToken(userId);
}
```

## API 限流规范

### 速率限制配置
```yaml
rate_limits:
  default:
    requests_per_minute: 60
    burst: 10

  auth:
    requests_per_minute: 5
    burst: 2

  write:
    requests_per_minute: 30
    burst: 5
```

## 敏感数据处理

### 数据分类
| 级别 | 示例 | 处理方式 |
|------|------|---------|
| P0 | 密码、JWT Secret、Private Key | 永不输出、不存储 |
| P1 | 用户邮箱、手机号、身份证 | 脱敏后输出、部分遮蔽 |
| P2 | 用户名、订单号 | 可输出，需审计 |
| P3 | 公开数据 | 无限制 |

### 脱敏函数
```typescript
function maskSensitiveData(data: Record<string, unknown>): Record<string, unknown> {
  const sensitiveKeys = ['password', 'secret', 'token', 'key', 'ssn'];

  return Object.fromEntries(
    Object.entries(data).map(([k, v]) => {
      if (sensitiveKeys.some(sk => k.toLowerCase().includes(sk))) {
        return [k, '***REDACTED***'];
      }
      if (typeof v === 'string' && v.includes('@')) {
        return [k, maskEmail(v)];
      }
      return [k, v];
    })
  );
}
```

## 破坏性操作确认

在执行以下操作前必须确认:
1. 数据库迁移/删除
2. 文件系统删除 (`rm -rf`)
3. 生产环境配置修改
4. 用户数据导出/删除
5. 密钥轮换

## 合规检查清单

- 所有 secrets 使用环境变量或密钥管理服务
- 实现了请求速率限制
- JWT 验证包含过期时间检查
- 敏感数据输出前经过脱敏
- 破坏性操作需要显式确认
- 操作日志包含审计追踪
