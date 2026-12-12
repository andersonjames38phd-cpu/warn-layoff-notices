// WARN Notices Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// California site closures
const run = await client.actor('Turboextract/warn-layoff-notices').call({
    "states": [
        "ca"
    ],
    "closuresOnly": true,
    "noticeWithinDays": 90,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.company, item.employeesAffected, item.layoffDate);
}
