"""Runs pulsedata/google-ads-transparency-scraper and prints the results.

Input is the example page https://apify.com/pulsedata/google-ads-transparency-scraper/examples/competitor-google-ads-by-domain
capped at 20 results.

    pip install 'apify-client>=3'
    APIFY_TOKEN=... python python.py
"""
import json
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

run_input = {
    "queries": ["nike.com"],
    "region": "anywhere",
    "format": "ALL",
    "platform": "ALL",
    "maxAdsPerQuery": 20,
    "includeDetails": True,
    "enrichPreviews": True
}

# call() starts the run and waits until it is finished. max_total_charge_usd stops
# the run at that cost; logger=None keeps the actor log out of your output.
run = client.actor("pulsedata/google-ads-transparency-scraper").call(run_input=run_input, max_total_charge_usd=1, logger=None)
print(f"Run {run.id}: {run.status}, {run.status_message}")

items = client.dataset(run.default_dataset_id).list_items().items
print(json.dumps(items, indent=2, ensure_ascii=False))
