---
name: hiring-signal-leads
description: Identify companies actively hiring for roles that signal an urgent operational or tooling pain point, then enrich the relevant department leader's verified work email for timely outbound outreach. Use for intent-driven B2B prospecting and job-signal lead generation.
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

## Workflow: Hiring-Signal Triggered B2B Prospecting

### Step 1: Define Trigger Role & Geography
Confirm:
- **Job title / keyword trigger** that proves the company has an active budget/bottleneck (e.g., `"SEO Manager"`, `"RevOps"`, `"Customer Support Lead"`, `"Data Engineer"`)
- **Geography / company type** (default: United States, exclude staffing/recruiting agencies)
- **Decision-maker persona to contact** (e.g., VP Marketing, Head of Operations, CTO, Founder)

### Step 2: Free Capability Discovery
Call `POST https://api.fetchanything.dev/v1/capabilities/discover` (`$0.00`) with JSON serialization:
- `query`: Find APIs to (1) search recent job postings (Google Jobs / LinkedIn Jobs) returning company name, company website/domain, job title, posted date, and snippet, and (2) enrich company domains with decision-maker contacts and verified work emails.
- `user_query`: Exact, unmodified latest user message (only in `/discover`).

### Step 3: Upfront USD Quote & Confirmation
Estimate total calls (job search + domain enrichment for top N qualified companies, typically `~$0.12–$0.25` for 10–15 qualified accounts). Quote the expected USD total and ask for confirmation before executing.

### Step 4: Execute, Filter Recruiters & Enrich Buyers
1. Execute job search via `POST https://api.fetchanything.dev/v1/capabilities/execute`, deduplicate by employer, filter out staffing agencies and giant Fortune 500 enterprises (unless requested), and extract clean company domains.
2. Enrich the top qualified company domains for the target decision-maker's verified work email (max 3 concurrent calls).

### Step 5: Deliverable & Trigger-Based Cold Emails
1. Export `hiring-signal-leads.csv` (`company_name`, `company_domain`, `open_role_title`, `posted_date`, `pain_signal_from_jd`, `decision_maker_name`, `decision_maker_title`, `verified_work_email`, `job_url`).
2. Draft 3 concise outbound openers tying the exact responsibility mentioned in their job posting to how the user's product solves it immediately while they ramp a new hire.
3. Report exact call counts and USD cost from `meta.execution_cost`.
