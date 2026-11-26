"""Runs pulsedata/snapchat-ads-library-scraper and prints the results.

Input is the example page https://apify.com/pulsedata/snapchat-ads-library-scraper/examples/snapchat-ads-of-a-brand-in-germany
capped at 20 results.

    pip install 'apify-client>=3'
    APIFY_TOKEN=... python python.py
"""
import json
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run_input = {
    "advertiserNames": ["Nike"],
    "countries": ["DE"],
    "maxResults": 20
}

# call() starts the run and waits until it is finished. max_total_charge_usd stops
# the run at that cost; logger=None keeps the actor log out of your output.
run = client.actor("pulsedata/snapchat-ads-library-scraper").call(run_input=run_input, max_total_charge_usd=1, logger=None)
print(f"Run {run.id}: {run.status}, {run.status_message}")

items = client.dataset(run.default_dataset_id).list_items().items
print(json.dumps(items, indent=2, ensure_ascii=False))
