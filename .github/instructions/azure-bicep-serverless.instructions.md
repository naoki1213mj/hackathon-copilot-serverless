---
applyTo: "infra/**/*.bicep"
---

# Azure Bicep Serverless Guidelines

## Flex Consumption

```bicep
resource funcPlan "Microsoft.Web/serverfarms@2023-12-01" = {
  sku: { name: "FC1", tier: "FlexConsumption" }
}
```

## Static Web Apps

```bicep
resource stapp "Microsoft.Web/staticSites@2023-12-01" = {
  sku: { name: "Standard" }
}
```

## Cosmos Serverless

```bicep
capabilities: [{ name: "EnableServerless" }]
```

