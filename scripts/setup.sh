#!/bin/bash
# setup.sh - ローカル環境セットアップ

set -e

echo "=== Azure CLI Check ==="
az --version

echo "=== Functions Core Tools Check ==="
func --version

echo "=== Node.js Check ==="
node --version

echo "=== Python Check ==="
python --version

echo "=== Installing dependencies ==="
cd apps/mcp-server && pip install -r requirements.txt
cd ../web && npm install

echo "=== Setup complete! ==="

