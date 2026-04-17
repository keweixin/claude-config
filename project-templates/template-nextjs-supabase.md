# {{PROJECT_NAME}} (Next.js + Supabase)

## 技术栈
- **前端**: Next.js 14+ (App Router)
- **后端**: Next.js API Routes / Server Actions
- **数据库**: Supabase (PostgreSQL)
- **认证**: Supabase Auth
- **存储**: Supabase Storage
- **部署**: Vercel

## 项目规范

### 代码风格
- TypeScript 严格模式
- ESLint + Prettier
- 组件: 使用 Server Components 优先

## Supabase 配置

### 客户端初始化

```typescript
// lib/supabase/client.ts
import { createBrowserClient } from '@supabase/ssr'

export function createClient() {
  return createBrowserClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
  )
}
```

### 服务端初始化

```typescript
// lib/supabase/server.ts
import { createServerClient } from '@supabase/ssr'
import { cookies } from 'next/headers'

export async function createClient() {
  const cookieStore = await cookies()
  return createServerClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!,
    {
      cookies: {
        getAll() { return cookieStore.getAll() },
        setAll(cookiesToSet) {
          try {
            cookiesToSet.forEach(({ name, value, options }) =>
              cookieStore.set(name, value, options)
            )
          } catch { /* Server Component */ }
        },
      },
    }
  )
}
```

## 环境变量

```bash
# .env.local
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
```

## 质量门控

- [ ] TypeScript 编译通过 `next build`
- [ ] ESLint 无警告 `npm run lint`
- [ ] 所有测试通过 `npm run test`
