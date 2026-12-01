#!/usr/bin/env bash
# List popular subreddits with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/popular-subreddits.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-popular-subreddits

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/subreddits/popular" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10'
