// =============================================================================
// Azure Serverless Agentic AI - Enterprise Infrastructure (CAF Compliant)
// 完全サーバーレス構成: 待機時コスト¥0を実現
// =============================================================================

targetScope = 'resourceGroup'

// -----------------------------------------------------------------------------
// Parameters
// -----------------------------------------------------------------------------

@description('Project/Workload name')
param projectName string = 'aiagent'

@description('Environment')
@allowed(['dev', 'stg', 'prod'])
param environment string = 'dev'

@description('Azure region')
param location string = resourceGroup().location

@description('Azure region short code (CAF)')
param locationShort string = 'jpe'

@description('Azure OpenAI model')
param openaiModel string = 'gpt-4o'

// -----------------------------------------------------------------------------
// Variables (CAF Naming Convention)
// -----------------------------------------------------------------------------

var resourcePrefix = '${projectName}-${environment}-${locationShort}'
var resourcePrefixClean = replace(replace(resourcePrefix, '-', ''), '_', '')

var tags = {
  workload: projectName
  environment: environment
  architecture: 'serverless'
  costCenter: 'CC-HACKATHON'
  owner: 'team-ai@contoso.com'
  dataClassification: environment == 'prod' ? 'confidential' : 'internal'
  createdBy: 'bicep'
}

// -----------------------------------------------------------------------------
// Monitoring (Serverless Observability)
// -----------------------------------------------------------------------------

resource logAnalytics 'Microsoft.OperationalInsights/workspaces@2023-09-01' = {
  name: 'log-${resourcePrefix}'
  location: location
  tags: tags
  properties: {
    sku: { name: 'PerGB2018' }
    retentionInDays: environment == 'prod' ? 90 : 30
  }
}

resource appInsights 'Microsoft.Insights/components@2020-02-02' = {
  name: 'appi-${resourcePrefix}'
  location: location
  tags: tags
  kind: 'web'
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logAnalytics.id
  }
}

// -----------------------------------------------------------------------------
// Key Vault
// -----------------------------------------------------------------------------

resource keyVault 'Microsoft.KeyVault/vaults@2023-07-01' = {
  name: 'kv-${resourcePrefix}'
  location: location
  tags: tags
  properties: {
    sku: { family: 'A', name: 'standard' }
    tenantId: subscription().tenantId
    enableRbacAuthorization: true
    enableSoftDelete: true
  }
}

// -----------------------------------------------------------------------------
// Azure OpenAI
// -----------------------------------------------------------------------------

resource openai 'Microsoft.CognitiveServices/accounts@2024-10-01' = {
  name: 'oai-${resourcePrefix}'
  location: location
  tags: tags
  kind: 'OpenAI'
  sku: { name: 'S0' }
  properties: {
    customSubDomainName: 'oai-${resourcePrefix}'
    publicNetworkAccess: 'Enabled'
    disableLocalAuth: environment == 'prod'
  }
}

resource gpt4oDeployment 'Microsoft.CognitiveServices/accounts/deployments@2024-10-01' = {
  parent: openai
  name: openaiModel
  sku: { name: 'Standard', capacity: environment == 'prod' ? 100 : 30 }
  properties: {
    model: { format: 'OpenAI', name: openaiModel, version: '2024-08-06' }
    raiPolicyName: 'Microsoft.Default'
  }
}

resource embeddingDeployment 'Microsoft.CognitiveServices/accounts/deployments@2024-10-01' = {
  parent: openai
  name: 'text-embedding-3-large'
  sku: { name: 'Standard', capacity: 120 }
  properties: {
    model: { format: 'OpenAI', name: 'text-embedding-3-large', version: '1' }
  }
  dependsOn: [gpt4oDeployment]
}

// -----------------------------------------------------------------------------
// Azure AI Search
// -----------------------------------------------------------------------------

