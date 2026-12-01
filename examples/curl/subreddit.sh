#!/usr/bin/env bash
# Get subreddit info with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/subreddit.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-subreddit

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/subreddits/python" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
