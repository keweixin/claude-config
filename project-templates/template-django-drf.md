# {{PROJECT_NAME}} (Django + DRF)

## 技术栈
- **框架**: Django 4.2+ / Django REST Framework
- **Python**: 3.11+
- **数据库**: PostgreSQL 15+
- **任务队列**: Celery + Redis
- **API**: DRF + OpenAPI (drf-spectacular)

## 目录结构

```
{{PROJECT_NAME}}/
├── config/                 # Django 项目配置
│   ├── settings/
│   │   ├── base.py
│   │   ├── development.py
│   │   └── production.py
│   └── urls.py
├── apps/                   # Django Apps
│   ├── users/
│   └── core/
├── libs/                   # 公共库
├── celery/                 # Celery 配置
├── tests/                  # 测试
├── pyproject.toml
└── manage.py
```

## DRF 序列化器规范

```python
class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ['id', 'username', 'email', 'created_at']
        read_only_fields = ['id', 'created_at']

class UserCreateSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True, min_length=8)
    class Meta:
        model = User
        fields = ['id', 'username', 'email', 'password']
    def create(self, validated_data):
        password = validated_data.pop('password')
        user = User(**validated_data)
        user.set_password(password)
        user.save()
        return user
```

## 视图规范

```python
class {{ModelName}}ViewSet(viewsets.ModelViewSet):
    queryset = {{ModelName}}.objects.all()
    serializer_class = {{ModelName}}Serializer
    permission_classes = [IsAuthenticated]
    filterset_fields = ['status', 'created_by']
    search_fields = ['name', 'description']
    ordering_fields = ['created_at', 'updated_at']
```

## 质量门控

- [ ] Black 格式化 `black --check .`
- [ ] isort 排序 `isort --check-only .`
- [ ] Ruff 检查 `ruff check .`
- [ ] Mypy 类型检查 `mypy .`
- [ ] pytest 测试 `pytest -v`

## 常用命令

```bash
python manage.py runserver
python manage.py makemigrations
python manage.py migrate
pytest -v --cov=apps
celery -A {{PROJECT_NAME}} worker -l info
```
