#!/usr/bin/env bash
# Artifact Hub Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~artifact-hub-packages"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Verified security Helm charts (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "kind": "helm",
    "category": "security",
    "onlyVerifiedPublishers": true,
    "maxResults": 200
  }'

# 2. Kubernetes operators by stars (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "kind": "olm",
    "maxResults": 500
  }'

# 3. Observability charts (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "observability"
    ],
    "maxResults": 100
  }'
