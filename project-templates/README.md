# 项目模板说明

选择适合你项目的模板，快速初始化项目文档。

## 模板列表

| 模板文件 | 适用场景 | 技术栈 |
|---------|---------|--------|
| `template-default.md` | 通用项目 | 自定义 |
| `template-nextjs-supabase.md` | Web 应用 | Next.js + Supabase |
| `template-go-microservice.md` | 微服务 | Go + gRPC |
| `template-django-drf.md` | REST API | Django + DRF |
| `template-rust-axum.md` | 高性能服务 | Rust + Axum |
| `template-python-fastapi.md` | 现代 API | Python + FastAPI |

## 使用方法

### 方式一：手动复制

1. 选择适合的模板文件
2. 复制模板内容到项目根目录的 `CLAUDE.md`
3. 替换所有 `{{VARIABLE}}` 占位符

### 方式二：使用初始化脚本

```bash
# 初始化项目
~/.claude/scripts/init-project.sh

# 选择模板并创建
~/.claude/scripts/init-project.sh --template nextjs-supabase --name "My Project"
```

### 方式三：使用 Claude Code

```
使用 template-go-microservice 模板初始化项目
```

## 模板变量说明

| 变量 | 说明 | 示例 |
|-----|------|-----|
| `{{PROJECT_NAME}}` | 项目名称 | my-api-service |
| `{{LANGUAGE}}` | 编程语言 | Go, Python, TypeScript |
| `{{FRAMEWORK}}` | 框架 | Gin, FastAPI, Next.js |
| `{{DATABASE}}` | 数据库 | PostgreSQL, MySQL |
| `{{RUNTIME}}` | 运行时 | Node.js 20, Python 3.11 |
| `{{SERVICE_NAME}}` | 服务名称 | user-service |
| `{{ORG}}` | 组织/公司名 | mycompany |
| `{{APP_NAME}}` | Django App 名称 | core |
| `{{MODEL_NAME}}` | 数据模型名称 | User |

## 自定义模板

如需创建自定义模板：

1. 复制 `template-default.md` 作为基础
2. 根据技术栈调整目录结构和命令
3. 替换变量为实际值
4. 保存为新模板文件

## 最佳实践

### 1. 首次使用

创建新项目时，立即配置 `CLAUDE.md`：

```bash
cp ~/.claude/project-templates/template-default.md ./CLAUDE.md
# 编辑并替换变量
```

### 2. 团队协作

将 `CLAUDE.md` 提交到版本控制，确保团队一致性：

```bash
git add CLAUDE.md
git commit -m "docs: add project guidelines"
```

### 3. 持续维护

- 项目结构调整后更新目录结构
- 添加新的质量门控规则
- 更新技术栈变更

## 质量门控检查清单

每个模板都包含质量门控部分，CI/CD 中应包含：

- [ ] 类型检查
- [ ] Lint 检查
- [ ] 单元测试
- [ ] 安全扫描（可选）

## 贡献模板

欢迎贡献新模板！请确保：

1. 包含完整的目录结构
2. 提供常用命令
3. 包含代码示例
4. 有 Docker 配置（可选）
