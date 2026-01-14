# Azure Serverless Agentic AI Hackathon 2025 - Enterprise Configuration

> **Mission**: Azure CAF準拠の**完全サーバーレス**なAgentic AIアプリを構築し、TDMが10分で意思決定できる「Why Microsoft, Why Now」デモを実現する

---

## 🏛️ Azure Cloud Adoption Framework (CAF) 準拠

### 命名規則

```
{resource-type}-{workload}-{environment}[-{region}][-{instance}]

サーバーレス構成例:
├── rg-aiagent-prod-jpe              # リソースグループ
├── oai-aiagent-prod-jpe             # Azure OpenAI
├── srch-aiagent-prod-jpe            # Azure AI Search
├── cosmos-aiagent-prod-jpe          # Cosmos DB (Serverless)
├── func-aiagent-mcp-prod-jpe        # Azure Functions MCP Server
├── func-aiagent-durable-prod-jpe    # Azure Functions Durable (Agent)
├── stapp-aiagent-prod               # Static Web Apps (Frontend)
├── evgd-aiagent-prod-jpe            # Event Grid Domain
├── logic-aiagent-mcp-prod-jpe       # Logic Apps MCP Server
├── apim-aiagent-prod-jpe            # API Management (Consumption)
├── kv-aiagent-prod-jpe              # Key Vault
└── appi-aiagent-prod-jpe            # Application Insights
```

### CAF標準リソース略称

| サービス | 略称 | サーバーレスティア |
|----------|------|-------------------|
| Azure Functions | func | Flex Consumption |
| Static Web Apps | stapp | Standard |
| Container Apps | ca | Serverless (0→N) |
| Cosmos DB | cosmos | Serverless |
| API Management | apim | Consumption |
| Logic Apps | logic | Standard (Serverless) |
| Event Grid | evgd | - |
| Service Bus | sb | Standard |

### 必須タグ

```bicep
var tags = {
  workload: 'aiagent'
  environment: 'prod'
  costCenter: 'CC-12345'
  owner: 'team-ai@contoso.com'
  architecture: 'serverless'          // サーバーレス識別
  dataClassification: 'confidential'
}
```

---

## 🎯 審査基準への対応

| 基準 | 対応方法 | 技術要素 |
|------|----------|----------|
| **Why Microsoft** | 完全サーバーレスAI基盤 | Functions MCP + Durable + Static Web Apps |
| **Why Now** | Agentic AIのサーバーレス化 | Flex Consumption + Serverless GPU |
| **技術統合** | 5領域カバー | AI App + Data + Infra + Security + GitHub |
| **ACRインパクト** | 従量課金で最適化 | Pay-per-use全サービス |

---

