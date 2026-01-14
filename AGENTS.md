# AGENTS.md - Copilot Agent Mode操作指示

## ミッション

**Azure CAF準拠の完全サーバーレスなAgentic AIアプリを構築し、TDMを10分で納得させる**

## 実装前チェック

- [ ] 対象の `.instructions.md` を読んだ
- [ ] サーバーレス（待機時¥0）を意識
- [ ] DEMO.md のWow Pathに沿っている
- [ ] Guardrails統合を計画

## 実装後チェック

- [ ] `func start` でMCPサーバ起動
- [ ] `swa start` でフロントエンド起動
- [ ] DEMO_MODE=true で動作確認
- [ ] Guardrailsが機能している

## コーディングパターン

### 認証（Managed Identity）

```python
from azure.identity import DefaultAzureCredential
credential = DefaultAzureCredential()
```

### DEMO_MODE

```python
DEMO_MODE = os.environ.get("DEMO_MODE", "false").lower() == "true"
if DEMO_MODE:
    return CACHED_RESPONSE
```

### Guardrails

```python
if not validate_input(user_input):
    return {"error": "Invalid input"}
return sanitize_output(result)
```

## やってはいけないこと

- ハードコードされたシークレット
- 常時起動リソース（App Service等）の使用
- DEMO_MODEなしの実装
- Guardrailsバイパス

## 審査基準

| 基準 | 対応 |
|------|------|
| Why Microsoft | Serverless + Foundry + Guardrails |
| Why Now | MCP GA + Durable Agents |
| 技術統合 | 5領域カバー |
| ACR | 従量課金で最適化 |
