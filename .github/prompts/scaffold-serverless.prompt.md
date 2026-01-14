---
mode: agent
description: 完全サーバーレスなフルスタックプロジェクトを生成
---

# Serverless Full-Stack Scaffolding

Azure CAF準拠の完全サーバーレスプロジェクトを生成してください。

## 生成するもの

### MCP Server (apps/mcp-server/)
- Azure Functions Flex Consumption
- McpToolTrigger: agentic_search, cosmos_hybrid_search
- Guardrails統合（入力検証、PII除去）
- DEMO_MODE対応

### Durable Agents (apps/durable-agents/)
- Durable Functions Orchestrator
- Entity: 会話状態管理
- Activity: ツール実行
- Human-in-the-Loop対応

### Frontend (apps/web/)
- React + TypeScript + Vite
- Static Web Apps設定
- TanStack Query v5
- Built-in Auth (Entra ID)

### Infrastructure (infra/)
- main.bicep + modules/
- Functions Flex Consumption
- Static Web Apps Standard
- Cosmos DB Serverless
- API Management Consumption

## 完了条件

- [ ] `func start` でMCPサーバ起動
- [ ] `swa start` でフロントエンド起動
- [ ] DEMO_MODE=true で動作確認
- [ ] 待機時コスト¥0

