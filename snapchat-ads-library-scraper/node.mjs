// Runs pulsedata/snapchat-ads-library-scraper and prints the results.
// Input is the example page https://apify.com/pulsedata/snapchat-ads-library-scraper/examples/snapchat-ads-of-a-brand-in-germany
// capped at 20 results.
// npm install apify-client
// APIFY_TOKEN=... node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const input = {
  "advertiserNames": ["Nike"],
  "countries": ["DE"],
  "maxResults": 20
};

// call() starts the run and waits until it is finished. maxTotalChargeUsd stops the
// run at that cost; log: null keeps the actor log out of your output.
const run = await client.actor('pulsedata/snapchat-ads-library-scraper').call(input, { maxTotalChargeUsd: 1, log: null });
console.log(`Run ${run.id}: ${run.status}, ${run.statusMessage}`);

const { items } = await client.dataset(run.defaultDatasetId).listItems();
console.log(JSON.stringify(items, null, 2));
