---
applyTo: "apps/**/*.py"
---

# Python Agent Guidelines

## 認証

```python
from azure.identity import DefaultAzureCredential
credential = DefaultAzureCredential()
```

## DEMO_MODE

```python
import os
DEMO_MODE = os.environ.get("DEMO_MODE", "false").lower() == "true"
```

## OpenAI Client

```python
from openai import AzureOpenAI

client = AzureOpenAI(
    azure_endpoint=os.environ["AZURE_OPENAI_ENDPOINT"],
    azure_ad_token_provider=get_bearer_token_provider(credential, "https://cognitiveservices.azure.com/.default"),
    api_version="2024-06-01"
)
```

