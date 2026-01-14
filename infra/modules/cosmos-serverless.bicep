// Cosmos DB Serverless Module
param name string
param location string
param tags object

resource cosmos "Microsoft.DocumentDB/databaseAccounts@2024-05-15" = {
  name: name
  location: location
  tags: tags
  properties: {
    databaseAccountOfferType: "Standard"
    locations: [{ locationName: location, failoverPriority: 0 }]
    capabilities: [
      { name: "EnableServerless" }
      { name: "EnableNoSQLVectorSearch" }
      { name: "EnableNoSQLFullTextSearch" }
    ]
  }
}

output endpoint string = cosmos.properties.documentEndpoint
output id string = cosmos.id

