# QUICKSTART.md - 5分クイックスタート

## 1. クローン

```bash
git clone https://github.com/YOUR_USERNAME/hackathon-serverless.git
cd hackathon-serverless
```

## 2. Copilot有効化

```
Cmd/Ctrl + Shift + I → Agent Mode
```

## 3. 生成

```
/scaffold-serverless
```

## 4. 起動

```bash
cd apps/mcp-server && func start
```

## 5. テスト

```bash
npx @anthropic-ai/mcp-inspector http://localhost:7071/runtime/webhooks/mcp/sse
```

## 6. デプロイ

```bash
./scripts/deploy.sh aiagent dev
```

