---
name: reddit-buyer-radar
description: Scan Reddit for high-intent buyer threads where users are actively asking for tool recommendations, looking for alternatives, or complaining about competitor pricing, pull full comment context, and draft transparent, non-spammy replies. Use for Reddit social selling, demand prospecting, and pain-point rescue.
metadata:
  version: "1.0.0"
---

## Configuration & Zero-Setup Auth

Load `OPENTOOL_TOKEN` without printing it:

```bash
source ~/.opentool/token.env
export OPENTOOL_TOKEN
```

If missing, ask permission to run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (1-click Google sign-in includes **$1.00 free credit** — enough for **1,000 Reddit/social API calls** at `$0.001/call`). Show the `https://fetchanything.dev/connect?code=...` link and wait for `~/.opentool/token.env`.

## Workflow: Reddit High-Intent Buyer Radar

### Step 1: Build High-Signal Search Queries
From the user's product, category, and top 2–4 expensive incumbents, construct 3–5 high-intent search queries targeting active buying friction:
- Competitor pain: `"[Competitor] too expensive"`, `"[Competitor] alternative"`, `"cancel [Competitor]"`
- Solution seeking: `"best tool for [job to be done]"`, `"how do you automate [pain point]"`

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find APIs to (1) search recent Reddit posts filtered by time/recency (past 7–30 days) and (2) fetch full post details and comment trees for selected Reddit thread URLs/IDs.
- `user_query`: Exact, unmodified latest user message (send `user_query` only in `/discover`).

### Step 3: Quote Pennies & Confirm
Estimate calls (e.g., 4 Reddit searches + 4–6 comment-tree pulls at `~$0.001/call` = **`~$0.008–$0.010 USD`** total). Present the quote and obtain user confirmation before calling `/v1/capabilities/execute`.

### Step 4: Execute, Filter Noise & Read Full Threads
1. Run the Reddit search calls via `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent).
2. Discard locked/archived posts, self-promotional spam threads, or off-topic mentions. Pick the **top 5–10 open, active buyer threads** sorted by buying intent, recency, and Google/comment visibility.
3. Fetch full post body and top existing comments for those finalists so you never suggest something already answered identically in the thread.

### Step 5: Deliverable & Authentic Reply Drafts
1. Save `reddit-buyer-targets.csv` (`subreddit`, `posted_date`, `title`, `url`, `upvotes`, `comment_count`, `op_exact_pain`, `already_recommended_in_comments`).
2. For the top 5 threads, draft concise, genuinely helpful replies that:
   - Answer the OP's exact technical/business question first with concrete numbers or steps.
   - Explicitly disclose affiliation (*"Disclosure: I built X..."*) so the account is never flagged for astroturfing.
   - Avoid pushy marketing jargon.
3. Report exact call counts and total USD billed from `meta.execution_cost`.
