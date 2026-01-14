// Monitoring Module
param name string
param location string
param tags object

resource log "Microsoft.OperationalInsights/workspaces@2023-09-01" = {
  name: "log-${name}"
  location: location
  tags: tags
  properties: { sku: { name: "PerGB2018" }, retentionInDays: 30 }
}

resource appi "Microsoft.Insights/components@2020-02-02" = {
  name: "appi-${name}"
  location: location
  tags: tags
  kind: "web"
  properties: { Application_Type: "web", WorkspaceResourceId: log.id }
}

output logAnalyticsId string = log.id
output appInsightsConnectionString string = appi.properties.ConnectionString

