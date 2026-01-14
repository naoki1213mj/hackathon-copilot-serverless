---
mode: agent
description: MCPツールを追加
---

# Add MCP Tool

Azure Functions MCP Serverに新しいツールを追加。

## 必須項目

1. ツール名（snake_case）
2. 説明（日本語）
3. パラメータ定義
4. DEMO_MODE対応
5. Guardrails統合

## テンプレート

```python
@app.function_name("ToolName")
@app.mcp_tool_trigger(name="tool_name", description="説明")
@app.mcp_tool_property(name="param", type="string", description="説明")
def tool_name(context: func.McpToolContext) -> str:
    if not validate_input(context.arguments.get("param")):
        return json.dumps({"error": "Invalid input"})
    
    if DEMO_MODE:
        return json.dumps({"demo": True, "result": "デモ"})
    
    result = actual_implementation()
    return json.dumps(sanitize_output(result))
```

