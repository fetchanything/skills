---
name: technographic-prospecting
description: "Discover companies running a target tech stack, verify missing or competing tools on their domain, and find verified buyer emails. Use when the user asks for tech-stack leads workflows matching `technographic-prospecting`."
---

## Task

Populate the bracketed fields below from the user's request and execute the task by following all sections of this Skill:

- `<Required technology>`: take from the user's message (e.g., `Shopify`; ask the user briefly if missing).
- `<Missing or competing technology>`: take from the user's message (e.g., `Klaviyo`; ask the user briefly if missing).
- `<Target role>`: take from the user's message (e.g., `Head of Ecommerce or Retention Marketing`; ask the user briefly if missing).
- Additional user requirements (if any): honor extra constraints specified by the user (for example: *Prioritize high-traffic US DTC stores in beauty, apparel, or wellness.*).

### Prompt

Find five established US consumer brands whose websites run on <Required technology>, verify each domain's detected tech stack to confirm they are not currently using <Missing or competing technology>, and rank them as prospects to contact first.

For each company, report the official domain, what the brand sells, all relevant marketing or ecommerce technologies detected on the site, and the best contact in <Target role> with their LinkedIn URL, work email address, and email verification status.

## Configuration

Before making a request in a new shell, load `FETCHANYTHING_TOKEN` with the commands below. Never print the token.

```bash
source ~/.fetchanything/token.env
export FETCHANYTHING_TOKEN
```

If `~/.fetchanything/token.env` or `FETCHANYTHING_TOKEN` is missing, briefly note that FetchAnything provides external data APIs and ask permission to open the browser to sign in and get an API key now (new Google sign-ins include $1.00 free credit; only writes `~/.fetchanything/token.env`). Once they agree, run the device-authorization call below (with network access, permission to write `~/.fetchanything/token.env`, and a background task or ≥300s timeout; it never prints `device_code` or the API key), share the printed sign-in link if the browser did not open automatically so the user can click **Authorize**, and wait for it to finish writing `~/.fetchanything/token.env` before loading it and continuing. If your environment cannot write to `~/.fetchanything`, ask the user to create a key manually at `https://fetchanything.dev/account` and save `FETCHANYTHING_TOKEN=<key>` in `~/.fetchanything/token.env`.

```bash
(
  set -eu
  umask 077
  host=$( (hostname -s 2>/dev/null || uname -n 2>/dev/null || echo cli) | tr -cd 'A-Za-z0-9._-' | cut -c1-40 )
  res=$(curl -fsSL -X POST "https://api.fetchanything.dev/v1/setup/device" \
    -H 'Content-Type: application/json' -H 'User-Agent: fetchanything-setup/2' \
    --data-binary "{\"host\":\"$host\"}")
  dc=$(printf '%s' "$res" | tr -d '\n' | sed -n 's/.*"device_code"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
  url=$(printf '%s' "$res" | tr -d '\n' | sed -n 's/.*"verification_uri_complete"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
  [ -n "$dc" ] && [ -n "$url" ]
  printf 'Open in browser to sign in and click Authorize:\n  %s\n' "$url"
  if [ -z "${SSH_CONNECTION:-}" ]; then
    if command -v open >/dev/null 2>&1; then open "$url" >/dev/null 2>&1 || true
    elif command -v wslview >/dev/null 2>&1; then wslview "$url" >/dev/null 2>&1 || true
    elif [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ] && command -v xdg-open >/dev/null 2>&1; then xdg-open "$url" >/dev/null 2>&1 || true
    fi
  fi
  i=0
  while [ "$i" -lt 200 ]; do
    sleep 3; i=$((i + 1))
    poll=$(curl -sS -X POST "https://api.fetchanything.dev/v1/setup/token" \
      -H 'Content-Type: application/json' -H 'User-Agent: fetchanything-setup/2' \
      --data-binary "{\"device_code\":\"$dc\"}")
    st=$(printf '%s' "$poll" | tr -d '\n' | sed -n 's/.*"status"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
    if [ "$st" = "complete" ]; then
      key=$(printf '%s' "$poll" | tr -d '\n' | sed -n 's/.*"key"[[:space:]]*:[[:space:]]*"\(fa_[^"]*\)".*/\1/p')
      [ -n "$key" ]
      mkdir -p ~/.fetchanything && chmod 700 ~/.fetchanything
      tmp=~/.fetchanything/.token.env.$$
      if [ -f ~/.fetchanything/token.env ]; then
        grep -Ev '^[[:space:]]*(export[[:space:]]+)?FETCHANYTHING_TOKEN=' ~/.fetchanything/token.env > "$tmp" || : > "$tmp"
      else
        : > "$tmp"
      fi
      printf 'FETCHANYTHING_TOKEN=%s\n' "$key" >> "$tmp"
      chmod 600 "$tmp" && mv -f "$tmp" ~/.fetchanything/token.env
      printf 'Saved FETCHANYTHING_TOKEN to ~/.fetchanything/token.env (mode 600).\n'
      exit 0
    fi
    case "$poll" in *'"access_denied"'*|*'"expired_token"'*) echo "Authorization stopped." >&2; exit 1 ;; esac
  done
  echo "Timed out waiting for browser authorization." >&2; exit 1
)
```

