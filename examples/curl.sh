#!/usr/bin/env bash
# HoroDB API — curl examples.  export HORODB_API_KEY=xxx
set -euo pipefail
BASE="https://horodb.net/v1"
: "${HORODB_API_KEY:?set HORODB_API_KEY first}"
H=(-H "X-API-Key: $HORODB_API_KEY" -H "Accept: application/json")

echo "-- brands (first 5)"
curl -s "${H[@]}" "$BASE/brands?limit=5"

echo "-- one brand"
curl -s "${H[@]}" "$BASE/brands/rolex"

echo "-- collections of a brand"
curl -s "${H[@]}" "$BASE/brands/rolex/collections"

echo "-- model facets (useful to build filters)"
curl -s "${H[@]}" "$BASE/models/facets"

echo "-- movements"
curl -s "${H[@]}" "$BASE/movements?limit=5"

echo "-- health (no key needed)"
curl -s "$BASE/health"
