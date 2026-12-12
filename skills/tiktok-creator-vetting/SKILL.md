---
name: tiktok-creator-vetting
description: Vet TikTok creators before paying for sponsorships or UGC—auditing recent view consistency, median vs. outlier views, comment authenticity, audience fit, and drafting tailored outreach messages. Use for influencer marketing due diligence and creator sourcing.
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

## Workflow: TikTok Creator Due Diligence & Outreach

### Step 1: Creator Handles or Niche Discovery
Confirm whether the user provided specific TikTok handles (`@handle`) to audit or wants you to discover 5–10 mid-tier creators in a specific niche keyword first.

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find APIs to search TikTok videos/creators by keyword, fetch creator profile metrics, list a creator's latest 15–20 videos with view/like/comment/share counts, and sample video comments.
- `user_query`: Exact, unmodified latest user message (only in `/discover`).

### Step 3: Upfront USD Quote & Confirmation
Estimate total calls (profile + recent videos + comment sample per creator, typically `$0.003–$0.02` per creator) and ask for user confirmation before executing.

### Step 4: Execute & Score Sponsorship Risk
Run `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent requests). For each creator, compute:
1. **Median Views on Last 10 Non-Pinned Videos** (never judge a creator by follower count or 1 old pinned viral video!).
2. **Engagement Integrity**: Like-to-view ratio, comment-to-view ratio, and whether sampled comments show real buyer curiosity vs. generic bot emojis.
3. **Sponsored Post Drop-Off**: Compare views on #ad/sponsored posts against organic posts.

### Step 5: Deliverable & Personalized Outreach
1. Export `tiktok-creator-audit.csv` (`handle`, `followers`, `median_recent_views`, `engagement_rate`, `comment_quality`, `verdict_tier`, `estimated_fair_cpm_offer`, `profile_url`).
2. For creators rated **Approve / Strong Fit**, write a 3-sentence personalized outreach DM/email referencing a specific recent video hook they posted.
3. Report exact call counts and USD cost from `meta.execution_cost`.
