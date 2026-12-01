#!/usr/bin/env bash
# Get product details with the ScrapeBadger ASOS Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/product.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/asos/products-product-id

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/asos/products/202389207" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=uk'
