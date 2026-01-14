---
mode: agent
description: サーバーレス環境へデプロイ
---

# Deploy Serverless

## Step 1: リソースグループ

```bash
az group create -n rg-aiagent-prod-jpe -l japaneast
```

## Step 2: インフラデプロイ

```bash
az deployment group create \
  -g rg-aiagent-prod-jpe \
  -f infra/main.bicep \
  -p projectName=aiagent environment=prod
```

## Step 3: MCP Server

```bash
cd apps/mcp-server
func azure functionapp publish func-aiagent-mcp-prod-jpe
```

## Step 4: Static Web Apps

```bash
cd apps/web
swa deploy ./dist --env production
```

## Step 5: 確認

```bash
curl https://func-aiagent-mcp-prod-jpe.azurewebsites.net/runtime/webhooks/mcp/sse
```

