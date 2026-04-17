# 项目记忆

## 项目概述
- **项目名称**: 自动化数据分析系统 (bylw)
- **项目类型**: Python Flask 全栈应用
- **项目路径**: D:\bylw\xiangmu

## 技术栈

### 后端
- **框架**: Flask 3.0 + Flask-SQLAlchemy + Flask-JWT-Extended
- **数据库**: MySQL (PyMySQL) + Redis
- **数据处理**: pandas, numpy, scikit-learn
- **可视化**: matplotlib, seaborn
- **报告生成**: WeasyPrint, Jinja2

### 前端
- **架构**: 纯 HTML/CSS/JS (无框架)
- **页面**: index.html (主界面), admin.html (管理后台)
- **API通信**: 原生 Fetch API

## 架构结构

```
backend/
├── app/
│   ├── __init__.py      # Flask 应用工厂
│   ├── config.py        # 配置管理
│   ├── models/          # 数据库模型 (26张表)
│   ├── routes/          # API 路由
│   ├── services/        # 业务逻辑服务
│   ├── agents/          # AI 智能体
│   └── utils/           # 工具函数
├── run.py               # 启动入口
└── requirements.txt

frontend/
├── index.html           # 用户主界面
├── admin.html           # 管理员界面
├── css/                 # 样式文件
└── js/                  # JavaScript 文件
```

## 核心功能
1. 用户认证 (JWT)
2. 数据集上传与管理
3. 自动化数据分析 (AI Agent)
4. 分析报告生成与下载
5. Token 消费系统
6. 管理员后台 (监控、日志、用户管理)

## 数据库 (26张表)
- users, tasks, datasets, analysis_results, consumptions
- notifications, announcements, reviews, feedbacks
- model_configs, param_configs, llm_models, api_keys
- audit_logs, error_logs, admin_operation_logs, backup_records
- 等等...

## 服务地址
- 后端API: http://127.0.0.1:5000
- 前端页面: http://127.0.0.1:8888/index.html

## Docker 支持
- docker-compose.yml (生产环境)
- docker-compose.localtest.yml (本地测试)
- docker-compose.test.yml (测试环境)
