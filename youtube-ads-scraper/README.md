# YouTube Ads Scraper: API and n8n examples

Exports the video ads a brand runs on YouTube, taken from the public Google Ads Transparency Center with the platform fixed to YouTube. You enter a domain, brand name or advertiser ID and get one row per ad with the YouTube video ID and watch URL. It runs on [Apify](https://apify.com/pulsedata/youtube-ads-scraper) and bills per result to your Apify account; the current price is on the Store page.

## What you get

- Advertiser name and ID, creative ID and Transparency Center link
- YouTube video ID and watch URL
- First and last shown, days shown
- Countries the ad was shown in, and EU impression ranges where Google publishes them

## Sample output row

One row from the example below, trimmed to the main fields:

```json
{
  "advertiserName": "Duolingo Inc",
  "advertiserId": "AR01320432650854334465",
  "creativeId": "CR13485903507907149825",
  "url": "https://adstransparency.google.com/advertiser/AR01320432650854334465/creative/CR13485903507907149825?region=anywhere",
  "format": "VIDEO",
  "youtubeVideoId": "frNsBal1d1o",
  "youtubeUrl": "https://www.youtube.com/watch?v=frNsBal1d1o",
  "firstShown": "2026-11-13T20:09:56.247Z",
  "lastShown": "2026-11-26T09:07:40.538Z",
  "daysShown": 14,
  "regionsShownIn": "IE, GB, US, AU, NZ, CA"
}
```

## Call it from code

All three examples use the input of the Store example page [youtube-ad-video-ids-and-links](https://apify.com/pulsedata/youtube-ads-scraper/examples/youtube-ad-video-ids-and-links) (the YouTube video ads that point to `duolingo.com`), capped at 20 results so a test run costs a few cents. Get your API token in [Apify Console](https://console.apify.com/settings/integrations) and export it as `APIFY_TOKEN`.

| File | Run it with |
| --- | --- |
| [curl.sh](curl.sh) | `bash curl.sh` |
| [node.mjs](node.mjs) | `npm install apify-client`, then `node node.mjs` |
| [python.py](python.py) | `pip install 'apify-client>=3'`, then `python python.py` |

`curl.sh` uses the `run-sync-get-dataset-items` endpoint, which waits up to 300 seconds. The Node.js and Python clients wait as long as the run takes and stop it at $1.

## n8n: new ads to Slack every week

[n8n-weekly-new-ads-to-slack.json](n8n-weekly-new-ads-to-slack.json) runs the actor every Monday at 07:00 and posts the new YouTube ads to a Slack channel. It uses only built-in n8n nodes (HTTP Request, Code, Slack), so no community node is needed.

1. In n8n, open **Workflows**, click **Import from File** and pick the JSON.
2. Create a **Header Auth** credential named `Apify API token` with name `Authorization` and value `Bearer <your token>`, and select it on the three HTTP Request nodes.
3. Connect your Slack credential on **Post to Slack**.
4. In **Settings**, change `actorInput` to the competitors you want to watch, `slackChannel` to your channel and `maxCostUsd` to the most one run may cost.
5. Click **Test workflow** once, then activate it.

This actor has no monitor mode. Every run returns and charges all ads that match, and the Code node keeps those first shown in the last `newerThanDays` days (7 by default). If you want a run that charges only new ads, point the workflow at the [Google Ads Transparency Center Scraper](https://apify.com/pulsedata/google-ads-transparency-scraper) with `platform: "YOUTUBE"` and `onlyNewAds: true`.

The run starts with the Apify API's 60-second wait. Longer runs go through a Wait and Check run loop, and a failed run stops the workflow with an error that names the run.

## Links

- Store page: https://apify.com/pulsedata/youtube-ads-scraper
- All input fields: https://apify.com/pulsedata/youtube-ads-scraper/input-schema
- Example pages with ready inputs: https://apify.com/pulsedata/youtube-ads-scraper/examples
- Related actors: [google-ads-transparency-scraper](https://apify.com/pulsedata/google-ads-transparency-scraper), [youtube-transcript-scraper](https://apify.com/pulsedata/youtube-transcript-scraper), [youtube-comments-scraper](https://apify.com/pulsedata/youtube-comments-scraper)

PulseData is not affiliated with the platforms these actors read from.
