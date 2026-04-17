---
name: fix-review
description: 修复 Code Review 发现的问题 — 接收 review 报告，逐个修复 CRITICAL/HIGH 问题
---

# Fix Review Command

接收 `/review` 输出的报告，逐个修复问题。

## 输入

`/fix-review` 后粘贴 `/review` 的完整报告，或描述已知的 CRITICAL/HIGH 问题。

## 工作流程

### Step 1：确认范围
- 阅读 review 报告，逐条列出所有 CRITICAL/HIGH 问题
- 对每个问题说出修复方案（不超过 2 句话），等我确认后再改

### Step 2：逐个修复
- 每次最多改 **3 个同类问题**（不改无关的内容）
- 每个修复后说明「改了什么 + 为什么这样改」

### Step 3：验证
- 修复后运行测试：`npm test` / `pytest` / `cargo test` / `go test`
- 确认测试全绿再继续

### Step 4：汇总
- 全部修复完成后，列出：修了哪些问题、未修哪些（及原因）

## 约束

- 只修 CRITICAL/HIGH 问题
- MEDIUM/LOW 问题记录到 TODO，不阻塞
- 修复时不允许同时重构（聚焦单一问题）
- 不在未跑测试的情况下声称「修好了」
