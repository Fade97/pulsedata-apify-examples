# PulseData Apify actor examples

Code and workflow examples for the [PulseData actors on the Apify Store](https://apify.com/pulsedata). Each actor folder has a curl call, a Node.js and a Python call against the Apify API, an importable n8n workflow and a sample output row. The inputs come from the actors' Store example pages.

All examples were run against the Apify platform before they were added. None of the files contains an API token; you pass your own as `APIFY_TOKEN` or as an n8n credential. The actors bill per result to your Apify account, and the test inputs are capped at 20 results.

## Start here: the two jobs

- **Which ad platforms does a company advertise on?** [Ad Library Checker](https://apify.com/pulsedata/ad-library-checker) takes a list of domains or names and returns one row per company with yes or no, ad count and newest ads on Google, Meta, LinkedIn, Snapchat and Microsoft Bing. $0.01 per company. Ready input: [Check if a company runs ads on Google, Meta and LinkedIn](https://apify.com/pulsedata/ad-library-checker/examples/check-if-a-company-runs-ads-on-google-meta-linkedin). The [Clay recipes](clay/) use it.
- **Get a competitor's new ads every week.** Monitor mode (`onlyNewAds`) on the ad scrapers returns and charges only the ads that are new since the last run. Ready inputs: [new Google ads of a competitor every week](https://apify.com/pulsedata/google-ads-transparency-scraper/examples/new-google-ads-of-a-competitor-weekly) and [new Facebook ads of a competitor](https://apify.com/pulsedata/facebook-ad-library-scraper/examples/track-new-facebook-ads-of-a-competitor). The n8n workflows below post those new ads to Slack.

## Examples in this repository

| Actor | What it returns | n8n workflow |
| --- | --- | --- |
| [Google Ads Transparency Center Scraper](google-ads-transparency-scraper/) | Every ad an advertiser runs on Google Search, YouTube, Shopping, Maps and Play, with dates, countries and EU impressions | New Google ads of competitors to Slack, weekly; check which companies in a Google Sheet run Google Ads |
| [YouTube Ads Scraper](youtube-ads-scraper/) | A brand's YouTube video ads with video ID, watch URL and dates | New YouTube ads of competitors to Slack, weekly |
| [Facebook Ad Library Scraper](facebook-ad-library-scraper/) | Facebook and Instagram ads from the Meta Ad Library with text, media, links and run dates | New Facebook ads of competitors to Slack, weekly |
| [LinkedIn Ads Scraper](linkedin-ad-library-scraper/) | LinkedIn ads with copy, creative, payer, and for EU ads impressions and targeting | New LinkedIn ads of competitors to Slack, weekly |
| [Snapchat Ads Library Scraper](snapchat-ads-library-scraper/) | Snapchat ads shown in the EU and Turkey with creative, landing page, impressions and age targeting | New Snapchat ads of competitors to Slack, weekly |

## Clay

[clay/](clay/) has three copy-paste enrichment columns for Clay's **Run Apify Actor** enrichment: which of five ad libraries a company advertises in, does it run Google Ads, and does it run LinkedIn ads. One row per company, also for companies without ads.

## Quick start

```bash
export APIFY_TOKEN=your_token   # https://console.apify.com/settings/integrations
bash google-ads-transparency-scraper/curl.sh
```

For n8n, import the JSON file from an actor folder and follow the setup note inside the workflow. The workflows use only built-in nodes.

## All PulseData actors by use case

### Competitor ad research

- [Ad Library Checker](https://apify.com/pulsedata/ad-library-checker): one row per company that says whether it runs ads on Google, Meta, LinkedIn, Snapchat and Microsoft, with counts per platform.
- [Google Ads Transparency Center Scraper](https://apify.com/pulsedata/google-ads-transparency-scraper): all Google ads of a competitor by domain, name or advertiser ID.
- [YouTube Ads Scraper](https://apify.com/pulsedata/youtube-ads-scraper): the YouTube video ads a brand runs, with video IDs.
- [Facebook Ad Library Scraper](https://apify.com/pulsedata/facebook-ad-library-scraper): Facebook and Instagram ads from the Meta Ad Library.
- [LinkedIn Ads Scraper](https://apify.com/pulsedata/linkedin-ad-library-scraper): ads from the LinkedIn Ad Library by company, payer or keyword.
- [Snapchat Ads Library Scraper](https://apify.com/pulsedata/snapchat-ads-library-scraper): ads from the Snapchat Ads Gallery for the EU and Turkey.

### YouTube data

- [YouTube Scraper](https://apify.com/pulsedata/youtube-scraper): search results, channels, playlists and video details without the YouTube API.
- [YouTube Channel Videos Scraper](https://apify.com/pulsedata/youtube-channel-videos-scraper): every video, Short and live stream of a channel.
- [YouTube Comments Scraper](https://apify.com/pulsedata/youtube-comments-scraper): all comments and replies of a video.
- [YouTube Transcript Scraper](https://apify.com/pulsedata/youtube-transcript-scraper): transcripts and captions as text, SRT, VTT or JSON.

### App store data

- [App Store & Google Play Scraper](https://apify.com/pulsedata/app-store-google-play-scraper): app details, reviews, search results and charts from both stores.
- [Google Play Reviews Scraper](https://apify.com/pulsedata/google-play-reviews-scraper): all reviews of an Android app with developer replies.

### Jobs

- [Career Page Jobs Scraper](https://apify.com/pulsedata/career-page-jobs-scraper): open jobs from company career pages on Workable, SmartRecruiters, Personio, Recruitee, Teamtailor and other job board systems.

## License

MIT. See [LICENSE](LICENSE).

PulseData is not affiliated with Google, Meta, LinkedIn, Snap or any other platform these actors read from.
