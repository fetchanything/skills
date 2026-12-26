#!/bin/sh
# FetchAnything one-line setup: sign in with your browser to get an API key
# and write FETCHANYTHING_TOKEN to ~/.fetchanything/token.env (permissions 600).
#
#   curl -fsSL https://fetchanything.dev/setup.sh | sh
#   curl -fsSL https://fetchanything.dev/setup.sh | sh -s -- --force --name "Work laptop"
#
# Options:
#   --force        Replace an existing FETCHANYTHING_TOKEN without asking (backup is kept)
#   --no-browser   Do not try to open a browser; just print the link
#   --name LABEL   Label for the new API key (default: this machine's hostname)
#
# The script only needs curl. It never prints your API key.

main() {
  set -u
  API="${FETCHANYTHING_API:-https://api.fetchanything.dev}"
  CONSOLE="${FETCHANYTHING_SITE:-https://fetchanything.dev}"
  DIR="$HOME/.fetchanything"
  FILE="$DIR/token.env"
  FORCE=0
  BROWSER=1
  LABEL=""
  TMP=""

  while [ $# -gt 0 ]; do
    case "$1" in
      --force|-f) FORCE=1 ;;
      --no-browser) BROWSER=0 ;;
      --name) shift; LABEL="${1:-}" ;;
      --name=*) LABEL="${1#--name=}" ;;
      -h|--help) sed -n '2,13p' "$0" 2>/dev/null || true; return 0 ;;
      *) say "Unknown option: $1"; return 2 ;;
    esac
    shift
  done

  command -v curl >/dev/null 2>&1 || { say "Error: curl is required."; return 1; }
  trap 'cleanup' EXIT
  trap 'cleanup; say ""; say "Cancelled."; exit 130' INT TERM

  say ""
  say "FetchAnything setup"
  say "  Creates an API key in your browser and writes ONLY ~/.fetchanything/token.env (chmod 600)."
  say ""

  # 1. Decide about an existing token before asking the user to authorize anything.
  if [ -f "$FILE" ] && grep -Eq '^[[:space:]]*(export[[:space:]]+)?FETCHANYTHING_TOKEN=.+' "$FILE" 2>/dev/null; then
    if [ "$FORCE" -ne 1 ]; then
      if tty_ok; then
        printf '%s' "  $FILE already has FETCHANYTHING_TOKEN. Replace it? [y/N] " >/dev/tty
        read -r answer </dev/tty || answer=""
        case "$answer" in y|Y|yes|YES) ;; *) say "  Kept existing token."; return 0 ;; esac
      else
        say "  $FILE already has FETCHANYTHING_TOKEN."
        say "  Re-run with --force to replace it:"
        say "    curl -fsSL $CONSOLE/setup.sh | sh -s -- --force"
        return 1
      fi
    fi
  fi

  # 2. Start a browser authorization session.
  host=$( (hostname -s 2>/dev/null || uname -n 2>/dev/null || echo unknown) | tr -cd 'A-Za-z0-9._-' | cut -c1-40)
  label=$(printf '%s' "$LABEL" | tr -cd 'A-Za-z0-9 ._@()-' | cut -c1-30)
  request POST /v1/setup/device "{\"host\":\"$host\",\"name\":\"$label\",\"client\":\"setup.sh/2\"}" || return 1
  if [ "$STATUS" != "200" ]; then fail_from_body; return 1; fi
  device_code=$(json_str device_code)
  url=$(json_str verification_uri_complete)
  interval=$(json_num interval); [ -n "$interval" ] || interval=3
  expires=$(json_num expires_in); [ -n "$expires" ] || expires=600
  if [ -z "$device_code" ] || [ -z "$url" ]; then
    say "  Unexpected response from server. Please try again shortly."; return 1
  fi

  say "  Opening your browser to sign in and get your API key (\$1.00 free on first sign-in):"
  say ""
  say "    $url"
  say ""
  if [ "$BROWSER" -eq 1 ] && open_browser "$url"; then
    say "  Browser opened. Waiting for confirmation... (Ctrl+C to cancel)"
  else
    say "  Open the link above on any device (laptop or phone). Waiting... (Ctrl+C to cancel)"
  fi

  # 3. Poll until approved, denied, or expired.
  waited=0
  while :; do
    sleep "$interval"
    waited=$((waited + interval))
    request POST /v1/setup/token "{\"device_code\":\"$device_code\"}" || return 1
    if [ "$STATUS" = "200" ]; then
      state=$(json_str status)
      case "$state" in
        complete) break ;;
        slow_down) n=$(json_num interval); [ -n "$n" ] && interval="$n" ;;
        authorization_pending) ;;
        *) say "  Unexpected server state."; return 1 ;;
      esac
    else
      code=$(json_str code)
      case "$code" in
        access_denied) say ""; say "  x Authorization was denied in the browser."; return 1 ;;
        expired_token) say ""; say "  x Setup link expired. Run the command again."; return 1 ;;
        key_limit)
          say ""; say "  x Your account already has 10 active API keys."
          say "    Revoke an unused key at $CONSOLE/account?tab=keys — waiting to retry..."
          interval=5 ;;
        *) fail_from_body; return 1 ;;
      esac
    fi
    if [ "$waited" -ge "$expires" ]; then
      say ""; say "  x Timed out waiting for authorization. Run the command again."; return 1
    fi
  done

  key=$(json_str key)
  key_name=$(json_str key_name)
  email=$(json_str email)
  balance=$(json_num available_usd)
  case "$key" in fa_*) ;; *) say "  Unexpected key format received from server."; return 1 ;; esac

  # 4. Write ~/.fetchanything/token.env atomically with private permissions.
  umask 077
  mkdir -p "$DIR" && chmod 700 "$DIR" || { say "  Cannot create $DIR"; return 1; }
  TMP="$DIR/.token.env.$$"
  if [ -f "$FILE" ]; then
    backup="$FILE.bak.$(date +%Y%m%d%H%M%S)"
    cp -p "$FILE" "$backup" 2>/dev/null && chmod 600 "$backup" 2>/dev/null
    grep -Ev '^[[:space:]]*(export[[:space:]]+)?FETCHANYTHING_TOKEN=' "$FILE" > "$TMP" 2>/dev/null || : > "$TMP"
  else
    : > "$TMP"
  fi
  printf 'FETCHANYTHING_TOKEN=%s\n' "$key" >> "$TMP"
  chmod 600 "$TMP" && mv -f "$TMP" "$FILE" || { say "  Cannot write $FILE"; return 1; }
  TMP=""
  key=""

  say ""
  say "  ✓ Authorized as $email · balance \$${balance:-0}"
  say "  ✓ Wrote $FILE (permissions 600)"
  [ -n "${backup:-}" ] && say "    Previous file backed up to $backup (old key remains active until revoked)"
  say "    Key \"$key_name\" — manage or revoke at $CONSOLE/account?tab=keys"
  say ""
  say "  Next: give your agent the Skill URL:"
  say "    https://raw.githubusercontent.com/fetchanything/skills/main/skills/query-api/SKILL.md"
  say ""
}

