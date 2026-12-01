#!/usr/bin/env bash
# Get a user profile with the ScrapeBadger Reddit Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-user

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/reddit/users/spez" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
