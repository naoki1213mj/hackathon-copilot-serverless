---
applyTo: "apps/web/**/*.{tsx,ts,jsx,js}"
---

# Static Web Apps Frontend Guidelines

## staticwebapp.config.json

```json
{
  "navigationFallback": { "rewrite": "/index.html" },
  "routes": [{ "route": "/api/*", "allowedRoles": ["authenticated"] }],
  "auth": { "identityProviders": { "azureActiveDirectory": {} } }
}
```

## チャットフック

```typescript
export function useChat(threadId: string) {
  return useMutation({
    mutationFn: async (message: string) => {
      const res = await fetch("/api/chat", {
        method: "POST",
        body: JSON.stringify({ message, thread_id: threadId })
      });
      return res.json();
    }
  });
}
```

## ローカル開発

```bash
swa start http://localhost:5173
```