## Discovery and selection

For each discovery request, combine the data retrieval needs at hand into a single `query`. Break the work into concrete steps and specify what to look up, where the inputs come from, and what to return at each step. The example uses fixed text; for actual requests containing user text, construct the request body with JSON serialization to avoid inserting the text directly into shell commands. The following is an example discovery request.

```bash
curl --silent --show-error --fail-with-body \
  "https://api.fetchanything.dev/v1/capabilities/discover" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary '{"query":"Search YouTube for videos about pour-over coffee and list their titles."}'
```

Discovery returns candidates with an API name, description, `input_schema`, `unit_price`, `currency`, and optional variable-billing fields (`billing_mode`, `per_result`, `events`, `per_minute`). When `billing_mode` is `request_plus_results`, each call charges `unit_price + per_result × returned_rows`; when `actor_events`, each initial run charges `max(unit_price, sum(eventPriceUsd × event_count))` across triggered `events` (`next_cursor` page reads are free); when `transcription`, AI transcription charges `per_minute × rounded_minutes`. Select one or more candidates as needed. When several plans meet the requirements, prefer the one with the lower estimated total cost. Reuse existing candidates and run discovery again only when they are insufficient.

## Quote and execution

Reuse data already obtained. Plan calls only for required data that is still missing. Treat data found outside this service only as a candidate for supplementing or replacing data obtained through the service.

Discovery is free. Before executing, estimate costs according to the selected APIs’ billing rules. Include pagination and batch requests in the expected call counts. Tell the user the expected number of calls per API and estimated totals by currency (if page count is uncertain, bound planned pages and state a maximum total). The user specifies any spending cap separately. Unless the user has explicitly authorized execution without confirmation, explicitly ask whether they agree to proceed, end your turn, and call execute only after they reply with consent. One confirmation covers the quoted plan, including pagination and batching within that quoted maximum; ask again before exceeding it. When quoting, you may mention the option to waive confirmation. Honor existing authorization within its scope.

Inspect each result before issuing requests that depend on it. Independent requests may run concurrently, with a maximum of three in-flight execution requests across all batches of the same task. If a batch depends on the same unverified condition, test it with one representative request first.

Use the API name returned by discovery. Populate `input` with actual values according to the candidate’s `input_schema`. Supply all required parameters and any optional ones the task needs; push supported filtering and sorting into the request and size `limit` to the rows needed (plus a modest buffer when filtering locally) rather than the schema maximum, paging later only if too few results qualify. Use reliable values from sources such as user input, an actual page, or earlier results. Never guess parameters or copy schema definitions into the input. The example uses fixed text. For actual requests containing user text, construct the request body with JSON serialization to avoid inserting the text directly into shell commands.

```bash
curl --silent --show-error --fail-with-body \
  "https://api.fetchanything.dev/v1/capabilities/execute" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary '{"api":"youtube.search_videos.socialdatax","input":{"keyword":"pour-over coffee"}}'
```

## Results and costs

Set the initial wait for a sequential batch to 90 seconds. If the batch is still running at that point, use the returned task handle to continue waiting. While a request is still running, wait for the original request to return. If an execution request times out and its outcome is unknown, do not resubmit the same request, to avoid duplicate charges.

First check the response status, format, and any business errors. After successful execution, parse the full response, then extract the required fields according to the actual structure of `output` and pass them to the agent. Retain the information needed for subsequent calls and cost reporting. Do not truncate the raw response by character count. Preserve the full contents of any fields the agent uses to make judgments or perform calculations. After extraction, verify that the results meet the user’s requirements. If too few results qualify, continue paging, adjust the query, or switch data sources within the scope of existing authorization. Prioritize the approach most likely to close the gap. If the available methods cannot close the gap, run discovery again before delivery, targeting the missing data. If further queries require additional authorization, explain the estimated cost and ask for consent.

If execution explicitly fails, use `error.code` and, when available, `error.upstream_error.message` to decide how to proceed. Correct invalid parameters, retry only when the error indicates that a retry is appropriate, and tell the user if the balance is insufficient. After `object_unavailable`, stop querying with the same input.

By default, include a downloadable file with the detailed results. Use plain-language column headings. For each result, include the key facts, the source, the date of the data, and any gaps that could affect the reader's judgment. Every main conclusion in the write-up should be traceable to the relevant records in the file.

At delivery, use `meta.execution_cost` from successful responses to report each API’s successful call count and actual cost, with totals by currency. Valid empty results incur a charge. Explicit failures are free. Deliver only verified results. If too few results qualify after exhausting feasible query options, deliver the results you have and briefly explain how many are missing and why.
