#!/usr/bin/env bash
# Get a post with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/post.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-post

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/posts/1obwkbb" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
