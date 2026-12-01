#!/usr/bin/env bash
# Get a user's posts with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user-posts.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-user-posts

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/users/spez/posts" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10'
