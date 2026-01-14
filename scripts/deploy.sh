#!/bin/bash
# deploy.sh - Azureデプロイ

set -e

PROJECT_NAME=${1:-aiagent}
ENVIRONMENT=${2:-dev}
LOCATION=${3:-japaneast}
LOCATION_SHORT=${4:-jpe}

RESOURCE_GROUP="rg-${PROJECT_NAME}-${ENVIRONMENT}-${LOCATION_SHORT}"

echo "=== Creating Resource Group ==="
az group create -n $RESOURCE_GROUP -l $LOCATION

echo "=== Deploying Infrastructure ==="
az deployment group create \
  -g $RESOURCE_GROUP \
  -f infra/main.bicep \
  -p projectName=$PROJECT_NAME environment=$ENVIRONMENT

echo "=== Deploying MCP Server ==="
cd apps/mcp-server
func azure functionapp publish "func-${PROJECT_NAME}-mcp-${ENVIRONMENT}-${LOCATION_SHORT}"

echo "=== Deploy complete! ==="

