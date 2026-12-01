#!/usr/bin/env bash
# Get subreddit posts with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/subreddit-posts.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-subreddit-posts

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/subreddits/python/posts" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'sort=hot' \
  --data-urlencode 'limit=10'
