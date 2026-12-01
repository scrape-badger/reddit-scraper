// Get a post's comments with the ScrapeBadger Reddit Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/post-comments.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/reddit/get-post-comments

const postId = '1obwkbb';
const params = new URLSearchParams({
  limit: '10',
});

const response = await fetch(`https://scrapebadger.com/v1/reddit/posts/${encodeURIComponent(postId)}/comments?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
