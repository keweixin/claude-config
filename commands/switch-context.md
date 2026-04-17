# Context Switcher

Switch between different Claude Code contexts/modes.

## Usage
```
/switch-context [dev|review|research]
```

## Available Contexts

### dev (Development Mode)
- 启用 TDD 工作流
- 启用热重载
- 启用代码格式化
- 启用类型检查

### review (Review Mode)
- 启用严格检查
- 启用安全扫描
- 启用性能分析

### research (Research Mode)
- 启用深度分析
- 启用文档生成
- 启用网络搜索

## Context Files Location
`C:/Users/Administrator/.claude/contexts/`

## Examples
```
/switch-context dev
/switch-context review
/switch-context research
```

## Current Context
Context files are located at: `~/.claude/contexts/`

Current context is loaded at session start based on SessionStart hook configuration.
