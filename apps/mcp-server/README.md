# MCP Server

Azure Functions Flex Consumption + MCP Extension

## 起動

```bash
func start
```

## MCPエンドポイント

- SSE: http://localhost:7071/runtime/webhooks/mcp/sse

## テスト

```bash
npx @anthropic-ai/mcp-inspector http://localhost:7071/runtime/webhooks/mcp/sse
```

