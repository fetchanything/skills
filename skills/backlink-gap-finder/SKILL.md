---
name: backlink-gap-finder
description: Find high-authority referring domains that link to two or more competitor websites while not linking to your target domain, prioritized for SEO link-building and listicle outreach. Use for backlink gap analysis and PR/listicle placement research.
metadata:
  version: "1.0.0"
---

## Configuration & Zero-Setup Auth

Load `OPENTOOL_TOKEN` without printing it:

```bash
source ~/.opentool/token.env
export OPENTOOL_TOKEN
```

If missing, ask permission to run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (1-click Google sign-in includes **$1.00 free credit**, no card). Display `https://fetchanything.dev/connect?code=...` and wait for `~/.opentool/token.env`.

## Workflow: Multi-Competitor Backlink Intersect & Outreach List

### Step 1: Confirm Target & Competitor Domains
Collect the user's bare domain (e.g., `fetchanything.dev`) and 2–3 direct competitor domains.

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find backlink / referring-domains / domain-intersection APIs (such as DataForSEO backlinks / referring domains) returning linking domain authority/rank, dofollow status, source URL, and anchor text.
- `user_query`: Exact, unmodified latest user message (only in `/discover`).

### Step 3: Upfront USD Quote & Confirmation
Estimate total calls and USD cost (typically `~$0.08–$0.15` across 3–4 domains) and wait for explicit user confirmation before executing.

### Step 4: Execute & Filter Linkable Intersects
Call `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent requests, 90s timeout).
1. Intersect referring domains across the domains: keep sites linking to **2+ competitors** (highest affinity) and **0 times to the target domain**.
2. Filter out junk scraper farms, domain parking directories, and social profile homepages; prioritize **resource pages, "best X tools" listicles, GitHub awesome lists, comparison posts, and partner directories**.

### Step 5: Deliverable & Pitch Angles
1. Export `backlink-gap-targets.csv` (`referring_domain`, `authority_rank`, `competitors_linked_count`, `competitors_linked`, `sample_linking_page_url`, `anchor_text`, `dofollow`, `link_page_type`).
2. Highlight the **Top 15 Easiest Inclusion Targets** (especially open directories, GitHub lists, and active comparison articles) with a short inclusion pitch.
3. Report exact call counts and USD cost from `meta.execution_cost`.
