#!/usr/bin/env bash
# Runs pulsedata/youtube-ads-scraper and prints the results as JSON.
# Input is the example page https://apify.com/pulsedata/youtube-ads-scraper/examples/youtube-ad-video-ids-and-links
# capped at 20 results. Needs APIFY_TOKEN (https://console.apify.com/settings/integrations).
# run-sync waits up to 300 seconds; for bigger runs use the Node.js or Python example.
set -euo pipefail
curl -sS -X POST \
  "https://api.apify.com/v2/acts/pulsedata~youtube-ads-scraper/run-sync-get-dataset-items?clean=true" \
  -H "Authorization: Bearer $APIFY_TOKEN" \
  -H "Content-Type: application/json" \
  -d @- <<'JSON'
{
  "queries": [
    "duolingo.com"
  ],
  "region": "anywhere",
  "format": "VIDEO",
  "maxAdsPerQuery": 20,
  "includeDetails": true,
  "enrichPreviews": true
}
JSON
