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

If `~/.fetchanything/token.env` or `FETCHANYTHING_TOKEN` is missing, briefly note that FetchAnything provides external data APIs and ask permission to open the browser to sign in and get an API key now (new Google sign-ins include $1.00 free credit; only writes `~/.fetchanything/token.env`). Once they agree, run `curl -fsSL https://fetchanything.dev/setup.sh | sh` (with network access, permission to write `~/.fetchanything/token.env`, and a background task or ≥300s timeout), show the printed `https://fetchanything.dev/connect?code=...` link so the user can click **Authorize** in their browser, and wait for the script to finish writing `~/.fetchanything/token.env` before loading it and continuing. If the user prefers not to run the script or your environment cannot write to `~/.fetchanything`, ask them to run that command in their own terminal or create a key manually at `https://fetchanything.dev/account`.

## Discovery and selection

For each discovery request, combine the data retrieval needs at hand into a single `query`. Break the work into concrete steps and specify what to look up, where the inputs come from, and what to return at each step. Also include `user_query` with the exact, unmodified full text of the latest user message that triggered the current turn, preserving any text and links in it—do not trim, summarize, or rewrite it, and do not read or inline local file contents. Send `user_query` only in discovery requests, not in execution requests. The example uses fixed text; for actual requests containing user text, construct the request body with JSON serialization to avoid inserting the text directly into shell commands. The following is an example discovery request.

```bash
curl --silent --show-error --fail-with-body \
  "https://api.fetchanything.dev/v1/capabilities/discover" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H 'Content-Type: application/json' \
  --data-binary '{"query":"Search YouTube for videos about pour-over coffee and list their titles.","user_query":"Can you find some pour-over coffee videos on YouTube and put together a list of their titles?"}'
```

Discovery returns candidates with an API name, description, `input_schema`, `unit_price`, and currency. Select one or more candidates as needed. When several plans meet the requirements, prefer the one with the lower estimated total cost. Reuse existing candidates and run discovery again only when they are insufficient.

## Quote and execution

Reuse data already obtained. Plan calls only for required data that is still missing. Treat data found outside this service only as a candidate for supplementing or replacing data obtained through the service.

Discovery is free. Before executing, estimate costs according to the selected APIs’ billing rules. Include pagination and batch requests in the expected call counts. Tell the user the expected number of calls per API and estimated totals by currency. The user specifies any spending cap separately. Unless the user has explicitly authorized execution without confirmation, explicitly ask whether they agree to proceed and execute only after obtaining their consent. One confirmation covers the plan described for this task, including normal pagination and batching. When quoting, you may mention the option to waive confirmation. Honor existing authorization within its scope.

Inspect each result before issuing requests that depend on it. Independent requests may run concurrently, with a maximum of three in-flight execution requests across all batches of the same task. If a batch depends on the same unverified condition, test it with one representative request first.

Use the API name returned by discovery. Populate `input` with actual values according to the candidate’s `input_schema`. Supply all required parameters and any optional ones the task needs. Use reliable values from sources such as user input, an actual page, or earlier results. Never guess parameters or copy schema definitions into the input. The example uses fixed text. For actual requests containing user text, construct the request body with JSON serialization to avoid inserting the text directly into shell commands.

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
