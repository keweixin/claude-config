# Context Compaction

Manually trigger context compression to reduce token usage.

## Usage

```
/compact
```

## What It Does

1. Analyzes current conversation context
2. Preserves critical decisions and patterns
3. Compresses redundant history
4. Aims for 50-70% token reduction

## When to Use

- Context approaching 50% capacity
- After completing major milestones
- Before complex new tasks
- Session costs getting high

## What Gets Compressed

- Repeated explanations
- Verbose tool outputs
- Redundant context
- Expired temporary states

## What Gets Preserved

- Key architectural decisions
- Active file paths and patterns
- Current task state
- Important findings

## Auto-Compaction

Configured to trigger automatically at 50% context in settings.json:
```
CLAUDE_AUTOCOMPACT_PCT_OVERRIDE: "50"
```

This is more aggressive than the default 95%, optimizing for cost reduction.
