# Model Switcher

Quickly switch between Claude models for different task requirements.

## Usage

```
/model <model>
```

## Available Models

| Model | Use Case | Cost | Speed |
|-------|----------|------|-------|
| haiku | Quick searches, simple questions | $0.25/1M | Fastest |
| sonnet | Daily coding, most tasks | $3/1M | Fast |
| opus | Complex architecture, deep reasoning | $15/1M | Slow |

## Examples

```
/model haiku
/model sonnet
/model opus
```

## Model Selection Guidelines

### Use Haiku (Cheapest - 80% savings)
- Simple file searches
- Quick yes/no questions
- Documentation lookups
- Routine git operations

### Use Sonnet (Default - 80% of tasks)
- Code editing and implementation
- Bug investigation
- Multi-file refactoring
- Most development tasks

### Use Opus (Most Powerful - Reserved)
- Complex architectural decisions
- Security audits
- Deep code analysis
- Multi-system design

## Session Default

Set in settings.json:
```json
{
  "env": {
    "model": "sonnet"
  }
}
```

## Token Budgets by Task Type

| Task Type | Model | Max Thinking Tokens |
|-----------|-------|---------------------|
| Quick search | haiku | 5000 |
| Simple edit | sonnet | 5000 |
| Multi-file impl | sonnet | 20000 |
| Complex arch | opus | 30000 |
| Security audit | opus | 30000 |