## 🏗️ 完全サーバーレスアーキテクチャ（2025年最新）

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                     Client Layer (Serverless Frontend)                       │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure Static Web Apps (stapp-aiagent-prod)                          │    │
│  │ ├─ React + TypeScript + Vite                                        │    │
│  │ ├─ Global CDN Distribution                                          │    │
│  │ ├─ Built-in Auth (Entra ID / GitHub)                               │    │
│  │ ├─ Preview Environments (PR連動)                                    │    │
│  │ └─ Managed Functions API (組込み)                                   │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
┌──────────────────────────────────▼──────────────────────────────────────────┐
│                    Gateway Layer (Serverless API Gateway)                    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure API Management - Consumption Tier (apim-aiagent-prod)         │    │
│  │ ├─ MCP Gateway (Streamable HTTP/SSE)                                │    │
│  │ ├─ OAuth 2.0 / Entra ID Authentication                             │    │
│  │ ├─ Rate Limiting / Throttling (per-call billing)                   │    │
│  │ ├─ Request/Response Transformation                                  │    │
│  │ └─ 0コスト待機（リクエスト時のみ課金）                              │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
┌──────────────────────────────────▼──────────────────────────────────────────┐
│                   Compute Layer (Serverless Functions)                       │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure Functions - Flex Consumption (func-aiagent-mcp-prod)          │    │
│  │ ├─ MCP Server (McpToolTrigger)                                      │    │
│  │ │   ├─ agentic_search: AI Search Agentic Retrieval                 │    │
│  │ │   ├─ cosmos_hybrid_search: Vector + Full-Text + RRF              │    │
│  │ │   ├─ get_customer: 顧客情報取得                                   │    │
│  │ │   └─ fabric_query: Fabric Data Agent連携                         │    │
│  │ ├─ 0→1000インスタンス自動スケール                                   │    │
│  │ ├─ 100ms単位課金                                                    │    │
│  │ └─ VNet Integration対応                                             │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure Durable Functions (func-aiagent-durable-prod)                 │    │
│  │ ├─ Microsoft Agent Framework + Durable Task Extension              │    │
│  │ ├─ Orchestrator: マルチエージェント協調                             │    │
│  │ ├─ Entity: 会話状態・セッション管理                                 │    │
│  │ ├─ Activity: ツール実行・外部API呼び出し                           │    │
│  │ ├─ クラッシュ・再起動からの自動回復                                │    │
│  │ ├─ チェックポイント・リプレイ機能                                  │    │
│  │ └─ Human-in-the-Loop対応                                           │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Logic Apps Standard (logic-aiagent-mcp-prod) - Enterprise MCP       │    │
│  │ ├─ 1,400+ Managed Connectors as MCP Tools                          │    │
│  │ │   ├─ SAP, Salesforce, ServiceNow, Dynamics 365                   │    │
│  │ │   ├─ SharePoint, OneDrive, Exchange                              │    │
│  │ │   └─ SQL Server, Oracle, PostgreSQL                              │    │
│  │ ├─ Workflow-as-MCP-Server                                           │    │
│  │ └─ OAuth Identity Passthrough                                       │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure Container Apps - Serverless (ca-aiagent-gpu-prod) [Optional]  │    │
│  │ ├─ Serverless GPU (A100/T4) - 秒単位課金                           │    │
│  │ ├─ Docker Compose for Agents                                        │    │
│  │ ├─ LangGraph / CrewAI / Vercel AI SDK対応                          │    │
│  │ └─ 0→N自動スケール                                                  │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
┌──────────────────────────────────▼──────────────────────────────────────────┐
│                      AI / Agent Layer (Managed AI)                           │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Microsoft Foundry                                                   │    │
│  │ ├─ Foundry Agent Service (Hosted Agents)                           │    │
│  │ ├─ Foundry IQ (Agentic RAG)                                        │    │
│  │ │   ├─ クエリ自動分解・並列実行                                    │    │
│  │ │   ├─ SharePoint / OneLake / Web統合                              │    │
│  │ │   └─ Citations + Grounding Data                                  │    │
│  │ ├─ Foundry Tools Catalog (1,400+ curated tools)                   │    │
│  │ └─ Foundry Control Plane (Observability, Governance)               │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure OpenAI (oai-aiagent-prod) - PTU or Pay-per-Token             │    │
│  │ ├─ GPT-4o (2024-08-06) - マルチモーダル                            │    │
│  │ ├─ GPT-4.1 (2025-04-14) - 長文推論                                 │    │
│  │ ├─ text-embedding-3-large (1536 dim)                               │    │
│  │ └─ o3-deep-research (Deep Research Agent)                         │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Foundry Guardrails (Enterprise Security)                            │    │
│  │ ├─ Task Adherence (Agent Drift Prevention)                         │    │
│  │ ├─ Prompt Shields + Spotlighting                                   │    │
│  │ ├─ PII Detection (Real-time redaction)                            │    │
│  │ ├─ Groundedness Detection                                          │    │
│  │ └─ Protected Material Detection                                    │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
┌──────────────────────────────────▼──────────────────────────────────────────┐
│                     Data Layer (Serverless Data)                             │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure AI Search (srch-aiagent-prod) - Agentic Retrieval            │    │
│  │ ├─ Knowledge Base API (2025-11-01-preview)                         │    │
│  │ ├─ Semantic Ranking + Vector Search + Hybrid                       │    │
│  │ └─ 並列クエリ実行                                                   │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Azure Cosmos DB - Serverless (cosmos-aiagent-prod)                  │    │
│  │ ├─ Vector Search (DiskANN, Float16)                                │    │
│  │ ├─ Full-Text Search (BM25, Fuzzy)                                  │    │
│  │ ├─ Hybrid Search (RRF)                                             │    │
│  │ ├─ MCP Toolkit (Foundry Agent Service統合)                        │    │
│  │ ├─ Agent Thread Storage (会話メモリ)                               │    │
│  │ ├─ Durable Entities Storage (ワークフロー状態)                     │    │
│  │ └─ RU課金（使用量ベース）                                          │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │ Microsoft Fabric (Optional - Enterprise Analytics)                  │    │
│  │ ├─ Fabric Data Agent (NL2SQL, NL2DAX, NL2KQL)                     │    │
│  │ ├─ OneLake (Unified Data Lake)                                    │    │
│  │ ├─ Ontology (Business Context)                                    │    │
│  │ └─ Azure AI Foundry Integration                                   │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
┌──────────────────────────────────▼──────────────────────────────────────────┐
│                   Event-Driven Layer (Serverless Messaging)                  │
│  ┌──────────────────────────────┐  ┌────────────────────────────────────┐   │
│  │ Azure Event Grid            │  │ Azure Service Bus (Standard)       │   │
│  │ ├─ System Topics           │  │ ├─ Agent Message Queue            │   │
│  │ ├─ Custom Topics           │  │ ├─ Dead Letter Queue              │   │
│  │ └─ Event Subscriptions     │  │ └─ Sessions (順序保証)            │   │
│  └──────────────────────────────┘  └────────────────────────────────────┘   │
└──────────────────────────────────┬──────────────────────────────────────────┘
                                   │
