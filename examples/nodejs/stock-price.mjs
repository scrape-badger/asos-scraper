// Check stock and prices for several products with the ScrapeBadger ASOS Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/stock-price.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/asos/stock-price

const params = new URLSearchParams({
  product_ids: '202389207,207050600,208072065',
  market: 'uk',
});

const response = await fetch(`https://scrapebadger.com/v1/asos/stock-price?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
