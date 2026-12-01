#!/usr/bin/env bash
# Search subreddits with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-subreddits.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/search-subreddits

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/search/subreddits" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=programming' \
  --data-urlencode 'limit=10'
