# WARN Notices Scraper: California and Texas Layoff and Closure Data

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/warn-layoff-notices)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20notice-brightgreen)](#pricing)

**Export WARN Act layoff and closure notices from California and Texas with company, county, employees affected, notice date and layoff date.** California rows add address, industry and layoff or closure type. Filter by headcount, county, industry or company. No API key.

In the 60 days to 12 December, California received 283 notices covering 16,983 employees, 78 of them closures. Texas received 16 notices covering 1,482 employees.

**Try it now →** [apify.com/Turboextract/warn-layoff-notices](https://apify.com/Turboextract/warn-layoff-notices)

---

## Why this exists

- California publishes WARN notices as a spreadsheet and Texas as a dataset, with different fields.
- The California file mixes a cover page, summaries and call center tables with the notices.
- Dates arrive as spreadsheet serial numbers.
- Recruiters and analysts want one clean list, sorted by date and filtered by headcount.

---

## Who this is for

- **Recruiters and staffing agencies** who want to reach talent before a layoff date
- **Outplacement and career services** firms
- **Journalists and analysts** tracking layoffs by company or county
- **Commercial real estate** teams watching site closures
- **Suppliers and credit teams** monitoring customers

---

## What you get

```json
{
  "state": "CA",
  "company": "Chapala Berry Farms, Inc.",
  "employeesAffected": 228,
  "eventType": "Closure Permanent",
  "isClosure": true,
  "noticeDate": "2026-12-02",
  "receivedDate": "2026-12-02",
  "layoffDate": "2027-01-31",
  "county": "Santa Cruz",
  "city": null,
  "address": "854 Freedom Blvd. Watsonville CA 95076",
  "zip": "95076",
  "industry": "Agriculture Forestry Fishing Hunting",
  "naicsSector": "11",
  "workforceArea": null,
  "sourceUrl": "https://edd.ca.gov/en/jobs_and_training/Layoff_Services_WARN/"
}
```

---

## How it works

```mermaid
flowchart LR
    A[States, days and filters] --> B[California EDD WARN report and Texas Workforce Commission data] --> C[Both states in one format] --> D[Newest notices first]
```

---

## Quick start

1. Click **Try for free**.
2. Pick **States** and set **Notice within days**, like 60.
3. Add **Minimum employees affected**, like 100, or **Industries**, like `manufacturing`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~warn-layoff-notices/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"noticeWithinDays":14,"minEmployees":50,"maxResults":200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/warn-layoff-notices").call(run_input={"states":["ca"],"closuresOnly":True})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["company"], row["employeesAffected"], row["layoffDate"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `states` | ca, tx | California and Texas |
| `noticeWithinDays` | 60 | Notices dated in the last N days |
| `minEmployees` | 0 | Skip smaller notices |
| `closuresOnly` | false | Site closures only (California) |
| `counties` | – | County names |
| `industries` | – | Industry words or NAICS sector codes (California) |
| `companies` | – | Words in the company name |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per notice delivered.** 1,000 notices cost $2.

| Option | Cost |
|---|---|
| **WARN Notices Scraper** | **$2 per 1,000 notices** |
| Paid layoff trackers | $100s per month |
| Opening each state report by hand | hours every month |

---

## Common use cases

- **Talent sourcing** before the layoff date
- **Layoff tracking** by industry and county
- **Site closure alerts** for real estate and equipment buyers
- **Customer risk monitoring** by company name
- **Datasets** on US layoffs for research or AI

---

## Tips for best results

- Schedule a run twice a week. California updates its report every Tuesday and Thursday.
- Large employers file one notice per site, so group by `company` to see the total.
- Use `layoffDate` to time outreach. Employers usually give 60 days of notice.

---

## Pairs well with

- [ATS Job Feed](https://apify.com/Turboextract/ats-job-feed): open jobs from company career pages
- [HN Hiring Leads](https://apify.com/Turboextract/hn-hiring-leads): startups hiring right now
- [Startup Funding Leads](https://apify.com/Turboextract/startup-funding-leads): companies that just raised money

---

## FAQ

**Do I need a key?** No. The actor reads the official California EDD report and the Texas Workforce Commission dataset.

**What is a WARN notice?** A notice US employers must usually give 60 days before a mass layoff or plant closure.

**How far back does it go?** California's current report starts on 1 July 2026. Texas goes back to 2022.

**Why do Texas rows have fewer fields?** Texas does not publish the address, industry or closure type.

**Are employee names included?** No. WARN notices list companies and headcounts only.

---

## SEO keywords

WARN notices scraper, WARN Act data, California WARN notices, Texas WARN notices, layoff data API, layoff tracker, mass layoffs list, plant closures list, EDD WARN report, layoffs by company

---

## Support

- Actor page: https://apify.com/Turboextract/warn-layoff-notices
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
