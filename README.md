# Artifact Hub Scraper: Helm Charts, Kubernetes Operators and Stars

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/artifact-hub-packages)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20package-brightgreen)](#pricing)

**Export Helm charts, Kubernetes operators, policies and plugins from Artifact Hub, with stars, category, latest and app version, version count, first release, publisher, verified and official flags, production users, security report, license, keywords and links.** Map the cloud native ecosystem. No API key.

In one test, `postgres` matched 559 packages. The top Helm chart, Bitnami's `postgresql`, had 432 stars and 449 versions since 2022.

**Try it now →** [apify.com/Turboextract/artifact-hub-packages](https://apify.com/Turboextract/artifact-hub-packages)

---

## Why this exists

- Artifact Hub shows stars and versions one package page at a time.
- Publisher, security summary and production users are spread across pages.
- There is no export button for a kind, category or search.
- Cloud native vendors need competitor charts and publisher lists in one sheet.

---

## Who this is for

- **DevOps and platform vendors** tracking their charts against rivals
- **Cloud native startups** finding partners and competitors
- **Sales teams** at Kubernetes companies finding active publishers
- **Security teams** checking signed charts and vulnerability summaries
- **Analysts and researchers** mapping the CNCF ecosystem

---

## What you get

```json
{
  "name": "postgresql",
  "kind": "Helm chart",
  "url": "https://artifacthub.io/packages/helm/bitnami/postgresql",
  "description": "PostgreSQL (Postgres) is an open source object-relational database...",
  "stars": 432,
  "category": "Database",
  "latestVersion": "18.12.28",
  "appVersion": "18.7.0",
  "lastUpdated": "2026-11-26",
  "firstReleased": "2022-06-03",
  "versionCount": 449,
  "publisher": "Bitnami",
  "verifiedPublisher": true,
  "signed": true,
  "productionUsers": 10,
  "securityCritical": 0,
  "securityHigh": 1,
  "homeUrl": "https://bitnami.com",
  "query": "postgres"
}
```

The sample is shortened. Rows also include license, repository, official and CNCF flags, operator flag, subscriptions, container image count, source link, keywords and maintainer count.

---

## How it works

```mermaid
flowchart LR
    A[Search, kind, category] --> B[Artifact Hub search]
    B --> C[Packages with stars and publisher]
    C --> D[Package details: versions, links]
    D --> E[Package rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add a **Search**, like `ingress` or `observability`.
3. Pick a **Kind**, like Helm charts or OLM operators, and an optional **Category**.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~artifact-hub-packages/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"kind": "helm", "category": "security", "onlyVerifiedPublishers": true, "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/artifact-hub-packages").call(run_input={"kind": "olm", "maxResults": 500})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["stars"], row["publisher"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | – | Words to search packages |
| `kind` | helm | Helm charts, operators, policies, plugins, images |
| `category` | any | Database, security, monitoring, AI and more |
| `sort` | stars | Stars, relevance or recently updated |
| `organizations` | – | Only these publishers |
| `onlyVerifiedPublishers` | false | Verified publishers only |
| `onlyOfficial` | false | Official packages only |
| `minStars` | 0 | Minimum stars |
| `includeDetails` | true | Versions, links, keywords, subscriptions |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per package delivered.** 1,000 packages cost $0.50.

| Option | 1,000 packages |
|---|---|
| **Artifact Hub Scraper** | **$0.50** |
| Copying from Artifact Hub by hand | hours |
| Market research reports on cloud native | $1,000+ |

---

## Common use cases

- **Competitor tracking**: stars and release pace of rival charts
- **Partner and lead lists**: verified publishers in your category
- **Security reviews**: signed charts and critical vulnerability counts
- **Ecosystem maps**: every operator or policy in a category
- **Datasets**: cloud native packages for research or AI

---

## Tips for best results

- Leave **Search** empty and pick a **Category** to list the top packages in it.
- Set **Kind** to Any to search Helm charts, operators and plugins together.
- Use **Publishers** with names like `bitnami`, `grafana` or `prometheus-community`.
- Turn off details for big exports to go faster.

---

## Pairs well with

- [Docker Hub Scraper](https://apify.com/Turboextract/docker-hub-images): container images with pulls and stars
- [Terraform Registry Scraper](https://apify.com/Turboextract/terraform-registry): providers and modules with downloads
- [GitHub Trending Repos](https://apify.com/Turboextract/github-trending-repos): trending repositories

---

## FAQ

**Do I need a key?** No. The actor uses Artifact Hub's public API.

**What is Artifact Hub?** The CNCF's directory of Kubernetes packages: Helm charts, operators, policies and plugins.

**What are production users?** Organizations that told Artifact Hub they run the package in production.

**How fresh is the data?** Live. Artifact Hub indexes repositories every few minutes.

**Is it legal?** Yes. The data is public and the actor uses the documented API.

---

## SEO keywords

Artifact Hub scraper, Artifact Hub API, Helm chart list, Kubernetes operators export, Helm charts dataset, CNCF packages, Helm chart stars, cloud native market map

---

## Support

- Actor page: https://apify.com/Turboextract/artifact-hub-packages
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
