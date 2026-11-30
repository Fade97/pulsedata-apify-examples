# Snapchat Ads Library Scraper: API and n8n examples

Exports ads from the Snapchat Ads Gallery (adsgallery.snap.com), which lists the ads shown in the 27 EU countries and Turkey. You enter advertiser names and countries and get one row per ad. It runs on [Apify](https://apify.com/pulsedata/snapchat-ads-library-scraper) and bills per result to your Apify account; the current price is on the Store page.

## What you get

- Advertiser, profile and brand name, ad ID
- Headline, call to action, landing page, image or video URL
- Status, start date, total impressions and impressions per country
- Targeted age range and ad languages

## Sample output row

One row from the example below, trimmed to the main fields:

```json
{
  "profileName": "Nike",
  "advertiserName": "Nike, Inc.",
  "adId": "e2ba6b19-23a8-4a39-ba29-129052118777",
  "headline": "Nike Black Friday Days",
  "callToAction": "SHOP NOW",
  "landingUrl": "https://www.nike.com/de/w/black-friday-2phlm?cp=15309889520_soc_CRN1SV3LRG7M",
  "status": "ACTIVE",
  "mediaType": "IMAGE",
  "startDate": "2026-11-18T08:00:00.000Z",
  "impressionsTotal": 223789,
  "impressionsByCountry": {
    "DE": 223789
  },
  "targetedMinAge": 18,
  "targetedMaxAge": null,
  "adLanguages": [
    "de"
  ]
}
```

## Call it from code

All three examples use the input of the Store example page [snapchat-ads-of-a-brand-in-germany](https://apify.com/pulsedata/snapchat-ads-library-scraper/examples/snapchat-ads-of-a-brand-in-germany) (the Snapchat ads Nike ran in Germany), capped at 20 results so a test run costs a few cents. Get your API token in [Apify Console](https://console.apify.com/settings/integrations) and export it as `APIFY_TOKEN`.

| File | Run it with |
| --- | --- |
| [curl.sh](curl.sh) | `bash curl.sh` |
| [node.mjs](node.mjs) | `npm install apify-client`, then `node node.mjs` |
| [python.py](python.py) | `pip install 'apify-client>=3'`, then `python python.py` |

`curl.sh` uses the `run-sync-get-dataset-items` endpoint, which waits up to 300 seconds. The Node.js and Python clients wait as long as the run takes and stop it at $1.

## n8n: new ads to Slack every week

[n8n-weekly-new-ads-to-slack.json](n8n-weekly-new-ads-to-slack.json) runs the actor every Monday at 07:00 and posts the new Snapchat ads to a Slack channel. It uses only built-in n8n nodes (HTTP Request, Code, Slack), so no community node is needed.

1. In n8n, open **Workflows**, click **Import from File** and pick the JSON.
2. Create a **Header Auth** credential named `Apify API token` with name `Authorization` and value `Bearer <your token>`, and select it on the three HTTP Request nodes.
3. Connect your Slack credential on **Post to Slack**.
4. In **Settings**, change `actorInput` to the competitors you want to watch, `slackChannel` to your channel and `maxCostUsd` to the most one run may cost.
5. Click **Test workflow** once, then activate it.

The workflow uses the actor's monitor mode (`onlyNewAds: true`). Each run returns and charges only ads it has not delivered before, so a quiet week costs almost nothing and posts nothing. The first run returns every current ad and fills the history. Use either this n8n schedule or an Apify schedule for the same input, not both, or the two runs can deliver the same ad twice.

The run starts with the Apify API's 60-second wait. Longer runs go through a Wait and Check run loop, and a failed run stops the workflow with an error that names the run.

## Links

- Store page: https://apify.com/pulsedata/snapchat-ads-library-scraper
- All input fields: https://apify.com/pulsedata/snapchat-ads-library-scraper/input-schema
- Weekly new ads of a competitor (`onlyNewAds`): https://apify.com/pulsedata/snapchat-ads-library-scraper, section "Monitor a competitor's new Snapchat ads weekly"
- Example pages with ready inputs: https://apify.com/pulsedata/snapchat-ads-library-scraper/examples
- Related actors: [facebook-ad-library-scraper](https://apify.com/pulsedata/facebook-ad-library-scraper), [google-ads-transparency-scraper](https://apify.com/pulsedata/google-ads-transparency-scraper), [linkedin-ad-library-scraper](https://apify.com/pulsedata/linkedin-ad-library-scraper)

PulseData is not affiliated with the platforms these actors read from.
