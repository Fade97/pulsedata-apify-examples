#!/usr/bin/env bash
# Runs pulsedata/linkedin-ad-library-scraper and prints the results as JSON.
# Input is the example page https://apify.com/pulsedata/linkedin-ad-library-scraper/examples/competitor-linkedin-ads
# capped at 20 results. Needs APIFY_TOKEN (https://console.apify.com/settings/integrations).
# run-sync waits up to 300 seconds; for bigger runs use the Node.js or Python example.
set -euo pipefail
curl -sS -X POST \
  "https://api.apify.com/v2/acts/pulsedata~linkedin-ad-library-scraper/run-sync-get-dataset-items?clean=true" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<'JSON'
{
  "queries": [
    "Salesforce"
  ],
  "matchBy": "advertiser",
  "maxAdsPerQuery": 20,
  "includeDetails": true
}
JSON
