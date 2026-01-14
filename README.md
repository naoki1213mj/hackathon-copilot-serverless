# 🚀 Azure Serverless Agentic AI Hackathon - GitHub Copilot Enterprise Configuration

[![Azure](https://img.shields.io/badge/Azure-0078D4?logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com)
[![Serverless](https://img.shields.io/badge/Architecture-Serverless-green)](https://azure.microsoft.com/solutions/serverless)
[![CAF](https://img.shields.io/badge/Azure%20CAF-Compliant-blue)](https://learn.microsoft.com/azure/cloud-adoption-framework/)
[![GitHub Copilot](https://img.shields.io/badge/GitHub%20Copilot-Enterprise-black?logo=github)](https://github.com/features/copilot)

> **完全サーバーレス**なAgentic AIアプリを構築するための GitHub Copilot Enterprise 設定パック
> 
> 💰 **待機時コスト: ¥0** | 🔐 **Foundry Guardrails統合** | 🏛️ **Azure CAF準拠**

---

## 📋 目次

1. [このパックについて](#-このパックについて)
2. [サーバーレスアーキテクチャ](#-サーバーレスアーキテクチャ)
3. [含まれるもの](#-含まれるもの)
4. [セットアップ手順](#-セットアップ手順)
5. [技術スタック](#-技術スタック2025年最新)
6. [コスト最適化](#-コスト最適化)
7. [Copilotの使い方](#-copilotの使い方)
8. [参考リンク](#-参考リンク)

---

## 🎯 このパックについて

### Why Microsoft（審査基準対応）

| 技術 | Azure サービス | 競合優位性 |
|------|----------------|------------|
| **Serverless MCP** | Azure Functions Flex Consumption | 0→1000スケール, 100ms課金 |
| **Durable Agents** | Durable Functions + Agent Framework | 耐障害性, チェックポイント |
| **Frontend** | Static Web Apps | Global CDN, Built-in Auth |
| **Vector DB** | Cosmos DB Serverless | RU課金, Hybrid Search |
| **Security** | Foundry Guardrails | Task Adherence, Prompt Shields |

### Why Now

- **Azure Functions MCP Extension GA**: サーバーレスでMCP Server運用
- **Durable Task Extension**: エージェントの耐障害性実現
- **Foundry Guardrails Preview**: エンタープライズセキュリティ
- **Cosmos DB Hybrid Search GA**: Vector + Full-Text + RRF

---

## 🏗️ サーバーレスアーキテクチャ

```
┌─────────────────────────────────────────────────────────────┐
│ Client: Static Web Apps (React + Vite)                      │
│ └─ Global CDN, Built-in Auth (Entra ID)                    │
└──────────────────────────┬──────────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────────┐
│ API Gateway: API Management (Consumption) - 待機時¥0       │
│ └─ MCP Gateway, OAuth 2.0, Rate Limiting                   │
└──────────────────────────┬──────────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────────┐
│ Compute: Azure Functions (Flex Consumption) - 待機時¥0     │
│ ├─ MCP Server (McpToolTrigger)                             │
│ │   ├─ agentic_search, cosmos_hybrid_search                │
│ │   └─ Guardrails統合                                      │
│ └─ Durable Agents (Orchestrator + Entity + Activity)       │
│     └─ Microsoft Agent Framework + Durable Task            │
└──────────────────────────┬──────────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────────┐
│ AI: Microsoft Foundry                                       │
│ ├─ Agent Service, IQ (Agentic RAG)                         │
│ ├─ Guardrails (Task Adherence, Prompt Shields, PII)        │
│ └─ Azure OpenAI (GPT-4o, text-embedding-3-large)           │
└──────────────────────────┬──────────────────────────────────┘
                           │
┌──────────────────────────▼──────────────────────────────────┐
│ Data: Cosmos DB Serverless - 待機時¥0                      │
│ ├─ Vector Search (DiskANN, Float16)                        │
│ ├─ Full-Text Search (BM25)                                 │
│ ├─ Hybrid Search (RRF)                                     │
│ └─ Agent Memory (Conversations, Durable Entities)          │
└─────────────────────────────────────────────────────────────┘
```

---

## 📦 含まれるもの

```
hackathon-serverless/
├── .github/
│   ├── copilot-instructions.md      # メイン設定（27KB）
│   ├── instructions/                # 5つの言語別ガイド
│   │   ├── azure-functions-serverless.instructions.md
│   │   ├── durable-functions-agent.instructions.md
│   │   ├── static-web-apps.instructions.md
│   │   ├── cosmos-db-serverless.instructions.md
│   │   └── azure-bicep-serverless.instructions.md
│   ├── prompts/                     # 5つのスラッシュコマンド
│   │   ├── scaffold-serverless.prompt.md
│   │   ├── add-mcp-tool.prompt.md
│   │   ├── add-guardrails.prompt.md
│   │   ├── deploy-serverless.prompt.md
│   │   └── final-check.prompt.md
│   ├── agents/
│   │   └── azure-serverless.agent.md
│   ├── chatmodes/
│   │   └── hackathon-mentor.chatmode.md
│   ├── skills/azure-serverless-agentic/
│   │   └── SKILL.md
│   └── workflows/
│       └── deploy-serverless.yml
├── apps/
│   ├── mcp-server/                  # Azure Functions MCP
│   ├── durable-agents/              # Durable Functions
│   └── web/                         # Static Web Apps
├── infra/
│   ├── main.bicep                   # CAF準拠（9KB）
│   └── modules/                     # 6つのモジュール
├── docs/
│   ├── ASSUMPTIONS.md
│   └── TODO.md
├── AGENTS.md
├── ARCHITECTURE.md
├── DEMO.md
└── README.md
```

---

## 🛠️ セットアップ手順

### 前提条件

```bash
# 確認
az --version        # 2.60+
func --version      # 4.0.7030+
node --version      # 22+
python --version    # 3.11+
```

### Step 1: クローン

```bash
git clone https://github.com/YOUR_USERNAME/hackathon-serverless.git
cd hackathon-serverless
code .
```

### Step 2: Copilot Agent Mode有効化

1. `Cmd/Ctrl + Shift + I` でCopilot Chatを開く
2. 「Agent」アイコンをクリック
3. 確認: `@workspace このリポジトリの設定について教えて`

### Step 3: プロジェクト生成

```
/scaffold-serverless
```

### Step 4: ローカル起動

```bash
# MCP Server
cd apps/mcp-server && func start

# Frontend
cd apps/web && npm run dev
```

---

## 🔧 技術スタック（2025年最新）

### Serverless Compute

| コンポーネント | サービス | 特徴 |
|----------------|----------|------|
| MCP Server | Functions Flex Consumption | 0→1000, 100ms課金 |
| Durable Agent | Durable Functions | 耐障害性, Human-in-Loop |
| Frontend | Static Web Apps | Global CDN, Built-in Auth |
| Enterprise | Logic Apps Standard | 1,400+ Connectors |

### AI/Agent

| コンポーネント | サービス | 状態 |
|----------------|----------|------|
| Agent Framework | Microsoft Agent Framework + Durable Task | Preview |
| Orchestration | Foundry Agent Service | GA |
| RAG | Foundry IQ | Preview |
| Security | Foundry Guardrails | Preview |

### Data (Serverless)

| コンポーネント | サービス | 課金 |
|----------------|----------|------|
| Vector DB | Cosmos DB Serverless | RU消費 |
| Search | AI Search | レプリカ時間 |

---

## 💰 コスト最適化

### 待機時コスト比較

| 構成 | 従来（常時起動） | サーバーレス |
|------|-----------------|--------------|
| Compute | ¥30,000/月 | **¥0** |
| Database | ¥15,000/月 | **¥0** |
| API Gateway | ¥10,000/月 | **¥0** |
| **合計** | ¥55,000/月 | **¥0** |

### 月額見積もり（開発環境）

```
Azure Functions:     ¥2,000  (100万回実行)
Cosmos DB:           ¥3,000  (100万RU)
Azure OpenAI:        ¥15,000 (1M tokens)
AI Search (Basic):   ¥10,000
Static Web Apps:     ¥0      (Free)
────────────────────────────────────────
合計:                約¥30,000/月
```

---

## 💡 Copilotの使い方

### スラッシュコマンド

| コマンド | 説明 |
|----------|------|
| `/scaffold-serverless` | フルスタック生成 |
| `/add-mcp-tool` | MCPツール追加 |
| `/add-guardrails` | セキュリティ追加 |
| `/deploy-serverless` | デプロイ手順 |
| `/final-check` | デモ前チェック |

### インストラクション自動適用

| パターン | 適用ファイル |
|----------|--------------|
| `apps/mcp-server/**` | azure-functions-serverless |
| `apps/durable-agents/**` | durable-functions-agent |
| `apps/web/**` | static-web-apps |
| `**/*cosmos*.*` | cosmos-db-serverless |
| `infra/**/*.bicep` | azure-bicep-serverless |

---

## 🔗 参考リンク

| リソース | URL |
|----------|-----|
| Azure Functions MCP | https://learn.microsoft.com/azure/azure-functions/functions-bindings-mcp |
| Durable Functions | https://learn.microsoft.com/azure/azure-functions/durable/ |
| Static Web Apps | https://learn.microsoft.com/azure/static-web-apps/ |
| Cosmos DB Serverless | https://learn.microsoft.com/azure/cosmos-db/serverless |
| Foundry Guardrails | https://learn.microsoft.com/azure/ai-foundry/guardrails/ |
| Azure CAF Naming | https://learn.microsoft.com/azure/cloud-adoption-framework/ready/azure-best-practices/resource-naming |
| Serverless on Azure | https://azure.microsoft.com/solutions/serverless |

---

## 📜 ライセンス

MIT License

---

**Happy Serverless Hacking! 🎉**
