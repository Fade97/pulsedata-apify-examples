#!/usr/bin/env bash
# Runs pulsedata/facebook-ad-library-scraper and prints the results as JSON.
# Input is the example page https://apify.com/pulsedata/facebook-ad-library-scraper/examples/nike-facebook-ads-us
# capped at 20 results. Needs APIFY_TOKEN (https://console.apify.com/settings/integrations).
# run-sync waits up to 300 seconds; for bigger runs use the Node.js or Python example.
set -euo pipefail
curl -sS -X POST \
  "https://api.apify.com/v2/acts/pulsedata~facebook-ad-library-scraper/run-sync-get-dataset-items?clean=true" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<'JSON'
{
  "queries": [
    "nike"
  ],
  "country": "US",
  "activeStatus": "active",
  "mediaType": "all",
  "adType": "all",
  "maxAdsPerQuery": 20
}
JSON
