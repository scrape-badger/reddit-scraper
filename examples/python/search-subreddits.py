"""Search subreddits with the ScrapeBadger Reddit Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-subreddits.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/search-subreddits
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/reddit/search/subreddits",
    headers={"X-API-Key": API_KEY},
    params={
        "q": "programming",
        "limit": 10,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
