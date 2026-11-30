# Clay: check if your leads run ads on Google, Meta, LinkedIn, Snapchat or Microsoft

Three copy-paste enrichment columns for a Clay table of companies. Each one calls a PulseData actor through Clay's built-in **Run Apify Actor** enrichment and adds whether the company runs ads, the advertiser name and the ad count. Both actors bill per company row to your Apify account; the current prices are on the Store pages linked below.

The inputs below were run against the Apify platform with one company each, the way Clay calls them. The Clay steps follow [Clay's Apify integration docs](https://university.clay.com/docs/apify-integration-overview).

## Setup in Clay

1. Get an API token in [Apify Console](https://console.apify.com/settings/integrations).
2. In your Clay table, click **Add enrichment**, search for **Apify** and pick **Run Apify Actor**.
3. Select your Apify account (add it with the token the first time), then pick the actor.
4. Paste the input JSON from one of the sections below into the input field. Replace `/Domain` or `/Company Name` with your own column: type `/` and pick the column. Leave the column token without quotes, as Clay's integration expects.
5. Turn off auto-update while you test, run the column on 10 rows, check the result, then run the rest.

One Clay row starts one Apify run, so every row pays the actor's start fee plus its per-row fee.

## Column 1: which ad libraries does this company advertise in?

Actor: [Ad Library Checker](https://apify.com/pulsedata/ad-library-checker) (`pulsedata/ad-library-checker`).

```json
{
  "companies": [/Domain],
  "newestAdsPerPlatform": 0
}
```

One input checks five public ad libraries at once: Google Ads Transparency Center, Meta Ad Library, LinkedIn Ad Library, Snapchat Ads Gallery and Microsoft Ads Library. You get one row per company with `runsAds`, the list of platforms with ads, and a count per platform. `newestAdsPerPlatform: 0` keeps the row short (yes/no and counts only). Set it to `3` if you also want the three newest ads per platform. A company page name works as input too, and so does `Name | domain.com`. A domain gives the best Google and Microsoft matches.

Result for `notion.so` (real run, 2026-11-26, shortened):

```json
{
  "company": "notion.so",
  "runsAds": true,
  "platformsWithAds": ["google", "meta", "linkedin", "microsoft"],
  "platformsChecked": ["google", "meta", "linkedin", "snapchat", "microsoft"],
  "platformsFailed": [],
  "google": { "status": "ok", "runsAds": true, "adCount": 13, "advertiserName": "Notion Labs Japan合同会社" },
  "linkedin": { "status": "ok", "runsAds": true, "adCount": 5813, "advertiserName": "Notion" },
  "snapchat": { "status": "ok", "runsAds": false, "adCount": 0 }
}
```

Columns worth mapping: `runsAds`, `platformsWithAds`, `google.adCount`, `linkedin.adCount`, `microsoft.adCount`, `meta.activeAdsFound`, `platformsFailed`. A platform listed in `platformsFailed` could not be checked on that run, so treat its answer as unknown, not as "no ads". Meta is searched by company name, so check `meta.pages` when the name is a common word: in the run above it matched a page called "Notion Press Publishing". TikTok is not covered.

This actor runs with 2 GB of memory, and the start fee is charged per GB, so a run costs the start fee twice plus one fee per company. In Clay every row is its own run, which makes the batch route under **Large lists** much cheaper for long lists.

## Column 2: does this company run Google Ads?

Actor: [Google Ads Transparency Center Scraper](https://apify.com/pulsedata/google-ads-transparency-scraper) (`pulsedata/google-ads-transparency-scraper`).

```json
{
  "resultType": "advertisers",
  "domains": [/Domain],
  "maxAdvertisersPerQuery": 1
}
```

The actor looks up the advertiser accounts behind the ads that point to the domain in the Google Ads Transparency Center and returns the account with the most of them. A domain without ads still returns a row with `runsGoogleAds: false`, so every Clay row gets an answer. Domains work better than company names, because brands often advertise through a parent company or a regional entity. Set `maxAdvertisersPerQuery` to `3` if you want to see those other accounts too; that returns up to 3 rows per company and costs up to 3 times as much.

Result for `hellofresh.com` (real run, 2026-11-26):

```json
{
  "query": "hellofresh.com",
  "runsGoogleAds": true,
  "advertiserId": "AR00930880903813529601",
  "advertiserName": "Grocery Delivery E-Services USA Inc.",
  "advertiserCountry": "US",
  "advertiserVerified": true,
  "adCountLow": 1000,
  "adCountHigh": 2000,
  "adsPointingToDomain": 89,
  "advertiserUrl": "https://adstransparency.google.com/advertiser/AR00930880903813529601?region=anywhere"
}
```

Columns worth mapping: `runsGoogleAds`, `advertiserName`, `adCountLow`, `adCountHigh`, `advertiserUrl`. `adCountLow` and `adCountHigh` are Google's approximate range for the whole advertiser account. To limit the check to one country, add `"region": "US"` (or another ISO code).

## Column 3: does this company run LinkedIn ads?

Actor: [LinkedIn Ad Library Scraper](https://apify.com/pulsedata/linkedin-ad-library-scraper) (`pulsedata/linkedin-ad-library-scraper`).

```json
{
  "resultType": "advertisers",
  "queries": [/Company Name]
}
```

The actor reads one LinkedIn Ad Library search page for the company and returns one row, also when the company runs no ads. A LinkedIn company page URL works as input too. Add `"countryCode": "de"` to count only ads shown in one country.

Result for `HubSpot` (real run, 2026-11-26, shortened):

```json
{
  "query": "HubSpot",
  "runsLinkedInAds": true,
  "adCount": 2799,
  "topAdvertiser": "HubSpot",
  "advertisersOnFirstPage": [
    { "name": "HubSpot", "adsOnFirstPage": 11 },
    { "name": "Avidly HubSpot Solutions", "adsOnFirstPage": 6 }
  ],
  "formatsOnFirstPage": { "SPONSORED_STATUS_UPDATE": 20, "SPONSORED_VIDEO": 2, "SPONSORED_UPDATE_EVENT": 2 }
}
```

Columns worth mapping: `runsLinkedInAds`, `adCount`, `topAdvertiser`. LinkedIn matches advertiser names loosely, so partner agencies can appear next to the company. `advertisersOnFirstPage` shows who they are, and `topAdvertiser` is the name with the most ads on the first page.

## Large lists

For thousands of companies, one run with all domains is cheaper than one run per row, because the start fee is paid once. Export the domain column, run the actor once with all of them (`"companies": [...]` for Ad Library Checker, `"domains": [...]` for the Google actor) from Apify Console or the [n8n workflow](../google-ads-transparency-scraper/n8n-check-companies-run-google-ads-sheets.json), and import the result back into Clay with **Import data from Apify Actor**.

## Links

- [Ad Library Checker on the Apify Store](https://apify.com/pulsedata/ad-library-checker)
- [Example page: check if a company runs ads on Google, Meta and LinkedIn](https://apify.com/pulsedata/ad-library-checker/examples/check-if-a-company-runs-ads-on-google-meta-linkedin)
- [Example page: check which companies run Google Ads](https://apify.com/pulsedata/google-ads-transparency-scraper/examples/check-which-companies-run-google-ads)
- [Example page: check which competitors run LinkedIn ads](https://apify.com/pulsedata/linkedin-ad-library-scraper/examples/check-which-competitors-run-linkedin-ads)

PulseData is not affiliated with Clay, Google, Meta, LinkedIn, Snap or Microsoft.
