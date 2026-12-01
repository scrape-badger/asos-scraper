#!/usr/bin/env bash
# List storefronts with the ScrapeBadger ASOS Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/markets.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/asos/markets

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/asos/markets" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
