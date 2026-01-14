---
applyTo: "apps/mcp-server/**/*.{py,cs,ts,js}"
---

# Azure Functions Serverless MCP Guidelines

Flex Consumption プランでサーバーレスMCP Server構築。

## host.json

```json
{
  "version": "2.0",
  "extensionBundle": {
    "id": "Microsoft.Azure.Functions.ExtensionBundle.Preview",
    "version": "[4.*, 5.0.0)"
  },
  "extensions": {
    "mcp": {
      "serverName": "ServerlessAgentTools",
      "serverVersion": "1.0.0"
    }
  }
}
```

## MCP Tool

```python
@app.mcp_tool_trigger(name="agentic_search", description="高精度検索")
@app.mcp_tool_property(name="query", type="string", description="クエリ")
def agentic_search(context: func.McpToolContext) -> str:
    if DEMO_MODE:
        return json.dumps({"demo": True})
    return json.dumps(actual_search(context.arguments.get("query")))
```

## Endpoints

- SSE: `https://{func}.azurewebsites.net/runtime/webhooks/mcp/sse`

