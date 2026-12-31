# HoroDB API — examples

HoroDB is a catalog of wristwatch references: brands, collections and references, each with case size,
material, water resistance, crystal, movement and calibre where known. A missing value stays `null`.

- Site: https://horodb.net/
- Docs: https://horodb.net/api-docs
- OpenAPI spec: https://horodb.net/v1/openapi.json (`openapi.json` here is a copy)
- Auth: API key in the `X-API-Key` header — free plan: 1,000 calls/month, no card (https://horodb.net/pricing)

## Files

| File | What it does |
|---|---|
| `examples/curl.sh` | brand list, brand search, reference lookup, facets |
| `examples/node.mjs` | same calls with `fetch` (Node 18+) |
| `examples/python.py` | same calls with the standard library only |
| `openapi.json` | the OpenAPI 3 document served at /v1/openapi.json |

## Quick start

```bash
export HORODB_API_KEY=your_key
curl -s -H "X-API-Key: $HORODB_API_KEY" "https://horodb.net/v1/brands?limit=5"
```

Endpoints are documented at https://horodb.net/api-docs. Unknown values are returned as `null`;
nothing is guessed. Data is under the HoroDB licence.
