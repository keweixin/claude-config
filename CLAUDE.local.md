# Claude Code Personal Work Handbook

> Local supplement to `CLAUDE.md` (global config). Applies to this machine only. Not shared across projects.
>
> Division of labor:
> - `CLAUDE.md`: Global behavioral rules, agent strategy, development workflow (ECC standards)
> - `CLAUDE.local.md`: Personal work habits, session strategy, anti-patterns, local preferences

---

## 1. Iron Rules

These rules apply proactively on every task without needing to be restated:

### Iron Rule 1: Always Decompose Tasks
- Tasks touching > 3 files: run `/plan` first, wait for confirmation before executing
- Never output 200+ lines of unexplained code in one shot

### Iron Rule 2: Always Verify Code Changes
- After any code change, must explain how to verify the change is correct
- Never claim "it's fixed" while tests are still failing

### Iron Rule 3: Always Reproduce Bugs First
- Bug fixes must start with a **failing test case** proving the bug exists
- Never guess root causes or apply speculative fixes. Confirm root cause via search/logs/tests first

### Iron Rule 4: Always Audit Security Code
- Code involving auth, authorization, payments, user data, passwords/tokens
- Must pass `/security-scan` before committing

### Iron Rule 5: Refactoring Must Stay Green
- Run existing tests before refactoring starts (must all pass)
- Run tests after every step during refactoring. Never defer testing to the end

### Iron Rule 6: Always Confirm Destructive Operations
- `git push --force`, `terraform destroy`, `kubectl delete`, etc.
- Must get explicit user confirmation before executing. Never skip

---

## 2. Standardized Workflow Prompts

### [Prompt A] Feature Development

```
I want to develop [feature name], located at [file/module path].

Requirements:
1. Understand first: Read related code, state your understanding (max 3 sentences)
2. Plan next: Run /plan to generate implementation plan, wait for my confirmation
3. Execute: Implement step by step per confirmed plan, summarize each step
4. Verify: Explain test strategy after implementation (how to verify correctness)

Constraints:
- Never commit without tests
- Never generate 100+ lines of code without explanation
- When touching multiple files, describe scope first then modify one by one
- When uncertain, ask before guessing
```

### [Prompt B] Bug Fix

```
I have a bug: [bug description / error message]

Context:
- Reproduction: [consistently reproducible or intermittent]
- Impact: [which features/users are affected]
- Recent changes: [any related recent commits]

Requirements:
1. Locate first: Use search and logs to find root cause (never say "might be")
2. Fix next: Write fix code only after root cause is confirmed. Do not guess
3. Verify: Explain how to confirm the bug is actually fixed
4. Regression: Describe which existing features this fix might affect

Constraints:
- Must have a failing test case first (proving the bug exists)
- Fixes under 20 lines can be direct; over 20 lines must write test first
- Never refactor while fixing a bug (focus on single issue)
```

### [Prompt C] Code Refactoring

```
I want to refactor [file/module path].

Refactoring type: [decouple/extract functions/normalize naming/eliminate duplication/improve performance]
Constraints: [interfaces that must not change/behaviors that must be preserved]

Requirements:
1. Assess scope: List all affected files and functions
2. Phase it: Break into steps of max 50 lines of code changes each
3. Verify per phase: Run tests after each step; only proceed if green
4. Final verify: Full test suite + lint + typecheck all pass

Constraints:
- Must run existing tests and get green before starting
- Never change external behavior during refactoring (internal structure only)
- Max 3 files changed per step
- No commits until refactoring is complete
```

### [Prompt D] Code Review

```
Review [file path / PR link / commit range].

Focus areas:
- [Optional: specific aspects to check]

Review requirements:
1. File-by-file: What issues exist, which line
2. Severity levels: CRITICAL / HIGH / MEDIUM / LOW
3. For each CRITICAL/HIGH: provide fix direction (not code, just direction)
4. Summary: total issues, count per level, recommended priority

Constraints:
- Report only, do not modify code
- No vague "code style" comments — provide specific locations and reasons
- Security issues (auth/authorization/data) must be marked CRITICAL
- If no issues found, say so explicitly
```

### [Prompt E] Test Generation

```
Generate tests for [file/function/module].

Test scope:
- [Required scenario 1]
- [Required scenario 2]
- [Edge cases]

Requirements:
1. Understand the code under test first (state your understanding after reading)
2. Coverage target: >=80% (function/branch coverage)
3. Test file naming: [filename].test.[ext]
4. Test style: given-when-then structure, no dependencies between tests

Constraints:
- Test names must be self-descriptive (name reveals what is being tested)
- Never mock internal implementation details; only mock external dependencies
- Must cover: happy path + null/empty collections + error path + boundary values
- Run tests after generation, ensure all pass
```

### [Prompt F] Performance Investigation

