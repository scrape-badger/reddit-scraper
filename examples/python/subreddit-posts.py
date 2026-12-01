"""Get subreddit posts with the ScrapeBadger Reddit Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/subreddit-posts.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-subreddit-posts
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

subreddit = "python"

response = requests.get(
    f"https://scrapebadger.com/v1/reddit/subreddits/{subreddit}/posts",
    headers={"X-API-Key": API_KEY},
    params={
        "sort": "hot",
        "limit": 10,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
