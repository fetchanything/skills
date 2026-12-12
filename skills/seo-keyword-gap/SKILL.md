---
name: seo-keyword-gap
description: Run a Google organic competitor keyword-gap audit comparing a target domain against 2-3 competitor domains to uncover high-intent Top-10 non-branded keywords the target misses, ranked by search volume and CPC. Use when asked for SEO keyword gaps, competitor organic rankings, or content priorities without Ahrefs/Semrush subscriptions.
metadata:
  version: "1.0.0"
---

## Configuration & Zero-Setup Auth

Before making requests in a new shell, load `OPENTOOL_TOKEN` without printing it:

```bash
source ~/.opentool/token.env
export OPENTOOL_TOKEN
```

If `~/.opentool/token.env` or `OPENTOOL_TOKEN` is missing, ask permission to run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (1-click Google sign-in includes **$1.00 free credit**, no card — enough for ~15 full competitor SEO gap audits). Show the printed `https://fetchanything.dev/connect?code=...` link, wait for `~/.opentool/token.env` to be written, then load it.

## Workflow: Competitor Google Keyword-Gap Audit

### Step 1: Confirm Inputs
Ensure you have:
- **Target domain** (e.g., `linear.app` — strip `https://` and trailing slashes when an endpoint expects bare domains)
- **2 to 3 competitor domains** (e.g., `plane.so`, `shortcut.com`)
- **Target market & language** (default to United States / English if unspecified, and state that assumption clearly)

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (always `$0.00`) using proper JSON serialization. Pass `query` asking for domain ranked organic keywords (with search volume, CPC, organic position, and ranking URL for a given country/language) and pass `user_query` with the exact, unmodified user message that triggered this turn (never send `user_query` to `/execute`).

### Step 3: Upfront USD Cost Quote
Select the most cost-effective ranked-keywords API (typically ~$0.02/domain via DataForSEO, ~$0.06–$0.09 total for 3–4 domains). Quote:
- Selected API name and per-call price
- Total calls planned (1 call per domain, e.g., 80–100 ranked keywords each) and estimated USD total
Ask the user to confirm before running metered execution.

### Step 4: Execute & Compute Non-Branded Gaps
Call `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent requests, 90s timeout, JSON-serialized `{"api": "...", "input": {...}}`).
Once all domains return:
1. Normalize keywords to lowercase and filter out pure navigational brand names of the competitors (unless comparison/migration intent like `"competitor alternative"` or `"vs"`).
2. Identify **High-Intent Gaps**: keywords where at least one competitor ranks in positions **1–10** and the target domain either does not appear in the sampled rankings or ranks outside the Top 20.
3. Score and sort gaps by **Commercial Priority** (combining monthly search volume, CPC as a buyer-intent proxy, and multi-competitor overlap where 2+ competitors rank Top 10).

### Step 5: Deliverable & Metered Receipt
1. Write a clean CSV (`seo-keyword-gaps.csv`) with columns: `keyword`, `us_monthly_volume`, `cpc_usd`, `best_competitor`, `competitor_rank`, `competitor_url`, `target_domain_rank`, `intent_category`, `recommended_page_angle`.
2. Present the **Top 15 Quick-Win Keyword Gaps** in a Markdown table and group 3–5 actionable content/landing-page clusters.
3. Report exact call counts and total USD charged from `meta.execution_cost` (if `insufficient_balance` occurs, note top-ups start at $1 with no monthly fee and never expire at `https://fetchanything.dev/account`).
