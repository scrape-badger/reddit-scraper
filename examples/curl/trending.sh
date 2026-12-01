#!/usr/bin/env bash
# Get trending posts with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/trending.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-trending-posts

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/posts/trending" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10'
