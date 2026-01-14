---
applyTo: "apps/durable-agents/**/*.{py,cs,ts}"
---

# Durable Functions Agent Guidelines

耐障害性エージェント構築ガイド。

## Orchestrator

```python
def orchestrator_function(context: df.DurableOrchestrationContext):
    input_data = context.get_input()
    tools = yield context.call_activity("SelectTools", input_data)
    results = yield context.task_all([
        context.call_activity("ExecuteTool", t) for t in tools
    ])
    return yield context.call_activity("Synthesize", results)
```

## Entity（会話状態）

```python
class ConversationEntity:
    def __init__(self):
        self.messages = []
    def add_message(self, msg):
        self.messages.append(msg)
```

## 特徴

- クラッシュからの自動回復
- チェックポイント
- Human-in-the-Loop