resource search 'Microsoft.Search/searchServices@2024-06-01-preview' = {
  name: 'srch-${resourcePrefix}'
  location: location
  tags: tags
  sku: { name: environment == 'prod' ? 'standard' : 'basic' }
  properties: {
    replicaCount: 1
    partitionCount: 1
    semanticSearch: 'free'
    authOptions: { aadOrApiKey: { aadAuthFailureMode: 'http401WithBearerChallenge' } }
  }
}

// -----------------------------------------------------------------------------
// Azure Cosmos DB - Serverless (待機時コスト¥0)
// -----------------------------------------------------------------------------

resource cosmosAccount 'Microsoft.DocumentDB/databaseAccounts@2024-05-15' = {
  name: 'cosmos-${resourcePrefix}'
  location: location
  tags: tags
  kind: 'GlobalDocumentDB'
  properties: {
    databaseAccountOfferType: 'Standard'
    consistencyPolicy: { defaultConsistencyLevel: 'Session' }
    locations: [{ locationName: location, failoverPriority: 0 }]
    capabilities: [
      { name: 'EnableServerless' }
      { name: 'EnableNoSQLVectorSearch' }
      { name: 'EnableNoSQLFullTextSearch' }
    ]
    disableLocalAuth: environment == 'prod'
  }
}

resource cosmosDatabase 'Microsoft.DocumentDB/databaseAccounts/sqlDatabases@2024-05-15' = {
  parent: cosmosAccount
  name: 'main'
  properties: { resource: { id: 'main' } }
}

resource knowledgeContainer 'Microsoft.DocumentDB/databaseAccounts/sqlDatabases/sqlContainers@2024-05-15' = {
  parent: cosmosDatabase
  name: 'knowledge'
  properties: {
    resource: {
      id: 'knowledge'
      partitionKey: { paths: ['/category'], kind: 'Hash' }
      vectorEmbeddingPolicy: {
        vectorEmbeddings: [{
          path: '/embedding'
          dataType: 'float16'
          dimensions: 1536
          distanceFunction: 'cosine'
        }]
      }
      fullTextPolicy: {
        defaultLanguage: 'ja-JP'
        fullTextPaths: [{ path: '/content', language: 'ja-JP' }]
      }
      indexingPolicy: {
        automatic: true
        indexingMode: 'consistent'
        vectorIndexes: [{ path: '/embedding', type: 'diskANN' }]
        fullTextIndexes: [{ path: '/content' }]
      }
    }
  }
}

resource conversationsContainer 'Microsoft.DocumentDB/databaseAccounts/sqlDatabases/sqlContainers@2024-05-15' = {
  parent: cosmosDatabase
  name: 'conversations'
  properties: {
    resource: {
      id: 'conversations'
      partitionKey: { paths: ['/thread_id'], kind: 'Hash' }
      defaultTtl: 604800
    }
  }
}

resource durableEntitiesContainer 'Microsoft.DocumentDB/databaseAccounts/sqlDatabases/sqlContainers@2024-05-15' = {
  parent: cosmosDatabase
  name: 'durable-entities'
  properties: {
    resource: {
      id: 'durable-entities'
      partitionKey: { paths: ['/partitionKey'], kind: 'Hash' }
    }
  }
}

// -----------------------------------------------------------------------------
// Storage Account (Functions用)
// -----------------------------------------------------------------------------

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: 'st${resourcePrefixClean}'
  location: location
  tags: tags
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
  properties: {
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
  }
}

// -----------------------------------------------------------------------------
// Azure Functions - Flex Consumption (MCP Server) - 待機時コスト¥0
// -----------------------------------------------------------------------------

resource mcpFunctionPlan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'asp-${resourcePrefix}-mcp'
  location: location
  tags: tags
  sku: { name: 'FC1', tier: 'FlexConsumption' }
  kind: 'linux'
  properties: { reserved: true }
}

