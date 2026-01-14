// Static Web Apps Module
param name string
param location string = "eastasia"
param tags object
param sku string = "Free"

resource stapp "Microsoft.Web/staticSites@2023-12-01" = {
  name: name
  location: location
  tags: tags
  sku: { name: sku, tier: sku }
}

output hostname string = stapp.properties.defaultHostname
output id string = stapp.id

