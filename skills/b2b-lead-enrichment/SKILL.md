---
name: b2b-lead-enrichment
description: Enrich a list of company domains or names with decision-maker contacts (Founder, VP/Head of Growth, Marketing, Sales, Engineering) and verified work emails on a pay-per-call basis. Use when building B2B outbound lead lists or finding verified emails without Apollo/ZoomInfo monthly seats.
metadata:
  version: "1.0.0"
---

## Configuration & Zero-Setup Auth

Load `OPENTOOL_TOKEN` without printing it:

```bash
source ~/.opentool/token.env
export OPENTOOL_TOKEN
```

If missing, ask permission to run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (1-click Google sign-in adds **$1.00 free credit**, no card). Display the `https://fetchanything.dev/connect?code=...` link and wait for `~/.opentool/token.env`.

## Workflow: Domain-to-Decision-Maker & Verified Email Enrichment

### Step 1: Clarify Target Domains & Buyer Persona
Confirm:
- List of target company domains (normalize to bare `example.com`)
- Target decision-maker titles/departments (e.g., `Founder / CEO`, `Head of Growth / Marketing`, `VP Sales`, `CTO`)
- Whether strict email deliverability verification is required (recommended before cold email sending)

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find APIs for domain email search / decision-maker lookup by company domain and role (such as Hunter domain search / email finder) and email deliverability verification.
- `user_query`: Exact, unmodified latest user message (only in `/discover`).

### Step 3: Upfront USD Quote & Confirmation
Calculate expected calls across the domain batch (and verification calls if needed). If the user passed 50+ domains, offer to test a pilot batch of 5 domains first so they can inspect match quality before enriching the entire list. Wait for explicit confirmation.

### Step 4: Execute & Deduplicate Contacts
Call `POST https://api.fetchanything.dev/v1/capabilities/execute` (max 3 concurrent requests, 90s timeout).
- Match contacts closest to the requested seniority and department; fall back to founder/executive contact only when small companies lack dedicated department heads, and flag the fallback clearly.
- Exclude generic role inboxes (`info@`, `support@`, `noreply@`) unless no personal work email exists.
- Record verification status / confidence score exactly as returned by the provider—never fabricate or guess email patterns without marking them unverified.

### Step 5: Deliverable & Cost Receipt
1. Export `b2b-verified-leads.csv` (`company_domain`, `company_name`, `full_name`, `job_title`, `department`, `work_email`, `verification_status`, `confidence_score`, `linkedin_url`, `source_api`).
2. Summarize total domains processed, verified decision-maker match rate, and any domains needing manual LinkedIn fallback.
3. Report exact call counts and USD cost from `meta.execution_cost`.