┌──────────────────────────────────▼──────────────────────────────────────────┐
│                  Observability & Security Layer (Serverless)                 │
│  ┌──────────────────────────────┐  ┌────────────────────────────────────┐   │
│  │ Azure Monitor               │  │ Microsoft Defender for Cloud       │   │
│  │ ├─ Application Insights    │  │ ├─ AI Security Posture            │   │
│  │ ├─ Log Analytics          │  │ ├─ Runtime Threat Protection      │   │
│  │ ├─ OpenTelemetry          │  │ └─ Serverless Security            │   │
│  │ └─ Distributed Tracing    │  └────────────────────────────────────┘   │
│  └──────────────────────────────┘                                          │
│  ┌──────────────────────────────┐  ┌────────────────────────────────────┐   │
│  │ Key Vault (kv-aiagent-prod) │  │ Microsoft Purview                  │   │
│  │ ├─ Secrets (接続文字列)    │  │ ├─ Data Classification            │   │
│  │ └─ Managed Identity参照    │  │ └─ Compliance Monitoring          │   │
│  └──────────────────────────────┘  └────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 💰 サーバーレスコスト最適化

### 従量課金モデル

| サービス | 課金単位 | 待機時コスト |
|----------|----------|--------------|
| Functions (Flex) | 実行時間(100ms) + メモリ | ¥0 |
| Static Web Apps | 帯域幅 + API呼び出し | ¥0 (Free tier) |
| Cosmos DB (Serverless) | RU消費量 | ¥0 |
| API Management (Consumption) | API呼び出し回数 | ¥0 |
| Event Grid | イベント数 | ¥0 |

### 月額コスト見積もり（開発環境）

```
Azure Functions (Flex):     ¥2,000  (100万回実行想定)
Cosmos DB (Serverless):     ¥3,000  (100万RU想定)
Azure OpenAI:               ¥15,000 (GPT-4o 1M tokens)
AI Search (Basic):          ¥10,000
Static Web Apps:            ¥0      (Free tier)
API Management:             ¥0      (Consumption tier)
────────────────────────────────────────────────────
合計:                       約¥30,000/月
```

---

## 🔐 セキュリティ設計（Zero Trust + Serverless）

### 認証・認可

