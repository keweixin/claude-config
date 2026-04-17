# Profile Switching Command

## 描述
切换 Claude Code 的运行配置 profiles。

## 使用方法

```
/profile <profile-name>
```

## 可用 Profiles

| Profile | 用途 | 模型 |
|---------|------|------|
| default | 日常开发任务 | sonnet |
| strict | 生产环境/安全敏感任务 | opus |
| relaxed | 快速原型/探索性任务 | sonnet |
| research | 深度调研/技术选型 | opus |

## 示例

```
/profile strict    # 切换到严格模式
/profile relaxed   # 切换到宽松模式
/profile research  # 切换到研究模式
/profile default   # 恢复默认配置
```

## 实现原理

1. 读取 `~/.claude/profiles/<name>.json`
2. 解析配置并更新运行时设置
3. 应用对应的 hooks 和 rules
4. 输出切换确认信息

## 注意事项

- Profile 切换后立即生效
- 部分设置需要重启会话才能完全应用
- 使用 `/profile list` 查看所有可用 profiles
