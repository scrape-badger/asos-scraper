#!/usr/bin/env bash
# List search filters with the ScrapeBadger ASOS Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/filters.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/asos/filters

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/asos/filters" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=nike trainers' \
  --data-urlencode 'market=uk'