```yaml
authentication:
  frontend:
    provider: "Static Web Apps Built-in Auth"
    identity_providers: ["Entra ID", "GitHub"]
  
  api_gateway:
    provider: "API Management"
    method: "OAuth 2.0 + JWT Validation"
  
  functions:
    method: "Managed Identity (SystemAssigned)"
    credential: "DefaultAzureCredential"
  
  mcp_server:
    method: "Entra Agent Identity / Function Key"
    transport: "Streamable HTTP (TLS 1.3)"
```

### Foundry Guardrails

```python
guardrails_config = {
    "task_adherence": {
        "enabled": True,
        "action": "block",
        "intervention_points": ["tool_call", "output"]
    },
    "prompt_shields": {
        "enabled": True,
        "spotlighting": True,
        "jailbreak_detection": True
    },
    "pii_detection": {
        "enabled": True,
        "categories": ["email", "phone", "credit_card"],
        "action": "redact"
    },
    "groundedness_detection": {
        "enabled": True,
        "threshold": 0.7
    }
}
```

---

## 🔧 サーバーレス技術スタック（2025年最新）

### Compute (Serverless)

| コンポーネント | サービス | 特徴 |
|----------------|----------|------|
| MCP Server | Azure Functions (Flex Consumption) | 0→1000スケール |
| Durable Agent | Durable Functions | 耐障害性・チェックポイント |
| Frontend | Static Web Apps | Global CDN |
| GPU Workload | Container Apps (Serverless GPU) | 秒単位課金 |
| Enterprise Integration | Logic Apps Standard | 1,400+ Connectors |

### AI/Agent

| コンポーネント | サービス | 状態 |
|----------------|----------|------|
| Agent Framework | Microsoft Agent Framework + Durable Task | Preview |
| Orchestration | Foundry Agent Service | GA |
| RAG | Foundry IQ | Preview |
| Guardrails | Foundry Guardrails | Preview |

### Data (Serverless)

| コンポーネント | サービス | 課金モデル |
|----------------|----------|-----------|
| Vector DB | Cosmos DB Serverless | RU消費 |
| Search | AI Search | レプリカ時間 |
| Analytics | Fabric Data Agent | Capacity Units |

---

## 📐 成果物テンプレート

### 必須ファイル構成

```
hackathon-serverless/
├── .github/
│   ├── copilot-instructions.md      # このファイル
│   ├── instructions/                # 言語別ガイド
│   ├── prompts/                     # スラッシュコマンド
│   ├── agents/                      # カスタムエージェント
│   ├── chatmodes/                   # チャットモード
│   ├── skills/                      # スキル定義
│   └── workflows/                   # GitHub Actions
├── apps/
│   ├── web/                         # Static Web Apps (React)
│   ├── mcp-server/                  # Azure Functions MCP
│   └── durable-agents/              # Durable Functions
├── infra/
│   ├── main.bicep                   # メインテンプレート
│   └── modules/                     # 分割モジュール
├── docs/
│   ├── ASSUMPTIONS.md               # 前提条件
│   └── TODO.md                      # タスク管理
├── AGENTS.md                        # Agent Mode操作指示
├── ARCHITECTURE.md                  # 設計図
├── DEMO.md                          # 10分デモ台本
└── README.md                        # セットアップガイド
```

---

## 🔗 参照リソース

| リソース | URL |
|----------|-----|
| Azure Functions MCP | https://learn.microsoft.com/azure/azure-functions/functions-bindings-mcp |
| Durable Functions | https://learn.microsoft.com/azure/azure-functions/durable/ |
| Static Web Apps | https://learn.microsoft.com/azure/static-web-apps/ |
| Cosmos DB Serverless | https://learn.microsoft.com/azure/cosmos-db/serverless |
| Foundry Agent Service | https://learn.microsoft.com/azure/ai-foundry/agents/ |
| Azure CAF Naming | https://learn.microsoft.com/azure/cloud-adoption-framework/ready/azure-best-practices/resource-naming |
| Serverless on Azure | https://azure.microsoft.com/solutions/serverless |
