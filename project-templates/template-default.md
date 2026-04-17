# {{PROJECT_NAME}}

## 技术栈
- **语言**: {{LANGUAGE}}
- **框架**: {{FRAMEWORK}}
- **数据库**: {{DATABASE}}
- **运行时**: {{RUNTIME}}

## 项目规范

### 代码风格
- {{CODING_STYLE_GUIDE}}
- 使用工具: {{LINT_TOOL}}
- 格式化工具: {{FORMAT_TOOL}}

### 分支策略
- 主分支: `main` (生产环境)
- 开发分支: `develop`
- 特性分支: `feature/xxx`
- 修复分支: `fix/xxx`
- 发布分支: `release/vx.x.x`

### Git 提交规范
```
<type>(<scope>): <subject>

feat: 新功能
fix: 错误修复
docs: 文档更新
style: 代码格式（不影响功能）
refactor: 重构
test: 测试
chore: 构建/工具
```

## 质量门控

- [ ] 类型检查通过 `{{TYPE_CHECK_COMMAND}}`
- [ ] 测试全部通过 `{{TEST_COMMAND}}`
- [ ] Lint 检查通过 `{{LINT_COMMAND}}`
- [ ] 安全扫描通过 `{{SECURITY_COMMAND}}`

## 目录结构

```
{{PROJECT_ROOT}}
├── cmd/              # 程序入口
├── internal/        # 私有包
│   ├── handler/     # HTTP/GRPC 处理层
│   ├── service/     # 业务逻辑层
│   ├── repo/        # 数据访问层
│   └── model/       # 数据模型
├── pkg/             # 公共库
├── api/             # API 定义 (OpenAPI/Protobuf)
├── configs/         # 配置文件
├── scripts/         # 脚本工具
├── test/            # 集成测试
└── docs/            # 文档
```

## 环境变量

```bash
# 复制模板
cp .env.example .env
```

## 开发流程

1. 从 `develop` 创建特性分支
2. 完成开发后提交 PR
3. 通过 CI/CD 质量门控
4. 合并到 `develop` 进行测试
5. 发布时合并到 `main`
