// AI Search Module
param name string
param location string
param tags object

resource srch "Microsoft.Search/searchServices@2024-06-01-preview" = {
  name: name
  location: location
  tags: tags
  sku: { name: "basic" }
  properties: { replicaCount: 1, semanticSearch: "free" }
}

output endpoint string = "https://${srch.name}.search.windows.net"
output id string = srch.id

