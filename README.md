# FetchAnything Official Agent Skills (`fetchanything/skills`)

[![Socket Security Audit: Pass](https://img.shields.io/badge/Socket%20Audit-Pass-2ea44f.svg)](https://skills.sh/fetchanything/skills/query-api/security/socket)
[![npm Sigstore Provenance](https://img.shields.io/badge/setup-npm%20Sigstore%20Provenance-2ea44f.svg)](https://www.npmjs.com/package/fetchanything-mcp)
[![0 Dependencies](https://img.shields.io/badge/dependencies-0-brightgreen.svg)](https://github.com/fetchanything/fetchanything-mcp)
[![Glama MCP Security & Quality](https://img.shields.io/badge/Glama%20Audit-A%20Grade-brightgreen.svg)](https://glama.ai/mcp/servers/fetchanything/fetchanything-mcp)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](#companion-tools--links)

**23 official, drop-in AI agent skills** (all **22 business & growth workflows** from [fetchanything.dev/tasks](https://fetchanything.dev/tasks?utm_source=github&utm_campaign=skills-repo) + the universal **`query-api`** capability router) for **Claude Code, Cursor, Codex, Gemini CLI, Windsurf, OpenCode, or any AI agent**.

Every skill embeds FetchAnything's exact production execution protocol (`discover` → upfront USD quote & confirmation → metered `execute` → verified CSV & cost receipt) across **1,000+ live endpoints on 70+ external data platforms**—with **`$0/month` subscriptions** and per-call pricing starting at **`$0.001/call`**.

![Codex + FetchAnything: paste a one-line task, the agent quotes $0.024 and waits for approval, then returns the top 20 keyword gaps](./assets/codex-demo-20s.gif)

*Real Codex CLI run, time-compressed (sped-up parts are labeled): paste a one-line task → the agent quotes **$0.024** and waits for your OK → one API call returns the top 20 non-branded keywords where plane.so ranks in Google's US top 10 but linear.app doesn't rank at all. Total billed: **$0.024**.*

- **1-command install** via [`skills.sh`](https://skills.sh): `npx skills add fetchanything/skills`
- **Zero pre-configuration**: On your first run, your agent prompts for a **1-click Google sign-in** in your browser and adds **`$1.00` free credit** (no credit card — enough for **1,000 live Reddit/TikTok/YouTube calls** or **~15 full competitor SEO audits**).
- **1:1 equivalence with web templates**: Each skill (`skills/<task-id>/SKILL.md`) combines the exact task prompt from `fetchanything.dev/tasks/<task-id>` with the complete production `query-api` execution specification.

---

## Quick Install

Install all 23 skills at once:

```bash
npx skills add fetchanything/skills
```

Or install individual workflow skills with `-s` / `--skill`:

```bash
npx skills add fetchanything/skills -s seo-research
npx skills add fetchanything/skills -s geo-research
npx skills add fetchanything/skills -s public-demand-prospecting
npx skills add fetchanything/skills -s lead-enrichment
```

---

## All 23 Included Skills

### Universal Dynamic Capability Router

| Skill (`-s <name>`) | What It Executes | API Cost | Docs |
| :--- | :--- | :---: | :--- |
| **[`query-api`](./skills/query-api/SKILL.md)** | Dynamically discover schemas, quote costs, and retrieve structured external data across **70+ platforms** (social media, Google SERP/SEO, Amazon, B2B emails, equities/FX, DeFi) for any custom task | **From `$0.001/call`** | [`/docs/agent`](https://fetchanything.dev/docs/agent?utm_source=github&utm_campaign=skills-repo) |


### Search, SEO, GEO & Paid Ads

| Skill (`-s <name>`) | What It Executes | Est. API Cost | Interactive Web Template |
| :--- | :--- | :---: | :--- |
| **[`seo-research`](./skills/seo-research/SKILL.md)** | Compare Google organic rankings against direct competitors to uncover high-intent non-branded keyword gaps. | **`~$0.18`** | [`/tasks/seo-research`](https://fetchanything.dev/tasks/seo-research?utm_source=github&utm_campaign=skills-repo) |
| **[`geo-research`](./skills/geo-research/SKILL.md)** | Check brand mentions and citations in AI answers against competitors and sources. | **`~$0.06`** | [`/tasks/geo-research`](https://fetchanything.dev/tasks/geo-research?utm_source=github&utm_campaign=skills-repo) |
| **[`cross-channel-ad-spy`](./skills/cross-channel-ad-spy/SKILL.md)** | Compare active Meta (Facebook/Instagram) and Google/YouTube ads to spot evergreen winners, offers, and landing page funnels. | **`~$0.02`** | [`/tasks/cross-channel-ad-spy`](https://fetchanything.dev/tasks/cross-channel-ad-spy?utm_source=github&utm_campaign=skills-repo) |
| **[`ad-research`](./skills/ad-research/SKILL.md)** | Summarize public ad creatives, their selling points, and how the creative approaches differ. | **`~$0.007`** | [`/tasks/ad-research`](https://fetchanything.dev/tasks/ad-research?utm_source=github&utm_campaign=skills-repo) |
| **[`backlink-gap-outreach`](./skills/backlink-gap-outreach/SKILL.md)** | Run a competitor backlink intersection to uncover high-authority listicles and review pages to pitch for SEO and AI citations. | **`~$0.12`** | [`/tasks/backlink-gap-outreach`](https://fetchanything.dev/tasks/backlink-gap-outreach?utm_source=github&utm_campaign=skills-repo) |
| **[`social-content-research`](./skills/social-content-research/SKILL.md)** | Mine recent popular videos and viewer comments to plan high-demand video topics and outlines. | **`~$0.06`** | [`/tasks/social-content-research`](https://fetchanything.dev/tasks/social-content-research?utm_source=github&utm_campaign=skills-repo) |

### Companies, Sales & Verified B2B Leads

| Skill (`-s <name>`) | What It Executes | Est. API Cost | Interactive Web Template |
| :--- | :--- | :---: | :--- |
| **[`lead-enrichment`](./skills/lead-enrichment/SKILL.md)** | Turn a list of company domains into enriched company summaries, target contacts, and verified work emails. | **`~$0.12`** | [`/tasks/lead-enrichment`](https://fetchanything.dev/tasks/lead-enrichment?utm_source=github&utm_campaign=skills-repo) |
| **[`people-contacts`](./skills/people-contacts/SKILL.md)** | Identify the right person to contact at a target account along with role context and verified business email. | **`~$0.08`** | [`/tasks/people-contacts`](https://fetchanything.dev/tasks/people-contacts?utm_source=github&utm_campaign=skills-repo) |
| **[`lead-qualification`](./skills/lead-qualification/SKILL.md)** | Build a prospect list with fit rationale and contact status. | **`~$0.119`** | [`/tasks/lead-qualification`](https://fetchanything.dev/tasks/lead-qualification?utm_source=github&utm_campaign=skills-repo) |
| **[`linkedin-engager-outbound`](./skills/linkedin-engager-outbound/SKILL.md)** | Extract commenters and reactors on relevant LinkedIn posts, filter for ICP decision-makers, and find verified work emails. | **`~$0.16`** | [`/tasks/linkedin-engager-outbound`](https://fetchanything.dev/tasks/linkedin-engager-outbound?utm_source=github&utm_campaign=skills-repo) |
| **[`hiring-signal-prospecting`](./skills/hiring-signal-prospecting/SKILL.md)** | Spot companies with active hiring signals, extract operational pain points from job postings, and find decision-makers. | **`~$0.19`** | [`/tasks/hiring-signal-prospecting`](https://fetchanything.dev/tasks/hiring-signal-prospecting?utm_source=github&utm_campaign=skills-repo) |
| **[`technographic-prospecting`](./skills/technographic-prospecting/SKILL.md)** | Discover companies running a target tech stack, verify missing or competing tools on their domain, and find verified buyer emails. | **`~$0.15`** | [`/tasks/technographic-prospecting`](https://fetchanything.dev/tasks/technographic-prospecting?utm_source=github&utm_campaign=skills-repo) |
| **[`local-business-prospecting`](./skills/local-business-prospecting/SKILL.md)** | Use Google Maps listings and recent customer reviews to find local businesses with clear operational pain. | **`~$0.15`** | [`/tasks/local-business-prospecting`](https://fetchanything.dev/tasks/local-business-prospecting?utm_source=github&utm_campaign=skills-repo) |
| **[`company-research`](./skills/company-research/SKILL.md)** | Produce an evidence-backed competitor brief covering business model, pricing tiers, target buyers, and recent product moves. | **`~$0.03`** | [`/tasks/company-research`](https://fetchanything.dev/tasks/company-research?utm_source=github&utm_campaign=skills-repo) |

### Creators, Reddit Demand & Social Listening

| Skill (`-s <name>`) | What It Executes | Est. API Cost | Interactive Web Template |
| :--- | :--- | :---: | :--- |
| **[`public-demand-prospecting`](./skills/public-demand-prospecting/SKILL.md)** | Find public requests for recommendations, suppliers, or alternatives, and identify leads worth following up on. | **`~$0.007`** | [`/tasks/public-demand-prospecting`](https://fetchanything.dev/tasks/public-demand-prospecting?utm_source=github&utm_campaign=skills-repo) |
| **[`social-monitoring`](./skills/social-monitoring/SKILL.md)** | Synthesize recent praise, recurring complaints, and competitor switches across major social platforms. | **`~$0.035`** | [`/tasks/social-monitoring`](https://fetchanything.dev/tasks/social-monitoring?utm_source=github&utm_campaign=skills-repo) |
| **[`creator-vetting`](./skills/creator-vetting/SKILL.md)** | Vet candidate creators for view consistency, comment authenticity, and target-market audience share before sponsorship. | **`~$0.16`** | [`/tasks/creator-vetting`](https://fetchanything.dev/tasks/creator-vetting?utm_source=github&utm_campaign=skills-repo) |
| **[`creator-outreach`](./skills/creator-outreach/SKILL.md)** | Rank creators by US audience fit and recent post performance, then draft tailored outreach messages. | **`~$0.20`** | [`/tasks/creator-outreach`](https://fetchanything.dev/tasks/creator-outreach?utm_source=github&utm_campaign=skills-repo) |

### E-Commerce, Amazon, TikTok Shop & App Store

| Skill (`-s <name>`) | What It Executes | Est. API Cost | Interactive Web Template |
| :--- | :--- | :---: | :--- |
| **[`amazon-keyword-gap`](./skills/amazon-keyword-gap/SKILL.md)** | Compare organic Amazon rankings across competing ASINs to uncover missing high-intent search terms. | **`~$0.06`** | [`/tasks/amazon-keyword-gap`](https://fetchanything.dev/tasks/amazon-keyword-gap?utm_source=github&utm_campaign=skills-repo) |
| **[`amazon-review-opportunities`](./skills/amazon-review-opportunities/SKILL.md)** | Compare competing Amazon listings and buyer complaints to identify the product improvements worth building first. | **`~$0.07`** | [`/tasks/amazon-review-opportunities`](https://fetchanything.dev/tasks/amazon-review-opportunities?utm_source=github&utm_campaign=skills-repo) |
| **[`tiktok-shop`](./skills/tiktok-shop/SKILL.md)** | Evaluate top-selling TikTok Shop products, active SKU pricing, and buyer review objections. | **`~$0.014`** | [`/tasks/tiktok-shop`](https://fetchanything.dev/tasks/tiktok-shop?utm_source=github&utm_campaign=skills-repo) |
| **[`app-competitor-aso`](./skills/app-competitor-aso/SKILL.md)** | Compare app store keyword rankings against a competitor and summarize recurring complaints from recent low-star reviews. | **`~$0.05`** | [`/tasks/app-competitor-aso`](https://fetchanything.dev/tasks/app-competitor-aso?utm_source=github&utm_campaign=skills-repo) |

---

## Built-In Execution, Security & Billing Guardrails

1. **Cryptographically Verified One-Line Setup (`npx -y fetchanything-mcp@latest setup`)**: Distributed via the official npm registry with **0 runtime dependencies** and attested by **GitHub Actions Sigstore SLSA v1 Provenance** ([verify on npm](https://www.npmjs.com/package/fetchanything-mcp) · [audit source](https://github.com/fetchanything/fetchanything-mcp)) so the code executed is mathematically locked to public GitHub source—no `curl | sh` required. It opens your browser for Google sign-in confirmation and writes **only** a scoped `fa_...` API key to `~/.fetchanything/token.env` (`chmod 600`; revocable anytime at [fetchanything.dev/account?tab=keys](https://fetchanything.dev/account?tab=keys)). Prefer zero packages? Create a key in the browser dashboard and save `~/.fetchanything/token.env` locally with `printf`.
2. **Free Capability Discovery**: Searching schemas (`POST /v1/capabilities/discover`) always costs **`$0.00`**.
3. **Upfront USD Quote & Explicit Consent**: Your agent estimates expected call counts (including pagination/batches) and asks for confirmation before running metered calls.
4. **Zero Charge on Explicit Upstream Failure**: Explicit errors are billed at **`$0.00`**; long-running batches use task handles rather than blind duplicate retries.
5. **Traceable Deliverables**: Results include a downloadable file with plain-language columns, source links, dates, and an exact `meta.execution_cost` breakdown.

---

## Companion Tools & Links

- **22 Interactive Web Task Templates**: [fetchanything.dev/tasks](https://fetchanything.dev/tasks?utm_source=github&utm_campaign=skills-repo)
- **Full API Schema & Per-Call Price Directory**: [fetchanything.dev/catalog](https://fetchanything.dev/catalog?utm_source=github&utm_campaign=skills-repo)
- **Zero-Context-Bloat 2-Tool MCP Server**: [github.com/fetchanything/fetchanything-mcp](https://github.com/fetchanything/fetchanything-mcp)
- **Raw Benchmark CSVs & Cost Receipts**: [github.com/fetchanything/agent-data-cookbook](https://github.com/fetchanything/agent-data-cookbook)
- **License**: MIT
