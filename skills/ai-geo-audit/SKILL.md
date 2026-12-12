---
name: ai-geo-audit
description: Audit Generative Engine Optimization (GEO) and AI search visibility for a brand across buyer prompts—checking whether AI Overviews and answer engines recommend the brand, which competitors win mentions, and which third-party URLs get cited. Use for AI visibility checks, GEO audits, or ChatGPT/Google AI citation gap analysis.
metadata:
  version: "1.0.0"
---

## Configuration & Zero-Setup Auth

Load `OPENTOOL_TOKEN` in every new shell without printing it:

```bash
source ~/.opentool/token.env
export OPENTOOL_TOKEN
```

If missing, ask permission to run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (1-click Google sign-in credits **$1.00 free balance**, no card). Display the `https://fetchanything.dev/connect?code=...` browser link and wait for `~/.opentool/token.env` to finish writing.

## Workflow: Brand AI Search & GEO Citation Audit

### Step 1: Define Buyer-Intent Prompts
If the user only gave a brand/domain and category (plus optional competitors):
- Draft **5 to 8 commercial buyer prompts** real customers ask AI (e.g., *"best pay-as-you-go SEO API for AI agents"*, *"[Competitor] alternatives without monthly subscription"*, *"top tools for [use case] in 2026"*). Avoid pure branded lookups unless checking brand reputation.

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Search for AI search visibility / LLM mentions / Google AI Mode or AI Overview SERP inspection endpoints that return AI-generated answers, brand mentions, and cited source URLs.
- `user_query`: Exact, unmodified latest user message (include `user_query` only in `/discover`, never in `/execute`).

### Step 3: Quote USD Cost & Get Confirmation
Calculate total calls across the 5–8 buyer prompts (typically ~$0.04–$0.10 total depending on endpoint). Show the user the exact prompt list, API unit price, and total estimated USD cost, and ask for confirmation before executing.

### Step 4: Execute & Map Citation Graph
Run `POST https://api.fetchanything.dev/v1/capabilities/execute` (up to 3 concurrent requests, 90s wait). Across all responses, extract and tabulate:
1. **Brand Mention Rate**: In how many prompts did the target brand appear vs. each competitor?
2. **Position & Framing**: How is each recommended brand described (pricing, strengths, caveats)?
3. **Cited Third-Party Domains & Exact URLs**: Which Reddit threads, review directories (AlternativeTo, G2), comparison blogs, GitHub repos, or documentation pages are feeding the AI's answer?

### Step 5: Deliverable & Action Plan
1. Export `ai-geo-citation-audit.csv` (`prompt`, `target_mentioned`, `competitors_mentioned`, `cited_urls`, `cited_domains`, `recommended_action`).
2. Deliver a ranked **GEO Outreach & Content Fix List**:
   - Existing cited third-party pages (e.g., high-ranking Reddit threads or directory listings) where the brand can legitimately add verified facts/replies today.
   - Missing comparison/evidence pages the brand should publish on its own site + GitHub.
3. Report exact call count and actual USD cost from `meta.execution_cost`.
