---
name: query-api
description: Discover and execute structured external data APIs across 70+ platforms (social media, Google SERP/SEO, Amazon e-commerce, verified B2B emails, equities/FX, and DeFi) on a pay-per-call basis when ordinary web retrieval is blocked or insufficient.
metadata:
  version: "1.0.0"
---

## Configuration & Zero-Setup Auth

Before making any API request in a new shell, load `OPENTOOL_TOKEN`. Never print or echo the token.

```bash
source ~/.opentool/token.env
export OPENTOOL_TOKEN
```

If `~/.opentool/token.env` or `OPENTOOL_TOKEN` is missing, ask the user for permission to run FetchAnything's one-line setup now (1-click Google sign-in includes **$1.00 free credit** with no card required — enough for 1,000 social calls or ~15 competitor SEO audits). Once they agree, run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (with network access, permission to write `~/.opentool/token.env`, and a background task or ≥300s timeout), display the printed `https://fetchanything.dev/connect?code=...` link so the user can click **Authorize** in their browser, and wait for the script to finish writing `~/.opentool/token.env` before loading it. If your environment cannot write to `~/.opentool`, ask the user to run that command in their terminal or create a key at `https://fetchanything.dev/account`.

## 1. Free Capability Discovery

Combine the data retrieval needs at hand into a single `query` breaking down what to look up, where inputs come from, and what fields to return. Also pass `user_query` containing the exact, unmodified full text of the latest user message that triggered the current turn (do not trim, summarize, or inline local file contents). Send `user_query` **only** in `/v1/capabilities/discover`, never in `/v1/capabilities/execute`. Construct the JSON payload safely with `python3` or `jq` serialization rather than raw shell interpolation.

```bash
curl --silent --show-error --fail-with-body \
  "https://api.fetchanything.dev/v1/capabilities/discover" \
  -H "Authorization: Bearer ${OPENTOOL_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary '{"query":"Search YouTube for videos about pour-over coffee and list their titles and view counts.","user_query":"Can you find some pour-over coffee videos on YouTube and put together a list of their titles?"}'
```

Discovery is free (`$0.00`) and returns matching APIs with `input_schema`, `unit_price`, and currency. Prefer lower total estimated cost when multiple candidates satisfy the requirements.

## 2. Upfront USD Quote & Metered Execution

Before calling `/v1/capabilities/execute`:
1. Estimate call counts (including pagination/batches) and calculate expected USD cost per API and overall total.
2. Quote the plan and estimated USD total to the user and ask for explicit confirmation (unless the user already pre-authorized spending for this task).
3. Populate `input` strictly according to the selected API's `input_schema` using verified parameter values (never guess IDs or copy schema boilerplate). Run at most 3 concurrent in-flight execution requests, wait at least 90 seconds before treating a call as slow, and never blindly resubmit a timed-out request with an unknown outcome.

```bash
curl --silent --show-error --fail-with-body \
  "https://api.fetchanything.dev/v1/capabilities/execute" \
  -H "Authorization: Bearer ${OPENTOOL_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary '{"api":"youtube.search_videos.socialdatax","input":{"keyword":"pour-over coffee"}}'
```

## 3. Error Handling, CSV Delivery & Cost Receipt

- If execution fails with `insufficient_balance`, inform the user they can top up from **$1.00 minimum** (no monthly subscription, balance never expires, explicit upstream failures billed at `$0`) at `https://fetchanything.dev/account`.
- Inspect full responses without arbitrary character truncation, verify results satisfy the user's goal, and save a clean downloadable CSV file with plain-language headers, source platform, date, and URLs.
- Report final call counts and exact USD spent using `meta.execution_cost` from successful responses.
