---
name: social-complaint-miner
description: Pull and synthesize the past 30 days of verbatim customer complaints, praise, and competitor-switching reasons for any brand or product across TikTok, Reddit, and YouTube. Use for product positioning, review mining, churn research, and competitive differentiation.
metadata:
  version: "1.0.0"
---

## Configuration & Zero-Setup Auth

Load `OPENTOOL_TOKEN` without printing it:

```bash
source ~/.opentool/token.env
export OPENTOOL_TOKEN
```

If missing, ask permission to run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (1-click Google sign-in includes **$1.00 free credit** — enough for **1,000 TikTok/Reddit/YouTube calls** at `$0.001/call`). Show `https://fetchanything.dev/connect?code=...` and wait for `~/.opentool/token.env`.

## Workflow: 30-Day Cross-Platform Complaint & Churn Miner

### Step 1: Target Brand & Lookback Window
Confirm the brand/product name (plus common misspellings or model names) and time window (default: past 30 days).

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find APIs to search recent posts/videos (with date/recency filtering) and fetch top comments across TikTok, Reddit, and YouTube.
- `user_query`: Exact, unmodified latest user message (only in `/discover`).

### Step 3: Quote Pennies & Confirm
Estimate calls (e.g., 1–2 search calls per platform + 2–4 deep comment pulls = **`~$0.003–$0.015 USD`** total). Quote the exact USD estimate and ask for user confirmation before executing.

### Step 4: Execute & Cluster Verbatim Buyer Friction
Call `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent requests, 90s timeout).
- Separate organic buyer feedback from sponsored affiliate fluff.
- Cluster findings by:
  1. **Post-Purchase Failure Modes** (reliability, pricing surprises, customer support, missing features)
  2. **Pre-Purchase Hesitations** (what stops buyers right before checkout)
  3. **Named Competitor Switches** (which exact rival brand dissatisfied users say they switched to and why)

### Step 5: Deliverable & Messaging Angles
1. Save `social-complaints-30d.csv` (`platform`, `posted_date`, `author`, `engagement_metric`, `sentiment`, `friction_category`, `named_alternative`, `verbatim_quote`, `url`).
2. Deliver a channel-by-channel comparison table and **3 high-converting landing page / ad hooks** built directly from the customer's exact words.
3. Report exact call counts and USD cost from `meta.execution_cost`.
