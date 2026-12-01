// Search Reddit posts with the ScrapeBadger Reddit Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-posts.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/search-posts

const params = new URLSearchParams({
  q: 'web scraping',
  limit: '10',
});

const response = await fetch(`https://scrapebadger.com/v1/reddit/search/posts?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