resource mcpFunctionApp 'Microsoft.Web/sites@2023-12-01' = {
  name: 'func-${projectName}-mcp-${environment}-${locationShort}'
  location: location
  tags: tags
  kind: 'functionapp,linux'
  identity: { type: 'SystemAssigned' }
  properties: {
    serverFarmId: mcpFunctionPlan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'PYTHON|3.11'
      appSettings: [
        { name: 'AzureWebJobsStorage', value: 'DefaultEndpointsProtocol=https;AccountName=${storageAccount.name};EndpointSuffix=${environment().suffixes.storage};AccountKey=${storageAccount.listKeys().keys[0].value}' }
        { name: 'FUNCTIONS_EXTENSION_VERSION', value: '~4' }
        { name: 'FUNCTIONS_WORKER_RUNTIME', value: 'python' }
        { name: 'APPLICATIONINSIGHTS_CONNECTION_STRING', value: appInsights.properties.ConnectionString }
        { name: 'AZURE_OPENAI_ENDPOINT', value: openai.properties.endpoint }
        { name: 'AZURE_OPENAI_DEPLOYMENT', value: openaiModel }
        { name: 'AZURE_SEARCH_ENDPOINT', value: 'https://${search.name}.search.windows.net' }
        { name: 'COSMOS_ENDPOINT', value: cosmosAccount.properties.documentEndpoint }
        { name: 'COSMOS_DATABASE', value: 'main' }
        { name: 'DEMO_MODE', value: 'false' }
      ]
    }
  }
}

// -----------------------------------------------------------------------------
// Azure Functions - Flex Consumption (Durable Agents) - 待機時コスト¥0
// -----------------------------------------------------------------------------

resource durableFunctionPlan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'asp-${resourcePrefix}-durable'
  location: location
  tags: tags
  sku: { name: 'FC1', tier: 'FlexConsumption' }
  kind: 'linux'
  properties: { reserved: true }
}

resource durableFunctionApp 'Microsoft.Web/sites@2023-12-01' = {
  name: 'func-${projectName}-durable-${environment}-${locationShort}'
  location: location
  tags: tags
  kind: 'functionapp,linux'
  identity: { type: 'SystemAssigned' }
  properties: {
    serverFarmId: durableFunctionPlan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'PYTHON|3.11'
      appSettings: [
        { name: 'AzureWebJobsStorage', value: 'DefaultEndpointsProtocol=https;AccountName=${storageAccount.name};EndpointSuffix=${environment().suffixes.storage};AccountKey=${storageAccount.listKeys().keys[0].value}' }
        { name: 'FUNCTIONS_EXTENSION_VERSION', value: '~4' }
        { name: 'FUNCTIONS_WORKER_RUNTIME', value: 'python' }
        { name: 'APPLICATIONINSIGHTS_CONNECTION_STRING', value: appInsights.properties.ConnectionString }
        { name: 'AZURE_OPENAI_ENDPOINT', value: openai.properties.endpoint }
        { name: 'COSMOS_ENDPOINT', value: cosmosAccount.properties.documentEndpoint }
        { name: 'DEMO_MODE', value: 'false' }
      ]
    }
  }
}

// -----------------------------------------------------------------------------
// Azure Static Web Apps (Frontend) - 待機時コスト¥0 (Free tier)
// -----------------------------------------------------------------------------

resource staticWebApp 'Microsoft.Web/staticSites@2023-12-01' = {
  name: 'stapp-${projectName}-${environment}'
  location: 'eastasia'
  tags: tags
  sku: { name: environment == 'prod' ? 'Standard' : 'Free', tier: environment == 'prod' ? 'Standard' : 'Free' }
  properties: {}
}

// -----------------------------------------------------------------------------
// API Management - Consumption (Gateway) - 待機時コスト¥0
// -----------------------------------------------------------------------------

resource apim 'Microsoft.ApiManagement/service@2023-09-01-preview' = if (environment == 'prod') {
  name: 'apim-${resourcePrefix}'
  location: location
  tags: tags
  sku: { name: 'Consumption', capacity: 0 }
  properties: {
    publisherEmail: 'admin@contoso.com'
    publisherName: 'Contoso AI'
  }
}

