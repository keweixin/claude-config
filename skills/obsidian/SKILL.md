---
name: obsidian
description: 根据需求生成 Obsidian 风格的精美 Markdown 文件，自动添加 YAML frontmatter、callout 提示、标签、优雅的标题层级和格式化结构。
---

# /btw - Obsidian 美观笔记生成器

根据用户需求，生成结构清晰、样式精美的 Obsidian Markdown 文件。

## 使用方式

```
/btw <需求描述>
```

## 生成原则

### 1. 文件结构顺序

```
YAML frontmatter（标签、日期、创建者等）
    ↓
# 一级标题（文件主题）
    ↓
> 简短导言 / 说明
    ↓
## 二级标题（章节）
### 三级标题（子节）
    ↓
标签（底部）
```

### 2. YAML Frontmatter 模板

```yaml
---
uid: <8位时间戳>
title: <自动生成的文件标题>
tags:
  - <主标签>
  - <子标签>
created: <YYYY-MM-DD>
source: manual
---
```

### 3. Obsidian Callout 语法

根据内容类型选用：

```markdown
> [!note] 备注
> 提示类内容

> [!tip] 技巧
> 最佳实践

> [!warning] 注意
> 警告或需谨慎的内容

> [!example] 示例
> 代码示例或案例

> [!summary] 总结
> 章节或全文总结

> [!question] 问题
> 思考题或待解答
```

### 4. 标题层级规范

- `#` — 文件主标题（唯一）
- `##` — 大章节（2~4 个）
- `###` — 子章节
- `####` — 细节点（尽量避免）

### 5. 标签命名规范

- 小写
- 用 `-` 连接：`#自动化测试` → `automation-testing`
- 分类前缀：`type/`, `status/`, `project/`

```yaml
tags:
  - automation-testing
  - python
  - jenkins
  - type/interview
  - status/prepared
```

### 6. 列表与表格

- 无序列表用 `-`（Obsidian 兼容）
- 有序列表用 `1.`
- 表格必须有表头，且对齐清晰
- 代码块注明语言：` ```python `

### 7. 内部链接

- 使用 `[[链接]]` 语法
- 链接到同 vault 的其他笔记

### 8. 水平分隔线

使用 `---` 分隔大章节，增强可读性。

## 执行流程

1. **解析需求**：判断笔记类型（教程/笔记/面试/模板/总结）
2. **生成 frontmatter**：根据主题自动打标签
3. **构建大纲**：按上述结构顺序组织内容
4. **丰富内容**：善用 callout、列表、表格
5. **输出完整 MD**：可直接粘贴到 Obsidian

## 输出示例框架

```markdown
---
uid: 20260409
title: <标题>
tags:
  - <标签1>
  - <标签2>
created: <YYYY-MM-DD>
source: manual
---

# <主题>

> <导言一句话概括本文重点>

---

## <章节一>

### <子节>

<正文内容>

> [!tip]
> <技巧或注意点>

---

## <章节二>

### <子节>

<正文内容>

| 项目 | 说明 |
|------|------|
|      |      |

---

> [!summary]
> 本文覆盖了 <主题> 的核心内容，重点包括：
> - <要点1>
> - <要点2>
> - <要点3>

#<标签1> #<标签2>
```

## 注意事项

- **不要**生成超过 200 行的超长笔记，拆分为多篇
- **不要**在标题中使用 emoji（Obsidian 中用 Callout 代替）
- **不要**省略 YAML frontmatter（这是 Obsidian 笔记的灵魂）
- **始终**在底部添加标签
- **始终**用 `---` 分隔大章节
