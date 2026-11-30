# Google Ads Transparency Center Scraper: API and n8n examples

Exports the ads any advertiser runs on Google Search, YouTube, Shopping, Maps, Google Play and display, from the public [Google Ads Transparency Center](https://adstransparency.google.com/). You enter a domain, brand name, advertiser ID or Transparency Center URL and get one row per ad. It runs on [Apify](https://apify.com/pulsedata/google-ads-transparency-scraper) and bills per result to your Apify account; the current price is on the Store page.

## What you get

- Advertiser name and ID, creative ID and Transparency Center link
- Format (text, image, video), first and last shown, days shown
- Headline, description and display URL for text ads where Google's preview contains the text
- YouTube video ID and watch URL for video ads
- Countries the ad was shown in, and EU impression ranges per platform under the Digital Services Act

## Sample output row

One row from the example below, trimmed to the main fields:

```json
{
  "advertiserName": "Nike Retail BV",
  "advertiserId": "AR18378488041124659201",
  "creativeId": "CR12589854797454114817",
  "url": "https://adstransparency.google.com/advertiser/AR18378488041124659201/creative/CR12589854797454114817?region=anywhere",
  "format": "TEXT",
  "firstShown": "2025-10-24T11:07:38.880Z",
  "lastShown": "2026-11-26T11:22:25.722Z",
  "daysShown": 399,
  "headline": "Nike Black Friday Days trwają",
  "description": "Akcja trwa. Wykonaj swój ruch podczas Nike Black Friday Days. Przeglądaj do 1 grudnia.",
  "displayUrl": "nike.com",
  "landingDomain": "nike.com",
  "regionsShownIn": "IS, CZ, BE, HR, DK, GR, SK, FR, AT, PL, DE, NO, NL, ES, IT, SE, IE",
  "euTotals": {
    "impressionsLow": 300000,
    "impressionsHigh": 350000,
    "firstShown": "2025-10-24",
    "lastShown": "2026-11-26"
  },
  "variationsCount": 4
}
```

## Call it from code

All three examples use the input of the Store example page [competitor-google-ads-by-domain](https://apify.com/pulsedata/google-ads-transparency-scraper/examples/competitor-google-ads-by-domain) (every ad that points to `nike.com`), capped at 20 results so a test run costs a few cents. Get your API token in [Apify Console](https://console.apify.com/settings/integrations) and export it as `APIFY_TOKEN`.

| File | Run it with |
| --- | --- |
| [curl.sh](curl.sh) | `bash curl.sh` |
| [node.mjs](node.mjs) | `npm install apify-client`, then `node node.mjs` |
| [python.py](python.py) | `pip install 'apify-client>=3'`, then `python python.py` |

`curl.sh` uses the `run-sync-get-dataset-items` endpoint, which waits up to 300 seconds. The Node.js and Python clients wait as long as the run takes and stop it at $1.

## n8n: new ads to Slack every week

[n8n-weekly-new-ads-to-slack.json](n8n-weekly-new-ads-to-slack.json) runs the actor every Monday at 07:00 and posts the new Google ads to a Slack channel. It uses only built-in n8n nodes (HTTP Request, Code, Slack), so no community node is needed.

1. In n8n, open **Workflows**, click **Import from File** and pick the JSON.
2. Create a **Header Auth** credential named `Apify API token` with name `Authorization` and value `Bearer <your token>`, and select it on the three HTTP Request nodes.
3. Connect your Slack credential on **Post to Slack**.
4. In **Settings**, change `actorInput` to the competitors you want to watch, `slackChannel` to your channel and `maxCostUsd` to the most one run may cost.
5. Click **Test workflow** once, then activate it.

The workflow uses the actor's monitor mode (`onlyNewAds: true`). Each run returns and charges only ads it has not delivered before, so a quiet week costs almost nothing and posts nothing. The first run returns every current ad and fills the history. Use either this n8n schedule or an Apify schedule for the same input, not both, or the two runs can deliver the same ad twice.

The run starts with the Apify API's 60-second wait. Longer runs go through a Wait and Check run loop, and a failed run stops the workflow with an error that names the run.

## n8n: check which companies in a Google Sheet run Google Ads

[n8n-check-companies-run-google-ads-sheets.json](n8n-check-companies-run-google-ads-sheets.json) reads a `domain` column from Google Sheets, runs the actor once for all domains in advertiser summary mode (`resultType: advertisers`) and writes one row per domain back to the sheet: `runsGoogleAds`, `advertiserName`, `advertiserId`, `adCountLow`, `adCountHigh`, `accounts` and `checkedAt`. A domain without ads gets `runsGoogleAds: false`.

1. Import the JSON as above and create the same `Apify API token` credential on the three HTTP Request nodes.
2. Connect Google Sheets on **Read domains** and **Write results** and pick your sheet. It needs a header row with a `domain` column.
3. In **Settings**, set `maxAccountsPerDomain` (default 3), `maxCostUsd` and `region`.
4. Click **Test workflow**. The monthly trigger re-checks the list on the 1st of every month if you activate the workflow.

The workflow strips `https://`, `www.` and paths from the domain column and removes duplicates before the run, so each domain is charged once. The actor bills one summary row per advertiser account it finds, at most `maxAccountsPerDomain` per domain. The same check as a Clay enrichment column is in [clay/](../clay/).

## Links

- Store page: https://apify.com/pulsedata/google-ads-transparency-scraper
- All input fields: https://apify.com/pulsedata/google-ads-transparency-scraper/input-schema
- Weekly new ads of a competitor, ready task for the n8n workflow: https://apify.com/pulsedata/google-ads-transparency-scraper/examples/new-google-ads-of-a-competitor-weekly
- Example pages with ready inputs: https://apify.com/pulsedata/google-ads-transparency-scraper/examples
- Related actors: [youtube-ads-scraper](https://apify.com/pulsedata/youtube-ads-scraper), [facebook-ad-library-scraper](https://apify.com/pulsedata/facebook-ad-library-scraper), [linkedin-ad-library-scraper](https://apify.com/pulsedata/linkedin-ad-library-scraper)

PulseData is not affiliated with the platforms these actors read from.
