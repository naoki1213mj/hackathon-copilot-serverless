---
mode: agent
description: デモ前の最終チェック
---

# Final Check

## 1. ヘルスチェック

```bash
curl localhost:7071/runtime/webhooks/mcp/sse  # MCP
swa start  # Frontend
```

## 2. 審査基準

| 基準 | 確認 |
|------|------|
| Why MS | Serverless + Foundry + Guardrails |
| Why Now | MCP GA + Durable Agents |
| 統合 | 5領域カバー |
| ACR | 従量課金見積もり |

## 3. デモシナリオ

- [ ] 30秒ピッチ暗記
- [ ] Guardrails発動デモ
- [ ] DEMO_MODE確認

