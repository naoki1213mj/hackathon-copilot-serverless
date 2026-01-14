# Infrastructure

Azure Bicep (CAF Compliant, Serverless)

## デプロイ

```bash
az deployment group create \
  -g rg-aiagent-dev-jpe \
  -f main.bicep \
  -p projectName=aiagent environment=dev
```

## コスト見積もり

| サービス | 待機時 | 課金 |
|----------|--------|------|
| Functions Flex | ¥0 | 実行時間 |
| Cosmos Serverless | ¥0 | RU消費 |
| Static Web Apps | ¥0 | 帯域幅 |

