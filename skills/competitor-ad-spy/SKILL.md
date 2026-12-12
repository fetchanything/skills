---
name: competitor-ad-spy
description: Pull and analyze a competitor's active and longest-running ads across Meta (Facebook/Instagram), Google Ads Transparency, and TikTok to reverse-engineer profitable hooks, creative formats, and landing page offers. Use for paid acquisition research and ad creative teardown.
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

## Workflow: Cross-Channel Evergreen Ad Teardown

### Step 1: Target Competitors & Channels
Confirm 1–3 competitor brand names, domains, or page handles and target ad channels (default: Meta Ad Library + Google Ads + TikTok Creative/Ads for the US market).

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find APIs to search active/historical competitor ads across Meta Ad Library, Google Ads, and TikTok Ads returning ad copy, start date / run duration, media type, CTA, and destination landing page URLs.
- `user_query`: Exact, unmodified latest user message (only in `/discover`).

### Step 3: Upfront USD Quote & Confirmation
Estimate total calls across competitors and platforms (often `$0.005–$0.03` total) and ask the user for confirmation before executing.

### Step 4: Execute & Rank by "Evergreen Longevity"
Run `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent requests).
- Sort active ads by **days running** (ads kept live for 30–90+ days are the strongest proxy for positive ROAS, whereas 2-day ads may be failed tests).
- Group creatives by:
  1. **Opening Hook / Pain Angle** (cost savings, speed, fear of missing out, social proof, comparison against status quo)
  2. **Format** (founder talking-head UGC, static comparison table, product UI demo, carousel)
  3. **Destination Funnel** (homepage vs. dedicated comparison/calculator/offer landing page)

### Step 5: Deliverable & Testable Ad Briefs
1. Export `competitor-evergreen-ads.csv` (`competitor`, `platform`, `start_date`, `days_active`, `media_format`, `primary_hook_copy`, `cta`, `landing_page_url`, `ad_id_or_link`).
2. Highlight the **Top 5 Longest-Running Competitor Ads** and write **3 ready-to-shoot counter-ad scripts/angles** tailored for the user's product.
3. Report exact call counts and USD cost from `meta.execution_cost`.
