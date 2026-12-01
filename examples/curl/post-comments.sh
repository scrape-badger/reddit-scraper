#!/usr/bin/env bash
# Get a post's comments with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/post-comments.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-post-comments

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/posts/1obwkbb/comments" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'limit=10'