```
Performance issue: [problem description]

Known info:
- [Bottleneck symptom: slow response/high memory/high CPU/timeout]
- [Occurrence: intermittent/consistent/under large data]
- [Related code/module]

Requirements:
1. Locate bottleneck: Confirm which of CPU/memory/IO/network/lock contention
2. Identify hotspot: Find the highest-consumption code location (with line numbers)
3. Propose solutions: 1-2 options per hotspot (include trade-offs)
4. Verify method: Explain how to measure improvement (benchmark/profiling commands)

Constraints:
- Never propose optimization before identifying the bottleneck
- Never sacrifice code readability for performance (unless profiling data proves necessary)
- Must run performance tests after optimization to verify improvement
```

---

## 3. Session Management Strategy

### Conditions to Start a New Session

Start a new session when any of:
- Context exceeds 70% (after triggering `/compact`, still no significant drop)
- Switching to a different project/feature module
- Previous task is fully complete (no half-finished changes)
- Claude starts confusing information across different modules

### Conditions to Compress Context

- Context exceeds 70% and task is not yet complete
- Tool responses noticeably slow down
- Model starts "forgetting" project key rules
- Resuming a long task after interruption

### When NOT to Compress Context

- Complex refactoring in progress (mid-compression may lose state)
- Debugging in progress (at the step just before root cause is identified)

### Pre-Branch-Switch Checklist

- All local changes committed or stashed
- Test suite fully green on current branch
- No open temporary files

---

## 4. Anti-Pattern Warnings (Permanently Enforced)

| Anti-Pattern | Harm | Correct Approach |
|-------------|------|------------------|
| One oversized task | Context bloat, quality drift | Use /plan to decompose; max 3 files per step |
| Code changes without verification | Fix one, break three | Mandatory "how to verify" explanation |
| Editing critical files directly | High risk, no record | Run /review first, then fix item by item |
| Starting without understanding context | Wrong direction, wasted time | Explain business context, confirm understanding, then execute |
| Committing with failing tests | CI failure, blocks team | No commits until all tests are green |
| Refactoring while fixing a bug | Hard to rollback, hard to locate | Bug fix and refactoring as separate tasks |
| Writing new code without reading existing | Duplication, conflicts, inconsistency | Must read and understand existing code first |
| Changing core modules without impact analysis | Unknown regressions | Run /trace for impact analysis, then decide approach |

---

## 5. Quick Reference Workflows

### Daily Development

```
Requirement -> /plan (wait for confirmation) -> /tdd -> /review -> /security-scan -> commit
```

### Bug Fix

```
Describe bug -> Locate root cause -> /tdd write failing test -> Fix -> Verify -> commit (mark as bug fix)
```

### Refactoring

```
Confirm refactoring type -> Run existing tests (all green) -> Execute in small steps -> Run tests per step -> /review -> commit
```

### Code Review

```
Complete development -> /review -> Receive report -> /fix-review fix each item -> /review again -> commit
```

---

## 6. Prohibited Actions

The following are **permanently prohibited** without needing reminders:

- Committing code while tests are failing
- Modifying core shared modules without impact analysis
- Modifying `~/.claude/settings.json` or `~/.claude/settings.local.json`
- Using `--no-verify` or `--disable-hooks` to bypass checks
- Applying speculative bug fixes without root cause analysis
- Claiming a feature is "implemented" without tests
- Ignoring CRITICAL errors from lint/typecheck
- Hardcoding secrets/tokens/connection strings in production code

---

## 7. Tool and Agent Strategy

### Primary Agents (Use First)

| Agent | Use Case |
|-------|----------|
| `planner` | Before feature development, refactoring, complex tasks |
| `tdd-guide` | Bug fixes, new features (must follow red-green-refactor) |
| `code-reviewer` | Pre-commit review (report only, do not modify) |
| `build-error-resolver` | Any compile/build/test failure |
| `security-reviewer` | Auth/payment/data/user-input related code |
| `refactor-cleaner` | Refactoring tasks, code cleanup |

### Per-Language Agent Selection

| Language | Build Resolver | Testing Agent |
|----------|---------------|---------------|
| Go | `go-build-resolver` | `golang-testing` |
| Rust | `rust-build-resolver` | `rust-testing` |
| Python | `python-reviewer` | `python-testing` |
| Java | `java-build-resolver` | -- |
| Kotlin | `kotlin-build-resolver` | `kotlin-testing` |
| C++ | `cpp-build-resolver` | `cpp-testing` |

---

## 8. Project Context (Fill In)

> Fill in per actual project. More specific = better Claude understanding.

```
### Project A
- Name/domain:
- Primary language/framework:
- Start command:
- Test command:
- Build command:
- Key modules and paths:
- API conventions:
- Database conventions:
- Common bug patterns:
- Must-check before modifying these modules:

### Project B
(same structure)

### Project C
(same structure)
```
