# {{PROJECT_NAME}} (Rust + Axum)

## 技术栈
- **语言**: Rust 1.70+
- **框架**: Axum 0.7+
- **ORM**: SQLx (async)
- **数据库**: PostgreSQL 15+
- **验证**: validator + utoipa

## 目录结构

```
{{PROJECT_NAME}}/
├── src/
│   ├── main.rs
│   ├── lib.rs
│   ├── config.rs
│   ├── error.rs
│   ├── extractors/
│   ├── handlers/
│   ├── models/
│   ├── repository/
│   ├── services/
│   └── router.rs
├── migrations/
├── Cargo.toml
└── Dockerfile
```

## 错误处理

```rust
pub enum AppError {
    NotFound,
    Unauthorized(String),
    BadRequest(String),
    Database(sqlx::Error),
    Internal,
}

impl IntoResponse for AppError {
    fn into_response(self) -> Response {
        let (status, message) = match &self {
            AppError::NotFound => (StatusCode::NOT_FOUND, self.to_string()),
            AppError::Unauthorized(msg) => (StatusCode::UNAUTHORIZED, msg.clone()),
            AppError::BadRequest(msg) => (StatusCode::BAD_REQUEST, msg.clone()),
            _ => (StatusCode::INTERNAL_SERVER_ERROR, "Internal error".to_string()),
        };
        (status, Json(json!({"error": message}))).into_response()
    }
}

pub type Result<T> = std::result::Result<T, AppError>;
```

## 质量门控

- [ ] `cargo fmt --check` 格式化检查
- [ ] `cargo clippy -- -D warnings` Lint 检查
- [ ] `cargo test` 测试通过
- [ ] `cargo audit` 安全审计

## 常用命令

```bash
cargo run
cargo build --release
cargo test -- --nocapture
cargo clippy -- -D warnings
sqlx migrate run
docker-compose up -d
```
