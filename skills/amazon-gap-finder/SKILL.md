---
name: amazon-gap-finder
description: Audit competitor Amazon ASINs to uncover high-volume keyword gaps and recurring 1-3 star buyer defect complaints. Use for Amazon product research, listing SEO optimization, and physical product differentiation without expensive monthly seller subscriptions.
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

## Workflow: Amazon ASIN Keyword & Defect Gap Audit

### Step 1: Identify Rival ASINs or Category Seed Terms
If the user gave 2–4 competitor ASINs (e.g., `B0...`), use them directly; if they gave only a product niche (e.g., `"insulated stainless steel water bottle"`), plan 1 Amazon product search call first to pick the top 3 non-sponsored bestselling ASINs. Default marketplace: Amazon US (`amazon.com`).

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find APIs for (1) Amazon product search / ASIN details, (2) Amazon ASIN ranked keywords or search volume lookup, and (3) Amazon product customer reviews filtered by star rating (1–3 stars).
- `user_query`: Exact, unmodified latest user message (only in `/discover`).

### Step 3: Upfront USD Quote & Confirmation
Estimate total calls across ASIN lookups, keyword rankings, and 1–3 star review pages (typically `~$0.05–$0.12` total). Quote the USD total and wait for user confirmation.

### Step 4: Execute & Cross-Analyze Keywords + Defects
Call `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent requests, 90s wait).
1. **Keyword Gaps**: Surface high-volume search terms where rival ASINs rank on Page 1 while the user's ASIN (if provided) is absent or buried.
2. **1–3 Star Defect Taxonomy**: Tally the exact physical, packaging, sizing, durability, or instruction complaints cited repeatedly by verified buyers.

### Step 5: Deliverable & Listing Spec
1. Export `amazon-asin-gaps.csv` (`type`, `asin`, `keyword_or_defect_theme`, `volume_or_frequency`, `evidence_quote_or_rank`, `source_url`).
2. Recommend concrete **Title + 5 Bullet-Point Upgrades** that inject the missing high-intent keywords while directly addressing the #1 rival defect complaint.
3. Report exact call counts and USD cost from `meta.execution_cost`.
