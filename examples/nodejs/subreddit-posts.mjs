// Get subreddit posts with the ScrapeBadger Reddit Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/subreddit-posts.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-subreddit-posts

const subreddit = 'python';
const params = new URLSearchParams({
  sort: 'hot',
  limit: '10',
});

const response = await fetch(`https://scrapebadger.com/v1/reddit/subreddits/${encodeURIComponent(subreddit)}/posts?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
