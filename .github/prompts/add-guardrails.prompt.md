---
mode: agent
description: Foundry Guardrailsを追加
---

# Add Foundry Guardrails

## 追加するGuardrails

1. **Task Adherence** - Agent Drift防止
2. **Prompt Shields + Spotlighting** - Injection防御
3. **PII Detection** - 個人情報マスキング
4. **Groundedness Detection** - ハルシネーション防止

## 実装

```python
guardrails = {
    "task_adherence": {"enabled": True, "action": "block"},
    "prompt_shields": {"enabled": True, "spotlighting": True},
    "pii_detection": {"enabled": True, "action": "redact"},
    "groundedness": {"enabled": True, "threshold": 0.7}
}
```

## 完了条件

- [ ] 入力検証が機能
- [ ] PIIがマスキングされる
- [ ] ログに検出結果が記録

