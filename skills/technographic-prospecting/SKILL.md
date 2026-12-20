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

If `~/.fetchanything/token.env` or `FETCHANYTHING_TOKEN` is missing: first check whether your environment supports `bash`/`curl` (or custom HTTP `POST` requests with headers). If you are running in a browser-only chat sandbox without `curl` or custom HTTP `POST` access (such as ChatGPT, Claude, or Gemini web chat), stop immediately without probing API URLs and tell the user in their language that plain web chat sandboxes cannot send authenticated `POST` requests or save large JSON responses—ask them to paste the exact same prompt into any local/CLI agent (e.g., free Gemini CLI, Cursor, Antigravity, Claude Code, or Codex), where the first run opens their browser to sign in and claim $1.00 free credit automatically. Otherwise, briefly note that FetchAnything provides external data APIs and ask permission to open the browser to sign in and get an API key now (new Google sign-ins include $1.00 free credit; only writes `~/.fetchanything/token.env`). Once they agree, run the device-authorization call below (with network access, permission to write `~/.fetchanything/token.env`, and a background task or ≥300s timeout; it never prints `device_code` or the API key), share the printed sign-in link if the browser did not open automatically so the user can click **Authorize**, and wait for it to finish writing `~/.fetchanything/token.env` before loading it and continuing. If you have `curl`/HTTP `POST` access but cannot write to `~/.fetchanything`, ask the user to create a key at `https://fetchanything.dev/account?tab=keys` and provide it via `FETCHANYTHING_TOKEN`.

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

Combine the data retrieval needs at hand into a single `query` describing concrete steps, inputs, and required outputs. When any request body contains user text, construct it with JSON serialization rather than interpolating raw text into shell commands. Example discovery request:

```bash
curl --silent --show-error --fail-with-body \
  "https://api.fetchanything.dev/v1/capabilities/discover" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary '{"query":"Search YouTube for videos about pour-over coffee and list their titles."}'
```

Discovery returns candidates with an API name, description, `input_schema`, `unit_price`, `currency`, and optional variable-billing fields (`billing_mode`, `per_result`, `events`, `per_minute`):
- `request_plus_results`: `unit_price + per_result × returned_rows` per call.
- `actor_events`: `max(unit_price, sum(eventPriceUsd × event_count))` on the initial run (`next_cursor` page reads are free).
- `transcription`: `per_minute × rounded_minutes`.

Select one or more candidates as needed, preferring the lowest estimated total cost when multiple plans meet the requirements. Reuse existing candidates and run discovery again only when they are insufficient.

## Quote and execution

Reuse data already obtained and plan calls only for required data that is still missing. Treat data found outside this service only as a candidate for supplementing or replacing data obtained through the service.

- **Cost quote & mandatory confirmation**: Discovery is free. Calling `execute` immediately incurs an irreversible account charge; the user’s task request alone never implies spending consent. Before executing, estimate costs from the selected APIs’ billing rules (including planned pagination and batching) and state the expected call count per API and estimated totals by currency (when page count is uncertain, bound planned pages and state a maximum total). Unless the user explicitly waives confirmation or states a spending cap, ask whether they agree to proceed and end your turn immediately without calling `execute` in the same turn—call `execute` only after receiving explicit approval. One approval covers pagination and batching within that quoted maximum; re-quote before exceeding it. When quoting, you may mention the option to waive confirmation.
- **Request sizing & parameters**: Use the API name from discovery and populate `input` from `input_schema` using verified values (never guess parameters or copy schema definitions). Push supported filtering and sorting into the request, and size `limit` to the rows needed (plus a modest buffer when filtering locally) rather than the schema maximum—page later only if too few results qualify.
- **Concurrency & verification**: Inspect each result before issuing dependent requests. Independent requests may run concurrently, up to three in-flight execution requests across all batches of the same task. If a batch depends on an unverified condition, test one representative request first.
- **Save response to file (avoid stdout truncation)**: Always write `execute` responses to a temp file (e.g., `-o /tmp/fa_resp_1.json`, incrementing `_1`, `_2`, … within a task so concurrent calls do not collide, and reusing those slots in later tasks) and parse the file with a script rather than printing large raw JSON to stdout.

```bash
curl --silent --show-error --fail-with-body \
  -o /tmp/fa_resp_1.json \
  "https://api.fetchanything.dev/v1/capabilities/execute" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary '{"api":"youtube.search_videos.socialdatax","input":{"keyword":"pour-over coffee"}}'
```

## Results and costs

- **Timeouts**: Set the initial wait for a sequential batch to 90 seconds; if still running, continue waiting with the returned task handle. Wait for in-flight requests to return. If an execution request times out with an unknown outcome, do not resubmit the same request, to avoid duplicate charges.
- **Parsing & gap closure**: Check response status, format, and business errors in the saved file. Parse the full response, extract the required fields from `output` without truncating fields needed for judgment or calculations, and retain details needed for follow-up calls and cost reporting. Verify results against the user’s requirements; if too few qualify, continue paging, adjust the query, or switch sources within the approved quote (or run discovery again for missing data before delivery). Ask for consent with an updated quote before exceeding approved spend.
- **Error handling**: On explicit failure, use `error.code` and `error.upstream_error.message` to decide next steps—fix invalid parameters, retry only when the error indicates retry is appropriate, and inform the user if balance is insufficient. After `object_unavailable`, stop querying with the same input.
- **Delivery & cost summary**: By default, include a downloadable file with plain-language column headings containing key facts, source, data date, and any gaps affecting judgment so every main conclusion traces to records in the file. Report each API’s successful call count and actual cost from `meta.execution_cost`, totaled by currency. Valid empty results incur a charge; explicit failures are free. Deliver only verified results, and if too few qualify after exhausting feasible options, deliver what you have and explain how many are missing and why.
