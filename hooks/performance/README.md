# Performance Monitoring Hook

## 描述
监控工具调用频率，记录慢操作，生成性能报告。

## 功能

### 1. 工具调用统计
- 记录每次工具调用的类型和耗时
- 统计各类型工具的使用频率
- 识别异常频繁的调用模式

### 2. 慢操作检测
- 阈值: 操作耗时 > 30 秒标记为慢操作
- 记录慢操作的上下文信息
- 生成警告建议

### 3. 性能报告
```json
{
  "sessionDuration": "2h 15m",
  "totalToolCalls": 156,
  "toolUsageBreakdown": {
    "Read": 45,
    "Write": 12,
    "Bash": 78,
    "Glob": 15,
    "Grep": 6
  },
  "slowOperations": [
    {
      "tool": "Bash",
      "command": "npm install",
      "duration": "45s",
      "timestamp": "2026-03-30T10:15:00Z"
    }
  ],
  "recommendations": [
    "考虑使用 glob 模式批量查找文件替代多次 glob 调用",
    "Bash 调用频率较高，可考虑合并命令"
  ]
}
```

## 配置

### 性能阈值
```json
{
  "slowOperationThresholdMs": 30000,
  "warningCallCount": 100,
  "reportIntervalMinutes": 60
}
```

## 使用

性能监控自动启用，无需手动调用。

查看当前性能统计:
```
/performance stats
```

重置性能计数器:
```
/performance reset
```
