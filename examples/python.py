"""Artifact Hub Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Verified security Helm charts
run = client.actor("Turboextract/artifact-hub-packages").call(run_input={
    "kind": "helm",
    "category": "security",
    "onlyVerifiedPublishers": True,
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("stars"), item.get("publisher"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
