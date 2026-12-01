#!/usr/bin/env bash
# Search ASOS products with the ScrapeBadger ASOS Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/asos/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/asos/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=nike trainers' \
  --data-urlencode 'market=uk' \
  --data-urlencode 'limit=12'
