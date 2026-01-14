---
applyTo: ".github/workflows/**/*.{yml,yaml}"
---

# GitHub Actions Guidelines

## サーバーレスデプロイ

```yaml
- name: Deploy Functions
  run: |
    func azure functionapp publish ${{ env.FUNCTION_APP_NAME }}

- name: Deploy Static Web Apps
  uses: Azure/static-web-apps-deploy@v1
  with:
    azure_static_web_apps_api_token: ${{ secrets.SWA_TOKEN }}
```

## シークレット

- AZURE_CREDENTIALS
- SWA_DEPLOYMENT_TOKEN