// -----------------------------------------------------------------------------
// Event Grid Topic (Event-Driven)
// -----------------------------------------------------------------------------

resource eventGridTopic 'Microsoft.EventGrid/topics@2024-06-01-preview' = {
  name: 'evgt-${resourcePrefix}'
  location: location
  tags: tags
  properties: {
    inputSchema: 'CloudEventSchemaV1_0'
    publicNetworkAccess: 'Enabled'
  }
}

// -----------------------------------------------------------------------------
// RBAC Assignments
// -----------------------------------------------------------------------------

// MCP Functions → OpenAI (Cognitive Services OpenAI User)
resource rbacMcpOpenAI 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(openai.id, mcpFunctionApp.id, '5e0bd9bd-7b93-4f28-af87-19fc36ad61bd')
  scope: openai
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '5e0bd9bd-7b93-4f28-af87-19fc36ad61bd')
    principalId: mcpFunctionApp.identity.principalId
    principalType: 'ServicePrincipal'
  }
}

// MCP Functions → Search (Search Index Data Reader)
resource rbacMcpSearch 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(search.id, mcpFunctionApp.id, '1407120a-92aa-4202-b7e9-c0e197c71c8f')
  scope: search
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '1407120a-92aa-4202-b7e9-c0e197c71c8f')
    principalId: mcpFunctionApp.identity.principalId
    principalType: 'ServicePrincipal'
  }
}

// MCP Functions → Cosmos DB (Built-in Data Contributor)
resource rbacMcpCosmos 'Microsoft.DocumentDB/databaseAccounts/sqlRoleAssignments@2024-05-15' = {
  parent: cosmosAccount
  name: guid(cosmosAccount.id, mcpFunctionApp.id, '00000000-0000-0000-0000-000000000002')
  properties: {
    roleDefinitionId: '${cosmosAccount.id}/sqlRoleDefinitions/00000000-0000-0000-0000-000000000002'
    principalId: mcpFunctionApp.identity.principalId
    scope: cosmosAccount.id
  }
}

// Durable Functions → OpenAI
resource rbacDurableOpenAI 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(openai.id, durableFunctionApp.id, '5e0bd9bd-7b93-4f28-af87-19fc36ad61bd')
  scope: openai
  properties: {
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '5e0bd9bd-7b93-4f28-af87-19fc36ad61bd')
    principalId: durableFunctionApp.identity.principalId
    principalType: 'ServicePrincipal'
  }
}

// Durable Functions → Cosmos DB
resource rbacDurableCosmos 'Microsoft.DocumentDB/databaseAccounts/sqlRoleAssignments@2024-05-15' = {
  parent: cosmosAccount
  name: guid(cosmosAccount.id, durableFunctionApp.id, '00000000-0000-0000-0000-000000000002')
  properties: {
    roleDefinitionId: '${cosmosAccount.id}/sqlRoleDefinitions/00000000-0000-0000-0000-000000000002'
    principalId: durableFunctionApp.identity.principalId
    scope: cosmosAccount.id
  }
}

// -----------------------------------------------------------------------------
// Outputs
// -----------------------------------------------------------------------------

output resourceGroupName string = resourceGroup().name
output openaiEndpoint string = openai.properties.endpoint
output openaiDeployment string = openaiModel
output searchEndpoint string = 'https://${search.name}.search.windows.net'
output cosmosEndpoint string = cosmosAccount.properties.documentEndpoint
output mcpServerUrl string = 'https://${mcpFunctionApp.properties.defaultHostName}'
output mcpEndpoint string = 'https://${mcpFunctionApp.properties.defaultHostName}/runtime/webhooks/mcp/sse'
output durableFunctionUrl string = 'https://${durableFunctionApp.properties.defaultHostName}'
output staticWebAppUrl string = 'https://${staticWebApp.properties.defaultHostname}'
output eventGridTopicEndpoint string = eventGridTopic.properties.endpoint
output appInsightsConnectionString string = appInsights.properties.ConnectionString
output keyVaultUri string = keyVault.properties.vaultUri
