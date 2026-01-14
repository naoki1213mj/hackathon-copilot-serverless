---
applyTo: "**/*cosmos*.{py,cs,ts,bicep}"
---

# Cosmos DB Serverless Guidelines

## Serverless特徴

- RU課金（待機時¥0）
- Vector Search (DiskANN, Float16)
- Hybrid Search (RRF)

## Hybrid Search

```python
results = container.query_items(
    query="""
    SELECT TOP 5 c.*
    FROM c
    WHERE FullTextContains(c.content, @query)
    ORDER BY RANK RRF(
        VectorDistance(c.embedding, @vector),
        FullTextScore(c.content, [@query])
    )
    """
)
```

