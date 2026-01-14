// Azure OpenAI Module
param name string
param location string
param tags object

resource oai "Microsoft.CognitiveServices/accounts@2024-10-01" = {
  name: name
  location: location
  tags: tags
  kind: "OpenAI"
  sku: { name: "S0" }
  properties: { customSubDomainName: name }
}

output endpoint string = oai.properties.endpoint
output id string = oai.id

