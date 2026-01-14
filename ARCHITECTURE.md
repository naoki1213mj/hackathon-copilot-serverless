# ARCHITECTURE.md - サーバーレス設計図

## 全体構成（完全サーバーレス）

```mermaid
graph TB
    subgraph Client["Client Layer - 待機時¥0"]
        SWA["Static Web Apps<br/>React + Vite"]
    end

    subgraph Gateway["Gateway Layer - 待機時¥0"]
        APIM["API Management<br/>Consumption Tier"]
    end

    subgraph Compute["Compute Layer - 待機時¥0"]
        MCP["Functions Flex<br/>MCP Server"]
        DUR["Functions Flex<br/>Durable Agents"]
    end

    subgraph AI["AI Layer"]
        FAS["Foundry Agent Service"]
        FG["Foundry Guardrails"]
        OAI["Azure OpenAI"]
    end

    subgraph Data["Data Layer - 待機時¥0"]
        CDB["Cosmos DB Serverless<br/>Vector + Hybrid"]
        SRCH["AI Search"]
    end

    SWA --> APIM
    APIM --> MCP
    APIM --> DUR
    MCP --> OAI
    MCP --> CDB
    MCP --> SRCH
    DUR --> FAS
    FAS --> FG
    FAS --> OAI
```

## CAF命名規則

| サービス | 略称 | 例 |
|----------|------|-----|
| Functions | func | func-aiagent-mcp-prod-jpe |
| Static Web Apps | stapp | stapp-aiagent-prod |
| Cosmos DB | cosmos | cosmos-aiagent-prod-jpe |
| AI Search | srch | srch-aiagent-prod-jpe |
| API Management | apim | apim-aiagent-prod-jpe |

## コスト構造

| 項目 | 待機時 | 実行時 |
|------|--------|--------|
| Functions Flex | ¥0 | 実行時間×メモリ |
| Cosmos Serverless | ¥0 | RU消費 |
| Static Web Apps | ¥0 | 帯域幅 |
| APIM Consumption | ¥0 | API呼出回数 |

## セキュリティ

- **認証**: Entra ID + Managed Identity
- **認可**: RBAC（最小権限）
- **保護**: Foundry Guardrails
- **監視**: Defender for Cloud
