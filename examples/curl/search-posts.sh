#!/usr/bin/env bash
# Search Reddit posts with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-posts.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/search-posts

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/search/posts" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'q=web scraping' \
  --data-urlencode 'limit=10'
