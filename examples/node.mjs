// Artifact Hub Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Kubernetes operators by stars
const run = await client.actor('Turboextract/artifact-hub-packages').call({
    "kind": "olm",
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.name, item.stars, item.publisher);
}
