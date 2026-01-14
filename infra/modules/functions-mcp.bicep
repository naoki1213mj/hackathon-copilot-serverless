// Azure Functions MCP Server Module (Flex Consumption)
param name string
param location string
param tags object
param storageConnectionString string
param appInsightsConnectionString string
param openaiEndpoint string
param searchEndpoint string
param cosmosEndpoint string

resource funcPlan "Microsoft.Web/serverfarms@2023-12-01" = {
  name: "asp-${name}"
  location: location
  tags: tags
  sku: { name: "FC1", tier: "FlexConsumption" }
  kind: "linux"
  properties: { reserved: true }
}

resource func "Microsoft.Web/sites@2023-12-01" = {
  name: name
  location: location
  tags: tags
  kind: "functionapp,linux"
  identity: { type: "SystemAssigned" }
  properties: {
    serverFarmId: funcPlan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: "PYTHON|3.11"
      appSettings: [
        { name: "AzureWebJobsStorage", value: storageConnectionString }
        { name: "FUNCTIONS_EXTENSION_VERSION", value: "~4" }
        { name: "FUNCTIONS_WORKER_RUNTIME", value: "python" }
        { name: "APPLICATIONINSIGHTS_CONNECTION_STRING", value: appInsightsConnectionString }
        { name: "AZURE_OPENAI_ENDPOINT", value: openaiEndpoint }
        { name: "AZURE_SEARCH_ENDPOINT", value: searchEndpoint }
        { name: "COSMOS_ENDPOINT", value: cosmosEndpoint }
        { name: "DEMO_MODE", value: "false" }
      ]
    }
  }
}

output hostname string = func.properties.defaultHostName
output principalId string = func.identity.principalId
output mcpEndpoint string = "https://${func.properties.defaultHostName}/runtime/webhooks/mcp/sse"

