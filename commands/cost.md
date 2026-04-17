# Token Cost Monitor

Display current session token usage and cost estimates.

## Usage

```
/cost
```

## Output

- Input tokens used this session
- Output tokens used this session
- Total tokens
- Estimated cost (based on current model rates)

## Model Rate Reference

| Model | Input | Output |
|-------|-------|--------|
| haiku | $0.25/1M | $1.25/1M |
| sonnet | $3/1M | $15/1M |
| opus | $15/1M | $75/1M |

## Tips

- Use `/model haiku` for simple tasks to save ~80% cost
- Use `/compact` when context is getting full
- Monitor costs with `/cost` regularly during long sessions
