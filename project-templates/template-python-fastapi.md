# {{PROJECT_NAME}} (Python + FastAPI)

## 技术栈
- **框架**: FastAPI 0.104+
- **Python**: 3.11+
- **ORM**: SQLAlchemy 2.0 (async)
- **数据库**: PostgreSQL 15+
- **迁移**: Alembic
- **验证**: Pydantic v2

## 目录结构

```
{{PROJECT_NAME}}/
├── app/
│   ├── main.py
│   ├── config.py
│   ├── database.py
│   ├── deps.py
│   ├── models/
│   ├── schemas/
│   ├── api/v1/
│   ├── services/
│   └── repositories/
├── migrations/
├── tests/
├── alembic.ini
└── pyproject.toml
```

## Pydantic 模型规范

```python
from pydantic import BaseModel, Field, EmailStr

class UserBase(BaseModel):
    username: str = Field(..., min_length=3, max_length=50)
    email: EmailStr

class UserCreate(UserBase):
    password: str = Field(..., min_length=8, max_length=128)

class UserResponse(UserBase):
    model_config = ConfigDict(from_attributes=True)
    id: int
    created_at: datetime
```

## API 路由规范

```python
@router.post("/", response_model=UserResponse, status_code=status.HTTP_201_CREATED)
async def create_user(
    data: UserCreate,
    db: AsyncSession = Depends(get_db),
) -> User:
    service = UserService(db)
    if await service.get_by_email(data.email):
        raise HTTPException(status_code=400, detail="Email already registered")
    return await service.create(data)

@router.get("/{user_id}", response_model=UserResponse)
async def get_user(user_id: int, db: AsyncSession = Depends(get_db)) -> User:
    user = await UserService(db).get_by_id(user_id)
    if not user:
        raise HTTPException(status_code=404, detail="User not found")
    return user
```

## 质量门控

- [ ] Ruff 检查 `ruff check app/`
- [ ] Ruff 格式化 `ruff format --check app/`
- [ ] Mypy 类型检查 `mypy app/`
- [ ] pytest 测试 `pytest -v`

## 常用命令

```bash
uvicorn app.main:app --reload
pytest -v --cov=app
alembic revision --autogenerate -m "description"
alembic upgrade head
docker-compose up -d
```
