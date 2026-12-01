#!/usr/bin/env bash
# Get posts linking to a domain with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/domain-posts.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-domain-posts

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/domains/github.com/posts" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10'
