# FetchAnything Growth & Market Intelligence Skills (`fetchanything/skills`)

Open-source, drop-in **AI agent growth, SEO/GEO, prospecting, and social research skills** for **Claude Code, Cursor, Codex, Gemini CLI, Windsurf, and OpenCode** — powered by real-time pay-per-call data across **70+ platforms** instead of `$99–$199/month` SaaS subscriptions.

- **Install in one command** via the open [`skills.sh`](https://skills.sh) ecosystem (`npx skills add fetchanything/skills`).
- **Pennies per run, `$0` monthly fee**: Capability discovery is always free; metered execution starts at **`$0.001/call`** (explicit upstream errors are billed at `$0`).
- **Zero pre-configuration**: On your first run, your agent prompts for a **1-click Google sign-in** in your browser and credits **`$1.00` free welcome balance** (no credit card — enough for **1,000 live Reddit/TikTok/YouTube calls** or **~15 full competitor Google SEO gap audits**).

---

## Quick Install

Install the entire growth skills pack at once:

```bash
npx skills add fetchanything/skills
```

Or install any individual skill with `-s` / `--skill`:

```bash
npx skills add fetchanything/skills -s seo-keyword-gap
npx skills add fetchanything/skills -s reddit-buyer-radar
npx skills add fetchanything/skills -s b2b-lead-enrichment
```

---

## Included Skills (11 Ready-to-Run Playbooks)

| Skill Name | What It Automates | Typical Metered Cost | Traditional SaaS Replaced |
| :--- | :--- | :---: | :--- |
| **[`seo-keyword-gap`](./skills/seo-keyword-gap/SKILL.md)** | Compare your domain against 2–3 competitors in Google organic search to extract Top-10 non-branded keyword gaps (volume, CPC, ranking URLs) + CSV | **`~$0.065`** | `$129/mo` SEO suite |
| **[`ai-geo-audit`](./skills/ai-geo-audit/SKILL.md)** | Check whether AI search & Google AI Overviews recommend your brand across target buyer prompts and list the exact third-party URLs cited | **`~$0.060`** | `$99/mo` GEO tracker |
| **[`reddit-buyer-radar`](./skills/reddit-buyer-radar/SKILL.md)** | Surface fresh Reddit threads where buyers are asking what to buy or complaining about pricey rivals, expand comment trees, and draft non-spammy replies | **`~$0.007`** | `$49/mo` social monitor |
| **[`b2b-lead-enrichment`](./skills/b2b-lead-enrichment/SKILL.md)** | Turn a list of company domains into decision-maker names, titles, and verified work emails ready for outreach | **`~$0.120`** | `$99/mo` B2B lead seat |
| **[`competitor-ad-spy`](./skills/competitor-ad-spy/SKILL.md)** | Pull a competitor's longest-running (evergreen) ads across Meta, Google, and TikTok to reverse-engineer winning hooks and landing pages | **`~$0.020`** | `$99/mo` ad spy tool |
| **[`social-complaint-miner`](./skills/social-complaint-miner/SKILL.md)** | Pull 30 days of verbatim buyer complaints, praise, and competitor-switching triggers across TikTok, Reddit, and YouTube | **`$0.003 – $0.035`** | `$79/mo` listening tool |
| **[`amazon-gap-finder`](./skills/amazon-gap-finder/SKILL.md)** | Mine rival Amazon ASINs for high-volume keyword gaps and 1–3 star buyer defect patterns | **`~$0.065`** | `$97/mo` Amazon seller suite |
| **[`tiktok-creator-vetting`](./skills/tiktok-creator-vetting/SKILL.md)** | Vet TikTok creators for view consistency, engagement authenticity, and audience fit before paying for sponsorships | **`~$0.160`** | `$149/mo` influencer platform |
| **[`backlink-gap-finder`](./skills/backlink-gap-finder/SKILL.md)** | Find high-authority domains linking to two or more competitors while missing your site | **`~$0.120`** | `$129/mo` backlink tool |
| **[`hiring-signal-leads`](./skills/hiring-signal-leads/SKILL.md)** | Find companies actively hiring for roles that signal an urgent bottleneck and enrich the hiring department head's verified work email | **`~$0.190`** | `$149/mo` intent data tool |
| **[`query-api`](./skills/query-api/SKILL.md)** | Universal dynamic discovery & pay-per-call execution across **1,000+ endpoints on 70+ platforms** (social, SERP, e-commerce, B2B, stocks/FX, DeFi) | **From `$0.001/call`** | Dozens of separate API keys |

---

## Example Prompts After Installing

Once installed, just ask your coding or desktop agent naturally:

- **SEO Keyword Gap**:
  > *"Run a US Google Top-10 non-branded keyword gap comparing linear.app against plane.so and shortcut.com, and export a prioritized CSV."*
- **Reddit High-Intent Buyer Radar**:
  > *"Find Reddit posts from the past 14 days where founders or marketers complain that Ahrefs or Apollo is too expensive, inspect the top threads, and draft helpful replies."*
- **B2B Domain-to-Verified-Email**:
  > *"Take these 10 SaaS domains, find the Head of Growth or Marketing at each company with a verified work email, and save a clean outreach CSV."*
- **30-Day Cross-Platform Complaint Mining**:
  > *"Pull the last 30 days of TikTok, Reddit, and YouTube complaints about Owala water bottles and summarize the top hardware or UX failure modes with links."*

---

## How Safety & Billing Work

1. **Free Discovery**: Searching capabilities and inspecting JSON schemas (`POST /v1/capabilities/discover`) always costs **`$0.00`**.
2. **Upfront USD Quote & Consent**: Every skill calculates the expected call count and USD total first and asks for your confirmation before executing any metered call.
3. **Zero Charge on Explicit Upstream Failure**: Prepaid balance is reserved atomically and only settled on valid delivery; explicit upstream errors release the reservation (`$0` billed).
4. **Local Token Outside Your Repo**: Browser authorization stores your key locally at `~/.opentool/token.env` (`0600` permissions) so secrets never leak into git commits.

---

## Companion Tools & Links

- **22 Interactive Task Templates**: [fetchanything.dev/tasks](https://fetchanything.dev/tasks?utm_source=github&utm_campaign=skills-repo)
- **Full API & Per-Call Price Catalog**: [fetchanything.dev/catalog](https://fetchanything.dev/catalog?utm_source=github&utm_campaign=skills-repo)
- **2-Tool Zero-Context-Bloat MCP Server**: [github.com/fetchanything/fetchanything-mcp](https://github.com/fetchanything/fetchanything-mcp)
- **Raw Benchmark CSVs & Cost Receipts**: [github.com/fetchanything/agent-data-cookbook](https://github.com/fetchanything/agent-data-cookbook)
- **License**: MIT
