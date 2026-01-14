# ASSUMPTIONS.md - 前提条件

## 環境前提

- Azure サブスクリプション（Contributor以上）
- Azure OpenAI アクセス承認済み
- GitHub Copilot Enterprise（Agent Mode対応）

## 技術前提

- Python 3.11+
- Node.js 22+
- Azure CLI 2.60+
- Azure Functions Core Tools v4.0.7030+
- SWA CLI

## サーバーレス前提

- 待機時コスト: ¥0
- スケール: 0→N自動
- 課金: 従量制（実行時間/RU/API呼出）

## セキュリティ前提

- 認証: Entra ID + Managed Identity
- 認可: RBAC（最小権限）
- 通信: TLS 1.3