say() { printf '%s\n' "$1"; }

cleanup() { [ -n "${TMP:-}" ] && rm -f "$TMP"; TMP=""; }

tty_ok() { [ -r /dev/tty ] && [ -w /dev/tty ] && { : </dev/tty; } 2>/dev/null; }

open_browser() {
  case "$(uname -s 2>/dev/null)" in
    Darwin) [ -z "${SSH_CONNECTION:-}" ] && open "$1" >/dev/null 2>&1 ;;
    Linux)
      if command -v wslview >/dev/null 2>&1; then wslview "$1" >/dev/null 2>&1
      elif [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ] && command -v xdg-open >/dev/null 2>&1; then xdg-open "$1" >/dev/null 2>&1
      else return 1; fi ;;
    MINGW*|MSYS*|CYGWIN*) command -v start >/dev/null 2>&1 && start "" "$1" >/dev/null 2>&1 || cmd.exe /c start "" "$1" >/dev/null 2>&1 ;;
    *) return 1 ;;
  esac
}

# request METHOD PATH JSON -> sets BODY and STATUS
request() {
  out=$(curl -sS --max-time 20 -X "$1" "$API$2" \
    -H 'Content-Type: application/json' -H 'Accept: application/json' \
    -H 'User-Agent: fetchanything-setup/2' \
    --data-binary "$3" -w '
%{http_code}' 2>&1) || { say "  Network error: $out"; return 1; }
  STATUS=$(printf '%s' "$out" | tail -n 1)
  BODY=$(printf '%s' "$out" | sed '$d')
  return 0
}

json_str() { printf '%s' "$BODY" | tr -d '\n' | sed -n 's/.*"'"$1"'"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1; }
json_num() { printf '%s' "$BODY" | tr -d '\n' | sed -n 's/.*"'"$1"'"[[:space:]]*:[[:space:]]*\(-\{0,1\}[0-9][0-9.]*\).*/\1/p' | head -n 1; }

fail_from_body() {
  msg=$(json_str message)
  say "  x Setup failed (HTTP $STATUS): ${msg:-unknown error}. Manual setup instructions: $CONSOLE/docs"
}

main "$@"
