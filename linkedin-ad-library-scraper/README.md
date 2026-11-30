# LinkedIn Ads Scraper: API and n8n examples

Exports the ads a company runs on LinkedIn from the public [LinkedIn Ad Library](https://www.linkedin.com/ad-library/home). You search by advertiser, company page URL, payer or keyword and get one row per ad. It runs on [Apify](https://apify.com/pulsedata/linkedin-ad-library-scraper) and bills per result to your Apify account; the current price is on the Store page.

## What you get

- Advertiser name, company ID, ad ID and Ad Library link
- Ad type, headline, ad text, image URLs and the company that paid
- Destination URL and run dates where LinkedIn shows them
- For ads under the EU transparency rules: impressions per country and the targeting the advertiser selected

## Sample output row

One row from the example below, trimmed to the main fields:

```json
{
  "advertiserName": "Salesforce",
  "advertiserCompanyId": "3185",
  "adId": "1635103293",
  "url": "https://www.linkedin.com/ad-library/detail/1635103293",
  "adType": "Single Image Ad",
  "headline": "The Ecosystem Advantage: Turn AI Opportunity Into Results",
  "commentary": "Agentforce is live in 100+ PepsiCo contact centers. See how partners turn AI opportunity into results.",
  "paidBy": "GLM Strategies L.L.C."
}
```

## Call it from code

All three examples use the input of the Store example page [competitor-linkedin-ads](https://apify.com/pulsedata/linkedin-ad-library-scraper/examples/competitor-linkedin-ads) (the LinkedIn ads Salesforce runs), capped at 20 results so a test run costs a few cents. Get your API token in [Apify Console](https://console.apify.com/settings/integrations) and export it as `APIFY_TOKEN`.

| File | Run it with |
| --- | --- |
| [curl.sh](curl.sh) | `bash curl.sh` |
| [node.mjs](node.mjs) | `npm install apify-client`, then `node node.mjs` |
| [python.py](python.py) | `pip install 'apify-client>=3'`, then `python python.py` |

`curl.sh` uses the `run-sync-get-dataset-items` endpoint, which waits up to 300 seconds. The Node.js and Python clients wait as long as the run takes and stop it at $1.

## n8n: new ads to Slack every week

[n8n-weekly-new-ads-to-slack.json](n8n-weekly-new-ads-to-slack.json) runs the actor every Monday at 07:00 and posts the new LinkedIn ads to a Slack channel. It uses only built-in n8n nodes (HTTP Request, Code, Slack), so no community node is needed.

1. In n8n, open **Workflows**, click **Import from File** and pick the JSON.
2. Create a **Header Auth** credential named `Apify API token` with name `Authorization` and value `Bearer <your token>`, and select it on the three HTTP Request nodes.
3. Connect your Slack credential on **Post to Slack**.
4. In **Settings**, change `actorInput` to the competitors you want to watch, `slackChannel` to your channel and `maxCostUsd` to the most one run may cost.
5. Click **Test workflow** once, then activate it.

The workflow uses the actor's monitor mode (`onlyNewAds: true`). Each run returns and charges only ads it has not delivered before, so a quiet week costs almost nothing and posts nothing. The first run returns every current ad and fills the history. Use either this n8n schedule or an Apify schedule for the same input, not both, or the two runs can deliver the same ad twice.

The run starts with the Apify API's 60-second wait. Longer runs go through a Wait and Check run loop, and a failed run stops the workflow with an error that names the run.

## Links

- Store page: https://apify.com/pulsedata/linkedin-ad-library-scraper
- All input fields: https://apify.com/pulsedata/linkedin-ad-library-scraper/input-schema
- Weekly new ads of a competitor (`onlyNewAds`): https://apify.com/pulsedata/linkedin-ad-library-scraper, section "Track new LinkedIn ads of a competitor"
- Example pages with ready inputs: https://apify.com/pulsedata/linkedin-ad-library-scraper/examples
- Related actors: [google-ads-transparency-scraper](https://apify.com/pulsedata/google-ads-transparency-scraper), [facebook-ad-library-scraper](https://apify.com/pulsedata/facebook-ad-library-scraper), [snapchat-ads-library-scraper](https://apify.com/pulsedata/snapchat-ads-library-scraper)

PulseData is not affiliated with the platforms these actors read from.
