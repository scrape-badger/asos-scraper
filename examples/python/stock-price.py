"""Check stock and prices for several products with the ScrapeBadger ASOS Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/stock-price.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/asos/stock-price
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/asos/stock-price",
    headers={"X-API-Key": API_KEY},
    params={
        "product_ids": "202389207,207050600,208072065",
        "market": "uk",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
