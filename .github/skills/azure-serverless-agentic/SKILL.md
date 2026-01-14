# Azure Serverless Agentic AI Skill

## 概要

完全サーバーレスなAgentic AIアプリ構築スキル。

## パターン

### 1. MCP Server on Functions Flex

```python
@app.mcp_tool_trigger(name="tool", description="説明")
def tool(context: func.McpToolContext) -> str:
    return json.dumps(result)
```

### 2. Durable Agent Orchestration

```python
def orchestrator(context: df.DurableOrchestrationContext):
    results = yield context.task_all([
        context.call_activity("Tool", t) for t in tools
    ])
    return results
```

### 3. Static Web Apps + Built-in Auth

```json
{
  "auth": { "identityProviders": { "azureActiveDirectory": {} } }
}
```

### 4. Cosmos Serverless Hybrid Search

```sql
SELECT * FROM c
WHERE FullTextContains(c.content, @query)
ORDER BY RANK RRF(VectorDistance(...), FullTextScore(...))
```

## コスト最適化

| サービス | 待機時 | 課金単位 |
|----------|--------|----------|
| Functions Flex | ¥0 | 実行時間 |
| Static Web Apps | ¥0 | 帯域幅 |
| Cosmos Serverless | ¥0 | RU消費 |
| APIM Consumption | ¥0 | API呼出 |

