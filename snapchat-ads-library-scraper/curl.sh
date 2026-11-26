#!/usr/bin/env bash
# Runs pulsedata/snapchat-ads-library-scraper and prints the results as JSON.
# Input is the example page https://apify.com/pulsedata/snapchat-ads-library-scraper/examples/snapchat-ads-of-a-brand-in-germany
# capped at 20 results. Needs APIFY_TOKEN (https://console.apify.com/settings/integrations).
# run-sync waits up to 300 seconds; for bigger runs use the Node.js or Python example.
set -euo pipefail
curl -sS -X POST \
  "https://api.apify.com/v2/acts/pulsedata~snapchat-ads-library-scraper/run-sync-get-dataset-items?clean=true" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<'JSON'
{
  "advertiserNames": [
    "Nike"
  ],
  "countries": [
    "DE"
  ],
  "maxResults": 20
}
JSON
