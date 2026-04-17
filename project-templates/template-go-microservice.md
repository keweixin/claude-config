# {{PROJECT_NAME}} (Go Microservice)

## 技术栈
- **语言**: Go 1.21+
- **框架**: gin / chi (HTTP), gRPC
- **数据库**: PostgreSQL 15+
- **ORM**: GORM / sqlx
- **容器**: Docker, Docker Compose

## 目录结构 (六边形架构)

```
{{SERVICE_NAME}}/
├── cmd/server/main.go
├── internal/
│   ├── config/
│   ├── handler/
│   ├── service/
│   ├── repo/
│   └── model/
├── api/{{SERVICE_NAME}}/v1/*.proto
├── configs/
├── migrations/
├── Dockerfile
└── docker-compose.yaml
```

## 错误处理规范

```go
// internal/pkg/errors/errors.go
type ServiceError struct {
    Code    string
    Message string
    Err     error
}

func (e *ServiceError) Error() string {
    if e.Err != nil { return fmt.Sprintf("%s: %v", e.Message, e.Err) }
    return e.Message
}

var (
    ErrNotFound      = errors.New("not found")
    ErrAlreadyExists = errors.New("already exists")
)
```

## Docker 配置

```dockerfile
FROM golang:1.21-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o /server ./cmd/server

FROM alpine:latest
RUN apk --no-cache add ca-certificates
WORKDIR /root/
COPY --from=builder /server .
EXPOSE 8080 9090
CMD ["./server"]
```

## 质量门控

- [ ] `go build ./...` 编译通过
- [ ] `go vet ./...` 检查通过
- [ ] `go test ./...` 测试通过
- [ ] golangci-lint 检查通过

## 常用命令

```bash
go run ./cmd/server
go build -o bin/server ./cmd/server
go test ./... -v -race -coverprofile=coverage.out
docker-compose up -d
```
