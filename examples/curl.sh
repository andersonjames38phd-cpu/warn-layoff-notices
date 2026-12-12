#!/usr/bin/env bash
# WARN Notices Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~warn-layoff-notices"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Notices affecting 50 or more employees in the last 14 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "noticeWithinDays": 14,
    "minEmployees": 50,
    "maxResults": 200
  }'

# 2. California site closures (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "states": [
      "ca"
    ],
    "closuresOnly": true,
    "noticeWithinDays": 90,
    "maxResults": 200
  }'

# 3. Manufacturing layoffs (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "industries": [
      "manufacturing"
    ],
    "noticeWithinDays": 90,
    "maxResults": 200
  }'
