#!/usr/bin/env bash
# Check stock and prices for several products with the ScrapeBadger ASOS Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/stock-price.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/asos/stock-price

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/asos/stock-price" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'product_ids=202389207,207050600,208072065' \
  --data-urlencode 'market=uk'
