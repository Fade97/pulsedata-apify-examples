#!/usr/bin/env bash
# Runs pulsedata/google-ads-transparency-scraper and prints the results as JSON.
# Input is the example page https://apify.com/pulsedata/google-ads-transparency-scraper/examples/competitor-google-ads-by-domain
# capped at 20 results. Needs APIFY_TOKEN (https://console.apify.com/settings/integrations).
# run-sync waits up to 300 seconds; for bigger runs use the Node.js or Python example.
set -euo pipefail
curl -sS -X POST \
  "https://api.apify.com/v2/acts/pulsedata~google-ads-transparency-scraper/run-sync-get-dataset-items?clean=true" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<'JSON'
{
  "queries": [
    "nike.com"
  ],
  "region": "anywhere",
  "format": "ALL",
  "platform": "ALL",
  "maxAdsPerQuery": 20,
  "includeDetails": true,
  "enrichPreviews": true
}
JSON
