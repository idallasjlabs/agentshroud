#!/usr/bin/env bash
# setup-secrets.sh — Docker secrets manager for AgentShroud
#
# Subcommands:
#   store    — prompt for each secret and store in the credential backend
#   extract  — read all secrets from backend and write docker/secrets/<name>.txt
#   (none)   — backwards-compat interactive mode: prompt and write secret files directly
#
# Credential backend hierarchy (store writes to tier 1; get cascades all tiers):
#   1. macOS Keychain — dedicated agentshroud.keychain, never auto-locks (PRIMARY)
#   2. Linux secret-tool — libsecret/GNOME Keyring (PRIMARY on Linux)
#   3. 1Password CLI  — non-interactive fallback; uses "Agent Shroud Bot Credentials" vault
#   4. homedir        — ~/.agentshroud/secrets/*.txt (file fallback)
#
# Usage:
#   ./setup-secrets.sh                         # interactive, writes files directly (legacy)
#   ./setup-secrets.sh store                   # store ALL secrets in credential backend
#   ./setup-secrets.sh store --bot openclaw    # store only OpenClaw + shared secrets
#   ./setup-secrets.sh store --bot hermes      # store only Hermes + shared secrets
#   ./setup-secrets.sh extract                 # write ALL secret files from credential backend
#   ./setup-secrets.sh extract --bot openclaw  # write only OpenClaw + shared secret files
#   ./setup-secrets.sh extract --bot hermes    # write only Hermes + shared secret files
#   ./setup-secrets.sh migrate                 # one-time: pull secrets from 1Password → Keychain
#   ./setup-secrets.sh edge-init               # first-time: generate Inbound MCP Edge secrets
#   ./setup-secrets.sh edge-ensure             # pre-compose: restore or generate missing edge secret files (no prompts)
#   ./setup-secrets.sh help                    # show this message

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SECRETS_DIR="${AGENTSHROUD_SECRETS_DIR:-${SCRIPT_DIR}/secrets}"

# ── Credential backend detection ──────────────────────────────────────────────
# AGENTSHROUD_SECRET_BACKEND env var always wins.
# On macOS the dedicated agentshroud.keychain is primary — it never auto-locks
# so it works over SSH without prompts. 1Password is a cascade fallback only.
SECRETS_HOME_DIR="${HOME}/.agentshroud/secrets"

detect_backend() {
    if [[ "$(uname)" == "Darwin" ]]; then
        echo "keychain"
    elif command -v secret-tool &>/dev/null; then
        echo "secretstore"
    elif [[ -d "${SECRETS_HOME_DIR}" ]]; then
        echo "homedir"
    else
        echo "prompt"
    fi
}

BACKEND="${AGENTSHROUD_SECRET_BACKEND:-$(detect_backend)}"
# 1Password vault containing AgentShroud secrets. Override with AGENTSHROUD_OP_VAULT.
# Per-host item: "AgentShroud - <hostname> [<user>]". Override with AGENTSHROUD_OP_ITEM.
OP_VAULT="${AGENTSHROUD_OP_VAULT:-Agent Shroud Bot Credentials}"

# ── macOS dedicated Keychain helpers ──────────────────────────────────────────
# Uses a separate agentshroud.keychain (never auto-locks) so SSH/headless runs
# never need a TTY or 1Password approval.
AGENTSHROUD_KC="agentshroud.keychain"
KEYCHAIN_PASS_FILE="${HOME}/.config/agentshroud/keychain.pass"

ensure_keychain() {
    [[ "$(uname)" != "Darwin" ]] && return 0
    local kc_db="${HOME}/Library/Keychains/agentshroud.keychain-db"

    # Generate a random password for the keychain on first run.
    if [[ ! -f "$KEYCHAIN_PASS_FILE" ]]; then
        mkdir -p "$(dirname "$KEYCHAIN_PASS_FILE")"
        python3 -c "import secrets; print(secrets.token_hex(32), end='')" > "$KEYCHAIN_PASS_FILE"
        chmod 600 "$KEYCHAIN_PASS_FILE"
    fi
    local kc_pass
    kc_pass="$(cat "$KEYCHAIN_PASS_FILE")"

    if [[ ! -f "$kc_db" ]]; then
        security create-keychain -p "$kc_pass" "$AGENTSHROUD_KC" 2>/dev/null
        # No -l or -u flags → keychain never auto-locks (required for headless SSH).
        security set-keychain-settings "$AGENTSHROUD_KC" 2>/dev/null
        # Append to user search list without removing existing keychains.
        local current_kcs
        current_kcs=$(security list-keychains -d user | tr -d '"' | xargs)
        # shellcheck disable=SC2086
        security list-keychains -d user -s $current_kcs "$kc_db" 2>/dev/null
        echo "  [keychain] Created ${AGENTSHROUD_KC} (never auto-locks)" >&2
    fi

    # Unlock is idempotent — safe to call when already unlocked.
    security unlock-keychain -p "$kc_pass" "$AGENTSHROUD_KC" 2>/dev/null || true
}

keychain_store() {
    local name="$1" value="$2"
    ensure_keychain
    # -U: update if exists; -A: no per-access approval (required for headless SSH).
    security add-generic-password -U -A \
        -s "agentshroud" -a "${name}" -w "${value}" \
        "${AGENTSHROUD_KC}" 2>/dev/null
}

keychain_get() {
    local name="$1"
    security find-generic-password -s "agentshroud" -a "${name}" -w \
        "${AGENTSHROUD_KC}" 2>/dev/null || true
}

# ── 1Password non-interactive fallback ────────────────────────────────────────
# op_get tries several field-label variants to handle the inconsistencies in
# the "Agent Shroud Bot Credentials" vault (e.g. openai+api_key vs openai_api_key).
# Secrets whose canonical home is a DEDICATED 1Password item rather than a
# field on the per-host "AgentShroud - <host> [<user>]" item that op_get()
# otherwise searches.
#
# Why this exists (2026-09-15): scripts/asb's setup_ephemeral_secrets() WIPES
# ~/.agentshroud/.asb-secrets on every `asb up` and repopulates it from this
# backend. So a value hand-written into that directory survives exactly until
# the next upgrade, then silently disappears — which is what happened to the
# Feedbin credentials and broke the Daily Brief podcast. Writing the files
# directly fixes a morning; mapping them here fixes it permanently, on every
# machine signed into 1Password, with no dependence on the local keychain
# (and therefore none of the `security add-generic-password -A` ACL widening
# that path requires).
#
# Add an entry when a credential already lives in its own 1Password item.
# VERIFY the item and field names against `op item get <item> --vault <vault>`
# before adding — a wrong ref fails closed and silently, which looks exactly
# like "no credential" and costs a morning to diagnose. Do not guess.
#
# Override the whole mechanism with AGENTSHROUD_OP_REF_<UPPERCASE_NAME>.
op_ref_for() {
    local name="$1"
    # Per-secret env override always wins: AGENTSHROUD_OP_REF_FEEDBIN_EMAIL=...
    local override_var override
    override_var="AGENTSHROUD_OP_REF_$(printf '%s' "$name" | tr '[:lower:]' '[:upper:]')"
    override="${!override_var:-}"
    if [[ -n "$override" ]]; then printf '%s' "$override"; return 0; fi

    local vault="${AGENTSHROUD_OP_BOT_VAULT:-Agent Shroud Bot Credentials}"
    case "$name" in
        # Verified working 2026-09-15 via `op read` on the prod host.
        feedbin_email)    printf 'op://%s/Feedbin/username' "$vault" ;;
        feedbin_password) printf 'op://%s/Feedbin/password' "$vault" ;;
        # Same dedicated item docker/scripts/start-agentshroud.sh already reads
        # directly for OpenClaw's own Brave key load — reused here (not
        # guessed) so Hermes and any other op_get() caller resolve it too,
        # instead of falling through to the fuzzy per-host generic-item lookup
        # below, which doesn't have this field (observed 2026-09-16: Hermes
        # "online" notification listed brave_api_key as missing).
        brave_api_key)    printf 'op://%s/6j6ij5tzld6kobvit5tk6ufrhq/brave search api key' "$vault" ;;
        # Verified by the owner 2026-12-17 (names only): item "Podcastindex",
        # id used because the field labels contain spaces.
        podcastindex_api_key)    printf 'op://%s/j3rv3dwwbtro7zsov4wplipe7a/api key' "$vault" ;;
        podcastindex_api_secret) printf 'op://%s/j3rv3dwwbtro7zsov4wplipe7a/api secret' "$vault" ;;
        *) return 1 ;;
    esac
}

# Run op with a hard time limit and no stdin. Under launchd/tmux the
# 1Password app-integration approval has nobody to answer it and op blocks
# indefinitely (2026-11-16 prod: 18 min per secret in the Sunday preflight).
# A timeout fails like any other op error, i.e. "1Password unavailable".
op_bounded() {
    local secs="${AGENTSHROUD_OP_TIMEOUT:-10}"
    if command -v timeout &>/dev/null; then
        timeout "$secs" op "$@" </dev/null
    elif command -v gtimeout &>/dev/null; then
        gtimeout "$secs" op "$@" </dev/null
    else
        perl -e 'alarm shift; exec @ARGV or exit 127' "$secs" op "$@" </dev/null
    fi
}

# op_available: is 1Password signed in and answering? Runs in a $(...)
# subshell per secret, so "op is down" is kept in OP_STATE_DIR (set by
# dispatch) to pay the timeout once per run, not once per secret (2026-11-16
# prod: extract hung 07:26-09:08).
op_available() {
    command -v op &>/dev/null || return 1
    [[ -n "${OP_STATE_DIR:-}" && -e "$OP_STATE_DIR/unavailable" ]] && return 1
    if ! op_bounded account list &>/dev/null; then
        [[ -n "${OP_STATE_DIR:-}" ]] && : > "$OP_STATE_DIR/unavailable"
        return 1
    fi
}

# op_get_exact NAME: the value behind NAME's exact op_ref_for() mapping, or
# nothing (no mapping, 1Password unreachable, or an empty read).
op_get_exact() {
    local name="$1" ref
    ref="$(op_ref_for "$name")" || return 0
    op_available || return 0
    op_bounded read "$ref" 2>/dev/null || true
}

op_get() {
    local name="$1"
    op_available || return 0

    local val
    # Dedicated-item refs first — these are exact, so prefer them over the
    # fuzzy field-name guessing below.
    val="$(op_get_exact "$name")"
    [[ -n "$val" ]] && { echo "$val"; return; }

    local item="${AGENTSHROUD_OP_ITEM:-AgentShroud - $(hostname -s) [$(id -un)]}"
    # Try exact canonical name.
    val=$(op_bounded item get "$item" --vault "$OP_VAULT" --fields "$name" 2>/dev/null || true)
    [[ -n "$val" ]] && { echo "$val"; return; }
    # Try with + instead of _ (e.g. openai+api_key).
    val=$(op_bounded item get "$item" --vault "$OP_VAULT" --fields "${name//_/+}" 2>/dev/null || true)
    [[ -n "$val" ]] && { echo "$val"; return; }
    # Try with space instead of _ (e.g. "gateway password", "ssh key").
    val=$(op_bounded item get "$item" --vault "$OP_VAULT" --fields "${name//_/ }" 2>/dev/null || true)
    [[ -n "$val" ]] && echo "$val" || true
}

# ── Backend primitives ─────────────────────────────────────────────────────────
store_secret() {
    local name="$1" value="$2"
    case "$BACKEND" in
        keychain)
            keychain_store "${name}" "${value}"
            ;;
        secretstore)
            secret-tool store --label="agentshroud-${name}" service agentshroud key "${name}" <<< "${value}"
            ;;
        homedir)
            mkdir -p "${SECRETS_HOME_DIR}"
            chmod 700 "${SECRETS_HOME_DIR}"
            printf '%s' "$value" > "${SECRETS_HOME_DIR}/${name}.txt"
            chmod 600 "${SECRETS_HOME_DIR}/${name}.txt"
            ;;
        prompt)
            mkdir -p "${SECRETS_DIR}"
            printf '%s' "$value" > "${SECRETS_DIR}/${name}.txt"
            chmod 600 "${SECRETS_DIR}/${name}.txt"
            ;;
        1password)
            # Explicit override only — never auto-detected as primary.
            op item edit "AgentShroud" "${name}[password]=${value}" --vault "$OP_VAULT" 2>/dev/null \
            || op item create \
                --category login \
                --title "AgentShroud" \
                --vault "$OP_VAULT" \
                "username=${name}" \
                "password=${value}"
            ;;
    esac
}

# get_secret cascades through all tiers: Keychain → secret-tool → 1Password → file.
# This order guarantees prompt-free reads over SSH once the Keychain is populated.
#
# Exception, Tier 0: a secret with an EXACT op_ref_for() mapping reads
# 1Password first whenever it is reachable, and refreshes a differing Keychain
# copy. Otherwise a key replaced in 1Password stays hidden behind the old
# Keychain copy forever (2026-12-15: the PodcastIndex key). Unreachable
# 1Password (headless, not signed in) falls through to the Keychain as before.
# The fuzzy per-host item lookup never gets this precedence: it once returned
# a masked-field placeholder instead of a value (2026-09-16).
get_secret() {
    local name="$1"
    local val kc

    # Tier 0: exact 1Password mapping, when 1Password answers.
    val="$(op_get_exact "$name")"
    if [[ -n "$val" ]]; then
        if [[ "$(uname)" == "Darwin" ]]; then
            ensure_keychain
            kc="$(keychain_get "$name")"
            if [[ "$kc" != "$val" ]]; then
                keychain_store "$name" "$val" \
                    && echo "  [refreshed] ${name}: Keychain copy updated from 1Password (value not shown)" >&2
            fi
        fi
        echo "$val"
        return
    fi

    # Tier 1: macOS dedicated Keychain (always unlocked, no TTY needed).
    if [[ "$(uname)" == "Darwin" ]]; then
        ensure_keychain
        val=$(keychain_get "$name")
        [[ -n "$val" ]] && { echo "$val"; return; }
    fi

    # Tier 2: Linux secret-tool (libsecret).
    if command -v secret-tool &>/dev/null; then
        val=$(secret-tool lookup service agentshroud key "$name" 2>/dev/null || true)
        [[ -n "$val" ]] && { echo "$val"; return; }
    fi

    # Tier 3: 1Password non-interactive fallback (skipped if op not signed in).
    val=$(op_get "$name")
    [[ -n "$val" ]] && { echo "$val"; return; }

    # Tier 4: plain file fallback.
    case "$BACKEND" in
        homedir) cat "${SECRETS_HOME_DIR}/${name}.txt" 2>/dev/null || true ;;
        prompt)  cat "${SECRETS_DIR}/${name}.txt" 2>/dev/null || true ;;
    esac
}

# Extract the last non-empty line from stdin.
# Handles garbled multi-line blobs stored before the 017e7bd write-path fix —
# e.g. Keychain/homedir entries that captured TUI output (label + asterisks +
# real value) via $(read_secret_masked). The real secret is always on the last
# non-empty line; for clean single-line values the output is identical.
normalize_secret() {
    awk 'NF {last=$0} END {print last}'
}

# BEGIN write-secret-file
# Write a secret value to its file atomically (temp file in the same dir,
# then rename) so an interrupted run never leaves a truncated or empty file
# in place of a good one, and never replace a non-empty file with an empty
# value. 2026-10-16 prod: a killed `extract` left 0-byte secret files behind.
write_secret_file() {
    local out="$1" value="$2" tmp
    if [[ -z "$value" ]]; then
        if [[ -s "$out" ]]; then
            echo "  [preserved] $(basename "$out" .txt) — empty value would have overwritten a non-empty file"
        fi
        return 0
    fi
    tmp="$(mktemp "${out}.XXXXXX")"
    printf '%s' "$value" > "$tmp"
    chmod 600 "$tmp"
    mv -f "$tmp" "$out"
    chmod 600 "$out"
}
# END write-secret-file

# ── Masked interactive reader ──────────────────────────────────────────────────
read_secret_masked() {
    local prompt="$1" optional="${2:-}"
    local value="" char
    # All display output (prompt, asterisks, newlines) goes to /dev/tty so that
    # callers using value="$(read_secret_masked ...)" only capture the actual secret.
    echo "" > /dev/tty
    if [[ "$optional" == "optional" ]]; then
        printf "  → %s (press Enter to skip): " "$prompt" > /dev/tty
    else
        printf "  → %s: " "$prompt" > /dev/tty
    fi
    while IFS= read -r -s -n1 char; do
        if [[ "$char" == $'\0' || "$char" == $'\n' ]]; then
            break
        elif [[ "$char" == $'\177' || "$char" == $'\b' ]]; then
            if [[ ${#value} -gt 0 ]]; then
                value="${value%?}"
                printf '\b \b' > /dev/tty
            fi
        else
            value+="$char"
            printf '*' > /dev/tty
        fi
    done
    printf '\n' > /dev/tty
    if [[ -z "$value" ]]; then
        if [[ "$optional" == "optional" ]]; then
            echo "" > /dev/tty
            return
        fi
        echo "Error: value required." >&2
        exit 1
    fi
    printf '%s' "$value"
}

read_secret_plain() {
    local prompt="$1" optional="${2:-}"
    local value
    echo ""
    if [[ "$optional" == "optional" ]]; then
        read -rp "  → $prompt (press Enter to skip): " value || true
    else
        read -rp "  → $prompt: " value
        if [[ -z "$value" ]]; then
            echo "Error: value required." >&2
            exit 1
        fi
    fi
    printf '%s' "${value:-}"
}

# ── Secret definitions ─────────────────────────────────────────────────────────
# Format: "name|prompt|masked|optional|bot"
# masked:   yes = mask input with asterisks
# optional: yes = skip if empty (Enter to skip)
# bot:      all      = applies to all bots (shared infrastructure)
#           openclaw = applies only to OpenClaw
#           hermes   = applies only to Hermes
#
# Use --bot openclaw or --bot hermes with store/extract to limit the operation
# to a single bot's secrets plus all shared ("all") secrets.
declare -a SECRET_DEFS=(
    "anthropic_oauth_token|Claude OAuth token (sk-ant-oat01-...)|yes|no|all"
    "openai_api_key|OpenAI API key|yes|yes|all"
    "google_api_key|Google API key|yes|yes|all"
    "1password_bot_email|1Password account email|no|yes|all"
    "1password_bot_master_password|1Password master password|yes|yes|all"
    "1password_bot_secret_key|1Password secret key (A3-...)|yes|yes|all"
    "telegram_bot_token_production|Telegram bot token (production, OpenClaw)|yes|no|openclaw"
    "telegram_bot_token_marvin|Telegram bot token (marvin dev, OpenClaw)|yes|yes|openclaw"
    "telegram_bot_token_trillian|Telegram bot token (trillian dev, OpenClaw)|yes|yes|openclaw"
    "telegram_bot_token_rpi|Telegram bot token (rpi dev, OpenClaw)|yes|yes|openclaw"
    "slack_bot_token|OpenClaw Slack bot token (xoxb-...)|yes|yes|openclaw"
    "slack_signing_secret|OpenClaw Slack signing secret|yes|yes|openclaw"
    "slack_app_token|OpenClaw Slack app token (xapp-...)|yes|yes|openclaw"
    # Hermes Agent secrets (v1.1.0 — second bot)
    "hermes_telegram_bot_token|Hermes Telegram bot token (@agentshroud_hermes_bot)|yes|yes|hermes"
    "hermes_telegram_bot_token_marvin|Hermes Telegram bot token (marvin dev, @agentshroud_marvin_hermes_bot)|yes|yes|hermes"
    "slack_bot_token_hermes|Hermes Slack bot token (xoxb-...)|yes|yes|hermes"
    "slack_app_token_hermes|Hermes Slack app token (xapp-...)|yes|yes|hermes"
    "brave_api_key|Brave Search API key (shared with all bots)|yes|yes|all"
    "hermes_api_key|Hermes OpenAI API server key (random hex)|yes|yes|hermes"
    "github_pat|GitHub Personal Access Token (for Hermes GitHub MCP)|yes|yes|hermes"
    # These five were declared as expected/mounted secrets by
    # docker/bots/hermes/start.sh:264 and run-standalone.sh:80-86, but had no
    # definition here — so `setup-secrets.sh store` never prompted for them and
    # `extract` never wrote them. They could not be populated through any
    # supported path, which is why Hermes reported them permanently missing and
    # the Feedbin-backed "Breaking AI News" cron failed every run with
    # "feedbin.py: no credentials".
    "hermes_healthchecks_url|Hermes healthchecks.io ping URL|yes|yes|hermes"
    "feedbin_email|Feedbin account email (for the news-digest crons)|no|yes|hermes"
    "feedbin_password|Feedbin account password|yes|yes|hermes"
    "podcastindex_api_key|Podcast Index API key|yes|yes|hermes"
    "podcastindex_api_secret|Podcast Index API secret|yes|yes|hermes"
    # Tagged Tailscale auth key for the Inbound MCP Edge's dedicated Funnel node
    # (docker-compose.yml agentshroud-edge-funnel). Used once, at first login.
    "edge_funnel_authkey|Tailscale auth key for the edge Funnel node (tskey-auth-..., tagged)|yes|yes|all"
    # Obsidian Local REST API key for the edge's vault_* tools (gateway only).
    "obsidian_api_key|Obsidian Local REST API key (vault_* edge tools)|yes|yes|all"
)

# ── Inbound MCP Edge secrets (SCRUM-215) ───────────────────────────────────────
# edge_signing_key  EC P-256 PKCS#8 PEM — the gateway's ES256 JWT signing key.
#                   Multi-line; mounted into the gateway ONLY, never the edge.
# edge_gateway_token  48 random bytes, base64 — the edge→gateway service token.
#
# Deliberately NOT in SECRET_DEFS: both are generated (`edge-init`), never typed,
# and a PEM cannot survive the single-line paths SECRET_DEFS values take
# (read_secret_masked, `security -w` output, secret-tool, 1Password fields,
# normalize_secret's last-line rule). In every backend each is stored as ONE
# line, "b64:<base64 of the file>"; extract decodes it back to the exact file.
# A raw value without the prefix (e.g. a hand-placed PEM in the file backend) is
# accepted as-is. Values are never echoed and never passed in argv to another
# process: generation writes straight to files under umask 077, and backend
# writes go through stdin (`security -i`, `secret-tool store`).
EDGE_SECRET_NAMES=(edge_signing_key edge_gateway_token)
EDGE_B64_PREFIX="b64:"

# Decode a stored edge secret (stdin) to its file content (stdout).
edge_decode_value() {
    local raw
    raw="$(cat)"
    if [[ "$raw" == "${EDGE_B64_PREFIX}"* ]]; then
        printf '%s' "${raw#"${EDGE_B64_PREFIX}"}" | tr -d ' \r\n' | openssl base64 -d -A
    elif [[ "$raw" == *"-----BEGIN "* ]]; then
        printf '%s' "$raw"
    else
        printf '%s' "$raw" | normalize_secret
    fi
}

# 0 if <file> holds a valid value for edge secret <name>. Prints nothing secret:
# the key check inspects only the derived PUBLIC key.
edge_validate_file() {
    local name="$1" file="$2"
    [[ -s "$file" ]] || return 1
    case "$name" in
        edge_signing_key)
            # PKCS#8 armour, split so private-key scanners don't flag this line.
            grep -q -- "-----BEGIN PRIVATE"" KEY-----" "$file" || return 1
            openssl pkey -in "$file" -pubout 2>/dev/null \
                | openssl pkey -pubin -noout -text 2>/dev/null \
                | grep -Eq 'P-256|prime256v1'
            ;;
        edge_gateway_token)
            [[ "$(tr -d ' \r\n' < "$file" | wc -c | tr -d ' ')" -ge 32 ]]
            ;;
        *) return 1 ;;
    esac
}

# Store edge secret <name> from <file> in the credential backend via stdin only.
edge_store_from_file() {
    local name="$1" file="$2" encoded readback
    encoded="${EDGE_B64_PREFIX}$(openssl base64 -A < "$file")"
    case "$BACKEND" in
        keychain)
            ensure_keychain
            # `security -i` reads commands from stdin, so the value never
            # appears in any process's argv (unlike `-w <value>`). base64 has
            # no spaces or quotes, so it is a single safe token.
            printf 'add-generic-password -U -A -s agentshroud -a %s -w %s %s\n' \
                "$name" "$encoded" "$AGENTSHROUD_KC" | security -i >/dev/null 2>&1 || true
            readback="$(keychain_get "$name")"
            ;;
        secretstore)
            printf '%s' "$encoded" \
                | secret-tool store --label="agentshroud-${name}" service agentshroud key "$name"
            readback="$(secret-tool lookup service agentshroud key "$name" 2>/dev/null || true)"
            ;;
        homedir)
            ( umask 077; mkdir -p "${SECRETS_HOME_DIR}"; printf '%s' "$encoded" > "${SECRETS_HOME_DIR}/${name}.txt" )
            readback="$(cat "${SECRETS_HOME_DIR}/${name}.txt" 2>/dev/null || true)"
            ;;
        prompt)
            # The generated file in SECRETS_DIR is itself this backend's store.
            return 0
            ;;
        *)
            echo "  [not stored] ${name} — backend '${BACKEND}' only accepts values in argv;" \
                 "store ${file} in it by hand (e.g. 1Password document)" >&2
            return 1
            ;;
    esac
    if [[ "$readback" != "$encoded" ]]; then
        echo "  [FAILED] ${name} — backend ${BACKEND} did not return the stored value" >&2
        return 1
    fi
    echo "  [stored] ${name} → ${BACKEND} (read back and verified)"
}

# edge-init: first-time generation. Idempotent — an edge secret that already
# exists in the backend or as a non-empty file is left untouched.
cmd_edge_init() {
    command -v openssl &>/dev/null || { echo "edge-init needs openssl on PATH" >&2; return 1; }
    mkdir -p "${SECRETS_DIR}"
    local name out tmp existing rc=0
    for name in "${EDGE_SECRET_NAMES[@]}"; do
        out="${SECRETS_DIR}/${name}.txt"
        existing="$(get_secret "$name" 2>/dev/null || true)"
        if [[ -n "$existing" || -s "$out" ]]; then
            echo "  [exists] ${name} — left unchanged (delete it from the backend and ${out} to regenerate)"
            continue
        fi
        tmp="$(mktemp "${out}.XXXXXX")"
        if [[ "$name" == "edge_signing_key" ]]; then
            ( umask 077
              openssl ecparam -name prime256v1 -genkey -noout 2>/dev/null \
                  | openssl pkcs8 -topk8 -nocrypt > "$tmp" )
        else
            ( umask 077; openssl rand -base64 48 | tr -d '\n' > "$tmp" )
        fi
        if ! edge_validate_file "$name" "$tmp"; then
            rm -f "$tmp"
            echo "  [FAILED] ${name} — generated value did not validate" >&2
            rc=1
            continue
        fi
        chmod 600 "$tmp"
        mv -f "$tmp" "$out"
        echo "  [generated] ${name} → ${out} (mode 600, value not shown)"
        edge_store_from_file "$name" "$out" || rc=1
    done
    return "$rc"
}

# extract for the edge secrets: decode and validate before writing.
extract_edge_secrets() {
    local name out tmp value
    for name in "${EDGE_SECRET_NAMES[@]}"; do
        out="${SECRETS_DIR}/${name}.txt"
        value="$(get_secret "$name" | edge_decode_value)"
        if [[ -z "$value" ]]; then
            echo "  [skipped] $name — not stored (optional; generate with: $0 edge-init)"
            continue
        fi
        tmp="$(mktemp "${out}.XXXXXX")"
        chmod 600 "$tmp"
        printf '%s\n' "$value" > "$tmp"
        if ! edge_validate_file "$name" "$tmp"; then
            rm -f "$tmp"
            echo "  [invalid] $name — stored value is not a valid ${name}; file left unchanged" >&2
            continue
        fi
        mv -f "$tmp" "$out"
        echo "  [written] $out"
    done
}

# edge-ensure: make sure both edge secret FILES exist and are valid before any
# `docker compose` run. The gateway lists both secrets in every deployment mode,
# so a missing file fails `compose up` (and then the rollback) even when the edge
# is off — the 2026-11-15 prod abort (exit 50). Non-interactive and safe to run
# unattended: a valid file is left alone; otherwise the backend's value is used
# when it has a valid one; otherwise a fresh value is generated into the file
# only. It never writes to a backend (keychain writes can prompt); run edge-init
# to persist a generated value. Values are never printed.
cmd_edge_ensure() {
    command -v openssl &>/dev/null || { echo "edge-ensure needs openssl on PATH" >&2; return 1; }
    mkdir -p "${SECRETS_DIR}"
    local name out tmp value rc=0
    for name in "${EDGE_SECRET_NAMES[@]}"; do
        out="${SECRETS_DIR}/${name}.txt"
        if edge_validate_file "$name" "$out"; then
            echo "  [ok] ${name}"
            continue
        fi
        tmp="$(mktemp "${out}.XXXXXX")"
        chmod 600 "$tmp"
        value="$(get_secret "$name" 2>/dev/null | edge_decode_value 2>/dev/null || true)"
        if [[ -n "$value" ]]; then
            printf '%s\n' "$value" > "$tmp"
            if edge_validate_file "$name" "$tmp"; then
                mv -f "$tmp" "$out"
                echo "  [restored] ${name} → ${out} (from ${BACKEND}, value not shown)"
                continue
            fi
            echo "  [invalid] ${name} — backend value is not a valid ${name}; generating a new one" >&2
        fi
        if [[ "$name" == "edge_signing_key" ]]; then
            ( umask 077
              openssl ecparam -name prime256v1 -genkey -noout 2>/dev/null \
                  | openssl pkcs8 -topk8 -nocrypt > "$tmp" )
        else
            ( umask 077; openssl rand -base64 48 | tr -d '\n' > "$tmp" )
        fi
        if ! edge_validate_file "$name" "$tmp"; then
            rm -f "$tmp"
            echo "  [FAILED] ${name} — generated value did not validate" >&2
            rc=1
            continue
        fi
        mv -f "$tmp" "$out"
        echo "  [generated] ${name} → ${out} (file only, value not shown; run edge-init to store it)"
    done
    edge_ensure_optional_file obsidian_api_key || rc=1
    # Same pre-compose contract (compose lists it for the gateway and the
    # agents in every mode), so every edge-ensure caller (scripts/asb,
    # sunday-upgrade-apply.sh) also guarantees the agent credential.
    cmd_agent_token_ensure || rc=1
    return "$rc"
}

# ── gateway_agent_token (SCRUM-869) ────────────────────────────────────────────
# The agent-scoped gateway credential, mounted into the agent containers in
# place of gateway_password. The gateway accepts it only on the agent route
# allowlist (gateway/ingest_api/auth.py AGENT_ROUTE_ALLOWLIST). Generated
# locally like gateway_password: 32 random bytes, hex, written under umask 077,
# mode 600, never printed. An existing non-empty file is never overwritten, and
# a value identical to gateway_password is replaced (the gateway would refuse it).
AGENT_TOKEN_NAME="gateway_agent_token"

cmd_agent_token_ensure() {
    mkdir -p "${SECRETS_DIR}"
    local out="${SECRETS_DIR}/${AGENT_TOKEN_NAME}.txt"
    local owner="${SECRETS_DIR}/gateway_password.txt"
    local tmp
    if [[ -s "$out" ]]; then
        if [[ -s "$owner" ]] && cmp -s "$out" "$owner"; then
            echo "  [invalid] ${AGENT_TOKEN_NAME} equals gateway_password — generating a new one" >&2
        else
            echo "  [ok] ${AGENT_TOKEN_NAME}"
            return 0
        fi
    fi
    tmp="$(mktemp "${out}.XXXXXX")"
    chmod 600 "$tmp"
    ( umask 077; generate_gateway_password > "$tmp" ) || { rm -f "$tmp"; return 1; }
    if [[ "$(tr -d ' \r\n' < "$tmp" | wc -c | tr -d ' ')" -lt 32 ]]; then
        rm -f "$tmp"
        echo "  [FAILED] ${AGENT_TOKEN_NAME} — generated value too short" >&2
        return 1
    fi
    mv -f "$tmp" "$out"
    echo "  [generated] ${AGENT_TOKEN_NAME} → ${out} (mode 600, value not shown)"
}

# An optional gateway secret compose mounts from ./secrets/<name>.txt: the file
# must exist or a plain `compose up` fails (#659 regression, same class as the
# 2026-11-15 exit 50). A non-empty file is left alone; otherwise the backend's
# value fills it when it has one, else it stays empty (the feature stays off).
# Mode 600, value never printed, never written to a backend.
edge_ensure_optional_file() {
    local name="$1" out tmp value
    out="${SECRETS_DIR}/${name}.txt"
    if [[ -s "$out" ]]; then
        echo "  [ok] ${name}"
        return 0
    fi
    value="$(get_secret "$name" 2>/dev/null | tr -d '\r\n' || true)"
    tmp="$(mktemp "${out}.XXXXXX")" || return 1
    chmod 600 "$tmp"
    if [[ -n "$value" ]]; then
        printf '%s' "$value" > "$tmp"
        mv -f "$tmp" "$out"
        echo "  [restored] ${name} → ${out} (from ${BACKEND}, value not shown)"
    else
        mv -f "$tmp" "$out"
        echo "  [empty] ${name} → ${out} (not stored; feature off until set)"
    fi
}

# ── Bot filter helper ──────────────────────────────────────────────────────────
# Returns 0 (include) if the secret's bot tag matches the requested bot filter.
# BOT_FILTER="" or "all" → include everything.
# BOT_FILTER="openclaw" → include "openclaw" and "all" secrets.
# BOT_FILTER="hermes"   → include "hermes" and "all" secrets.
secret_matches_bot_filter() {
    local secret_bot="$1"
    local filter="${BOT_FILTER:-all}"
    [[ "$filter" == "all" ]] && return 0
    [[ "$secret_bot" == "all" ]] && return 0
    [[ "$secret_bot" == "$filter" ]] && return 0
    return 1
}

# ── gateway_password is auto-generated — not prompted ─────────────────────────
generate_gateway_password() {
    python3 -c "import secrets; print(secrets.token_hex(32), end='')"
}

# ── Subcommands ────────────────────────────────────────────────────────────────
cmd_store() {
    local bot_label="${BOT_FILTER:-all}"
    echo "╔═══════════════════════════════════════════╗"
    echo "║  AgentShroud — Store Secrets               ║"
    echo "║  Backend: ${BACKEND}$(printf '%*s' $((27 - ${#BACKEND})) '')║"
    [[ "$bot_label" != "all" ]] && echo "║  Bot filter: ${bot_label}$(printf '%*s' $((27 - ${#bot_label})) '')║"
    echo "╚═══════════════════════════════════════════╝"
    echo ""

    # Auto-generate gateway password
    gw_pass="$(generate_gateway_password)"
    store_secret "gateway_password" "$gw_pass"
    echo "  [stored] gateway_password (auto-generated)"

    for def in "${SECRET_DEFS[@]}"; do
        IFS='|' read -r name prompt masked optional secret_bot <<< "$def"
        # Skip secrets that don't match the bot filter
        secret_matches_bot_filter "${secret_bot:-all}" || continue
        if [[ "$masked" == "yes" ]]; then
            value="$(read_secret_masked "$prompt" "$optional")"
        else
            value="$(read_secret_plain "$prompt" "$optional")"
        fi
        if [[ -z "$value" && "$optional" == "yes" ]]; then
            echo "  [skipped] $name"
            continue
        fi
        store_secret "$name" "$value"
        echo "  [stored] $name"
    done

    echo ""
    echo "All secrets stored in backend: ${BACKEND}"
    echo "Run 'scripts/asb up' to start the stack (secrets extracted automatically)."
}

cmd_extract() {
    local bot_label="${BOT_FILTER:-all}"
    echo "╔═══════════════════════════════════════════╗"
    echo "║  AgentShroud — Extract Secrets             ║"
    echo "║  Backend: ${BACKEND}$(printf '%*s' $((27 - ${#BACKEND})) '')║"
    [[ "$bot_label" != "all" ]] && echo "║  Bot filter: ${bot_label}$(printf '%*s' $((27 - ${#bot_label})) '')║"
    echo "╚═══════════════════════════════════════════╝"
    echo ""

    mkdir -p "${SECRETS_DIR}"

    # Build list of (name, optional) pairs. gateway_password is always required.
    declare -a extract_defs=("gateway_password|no")
    for def in "${SECRET_DEFS[@]}"; do
        IFS='|' read -r name _ _ optional secret_bot <<< "$def"
        secret_matches_bot_filter "${secret_bot:-all}" || continue
        extract_defs+=("${name}|${optional}")
    done

    ok=true
    for entry in "${extract_defs[@]}"; do
        IFS='|' read -r name optional <<< "$entry"
        # The three 1Password bootstrap credentials (email/master password/
        # secret key for the "Agent Shroud Bot Credentials" account itself)
        # must NEVER be auto-resolved here. op_ref_for() has no dedicated ref
        # for them (circular: you need to already be signed in to fetch your
        # own sign-in credentials from 1Password), so get_secret()'s Tier 3
        # falls through to the fuzzy per-host generic-item field lookup —
        # and that generic item's own "1password_bot_email" field was found
        # to contain 1Password's own masked-field placeholder text instead of
        # a real email (root-caused 2026-09-16: broke op-wrapper.sh sign-in
        # for every container, including the Brave key load). Extracting this
        # value silently overwrote a hand-verified-correct canonical file with
        # that placeholder the very next time this command ran. These three
        # can ONLY be set correctly by a human (or copied from a host where
        # they're known-good, e.g. prod) — never by this extract loop.
        case "$name" in
            1password_bot_email|1password_bot_master_password|1password_bot_secret_key)
                echo "  [preserved] $name — bootstrap credential, never auto-extracted (see comment above)"
                continue
                ;;
        esac
        value="$(get_secret "$name" | normalize_secret)"
        if [[ -z "$value" ]]; then
            if [[ "$optional" == "yes" ]]; then
                echo "  [skipped] $name — not stored (optional)"
            else
                echo "  [missing] $name — not found in backend ${BACKEND}"
                ok=false
            fi
            continue
        fi
        out="${SECRETS_DIR}/${name}.txt"
        write_secret_file "$out" "$value"
        echo "  [written] $out"
    done

    # Inbound MCP Edge secrets are gateway infrastructure, not per-bot: only
    # an unfiltered extract (what scripts/asb runs) writes them.
    if [[ "$bot_label" == "all" ]]; then
        extract_edge_secrets
    fi

    echo ""
    if $ok; then
        echo "All required secrets extracted to ${SECRETS_DIR}/"
        echo "Next: scripts/asb up"
    else
        echo "Some secrets were missing. Run './docker/setup-secrets.sh store' to configure them."
        echo "The stack will start in degraded mode — unconfigured features will be disabled."
        return 1
    fi
}

# store-one NAME — prompt (masked) for one SECRET_DEFS entry and store only that.
# Unlike `store`, it does not regenerate gateway_password or touch any other
# secret, so adding a new credential never rotates an existing one.
cmd_store_one() {
    local want="${1:-}" def name prompt masked optional secret_bot value
    if [[ -z "$want" ]]; then
        echo "Usage: setup-secrets.sh store-one <name>" >&2
        return 2
    fi
    for def in "${SECRET_DEFS[@]}"; do
        IFS='|' read -r name prompt masked optional secret_bot <<< "$def"
        [[ "$name" == "$want" ]] || continue
        value="$(read_secret_masked "$prompt")"
        if [[ -z "$value" ]]; then
            echo "  [aborted] empty value — nothing stored" >&2
            return 1
        fi
        store_secret "$name" "$value"
        echo "  [stored] $name (backend: ${BACKEND})"
        return 0
    done
    echo "Unknown secret '$want' — not in SECRET_DEFS" >&2
    return 2
}

cmd_dump_op_refs() {
    # Prints "name=op://..." for every secret with a DEDICATED op_ref_for()
    # entry (the exact, non-fuzzy references gateway/ingest_api/main.py's
    # op-proxy allowlist must cover). Pure string construction -- no `op`
    # binary, no 1Password session, no network -- so this is safe to run in
    # CI on every PR, not just a live host. Exists so a test can assert every
    # printed ref passes _is_op_reference_allowed(); without this, a
    # dedicated ref and the gateway's allowlist can drift silently (observed
    # 2026-09-18: brave_api_key's ref never matched any allowlist pattern,
    # and nothing caught it until a live 403 in prod).
    declare -a names=("gateway_password")
    for def in "${SECRET_DEFS[@]}"; do
        IFS='|' read -r name _ _ _ _ <<< "$def"
        names+=("$name")
    done
    for name in "${names[@]}"; do
        if ref="$(op_ref_for "$name" 2>/dev/null)"; then
            printf '%s=%s\n' "$name" "$ref"
        fi
    done
}

cmd_interactive() {
    # Backwards-compat: original behaviour — prompt and write secret files directly.
    echo "╔═══════════════════════════════════════════╗"
    echo "║  AgentShroud — Docker Secrets Setup        ║"
    echo "╚═══════════════════════════════════════════╝"
    echo ""

    mkdir -p "${SECRETS_DIR}"
    cd "${SECRETS_DIR}"

    # Auto-generate gateway password
    generate_gateway_password > gateway_password.txt
    chmod 600 gateway_password.txt
    echo "  [ok] gateway_password.txt (auto-generated)"
    cmd_agent_token_ensure

    echo ""
    echo "── Required secrets ──"
    for def in "${SECRET_DEFS[@]}"; do
        IFS='|' read -r name prompt masked optional <<< "$def"
        out="${name}.txt"
        if [[ "$masked" == "yes" ]]; then
            value="$(read_secret_masked "$prompt" "$optional")"
        else
            value="$(read_secret_plain "$prompt" "$optional")"
        fi
        if [[ -z "$value" && "$optional" == "yes" ]]; then
            echo "  [skipped] $out"
            continue
        fi
        write_secret_file "$out" "$value"
        echo "  [ok] $out"
    done

    echo ""
    echo "── Validation ──"
    ok=true
    for f in anthropic_oauth_token.txt gateway_password.txt; do
        if [[ -f "$f" && -s "$f" ]]; then
            echo "  [ok] $f exists"
        else
            echo "  [MISSING] $f"
            ok=false
        fi
    done

    if $ok; then
        echo ""
        echo "All required secrets created."
        echo "Next: edit agentshroud.yaml and run docker compose up -d"
    else
        echo ""
        echo "Some secrets are missing. Re-run this script."
        exit 1
    fi
}

cmd_migrate() {
    if [[ "$(uname)" != "Darwin" ]]; then
        echo "migrate is macOS-only (dedicated Keychain). On Linux, run 'store' to populate secret-tool." >&2
        exit 1
    fi

    local item="${AGENTSHROUD_OP_ITEM:-AgentShroud - $(hostname -s) [$(id -un)]}"
    echo "╔═══════════════════════════════════════════╗"
    echo "║  AgentShroud — Migrate Secrets to Keychain ║"
    echo "╚═══════════════════════════════════════════╝"
    echo ""
    echo "  Reading from: 1Password vault '${OP_VAULT}'"
    echo "               item '${item}'"
    echo "  Writing to:   ${AGENTSHROUD_KC} (never auto-locks)"
    echo ""
    echo "  1Password may prompt for approval once. After this migration,"
    echo "  all extract/deploy/restart runs will use the Keychain — no more prompts."
    echo ""

    ensure_keychain

    local all_names=("gateway_password")
    for def in "${SECRET_DEFS[@]}"; do
        IFS='|' read -r name _ _ _ _ <<< "$def"
        all_names+=("$name")
    done

    local migrated=0 missing=0
    for name in "${all_names[@]}"; do
        local val
        val=$(op_get "$name")
        if [[ -n "$val" ]]; then
            keychain_store "$name" "$val"
            echo "  [migrated] $name"
            migrated=$((migrated + 1))
        else
            echo "  [missing]  $name — not found in 1Password (run 'store' to add manually)"
            missing=$((missing + 1))
        fi
    done

    echo ""
    echo "Migration complete: ${migrated} migrated, ${missing} not found in 1Password."
    if [[ $missing -gt 0 ]]; then
        echo ""
        echo "For missing secrets, run: ./docker/setup-secrets.sh store"
        echo "to enter them and store directly in the Keychain."
    fi
    echo ""
    echo "From now on, './docker/setup-secrets.sh extract' runs prompt-free over SSH."
}

cmd_help() {
    cat <<'EOF'
setup-secrets.sh — Docker secrets manager for AgentShroud

Usage:
  ./setup-secrets.sh                         Interactive mode: prompt and write files directly
  ./setup-secrets.sh store                   Store ALL secrets in credential backend
  ./setup-secrets.sh store --bot openclaw    Store only OpenClaw + shared secrets
  ./setup-secrets.sh store --bot hermes      Store only Hermes + shared secrets
  ./setup-secrets.sh store-one <name>        Store ONE secret (masked prompt); touches no other secret
  ./setup-secrets.sh extract                 Extract ALL secrets → docker/secrets/*.txt
  ./setup-secrets.sh extract --bot openclaw  Extract only OpenClaw + shared secret files
  ./setup-secrets.sh extract --bot hermes    Extract only Hermes + shared secret files
  ./setup-secrets.sh migrate                 One-time: pull secrets from 1Password → Keychain
  ./setup-secrets.sh edge-init               First-time: generate the Inbound MCP Edge secrets
  ./setup-secrets.sh edge-ensure             Pre-compose: restore or generate missing edge secret files (no prompts)
                                             (edge_signing_key EC P-256 PEM, edge_gateway_token)
                                             into secrets/ (mode 600) and the backend; existing
                                             ones are never overwritten; values are never shown
                                             (also runs agent-token-ensure)
  ./setup-secrets.sh agent-token-ensure      Pre-compose: generate secrets/gateway_agent_token.txt
                                             (agent-scoped gateway credential, SCRUM-869) if
                                             missing; never overwrites, never shows the value
  ./setup-secrets.sh help                    Show this message

Bot values for --bot flag:
  openclaw   OpenClaw (primary bot) secrets only + shared infra secrets
  hermes     Hermes agent secrets only + shared infra secrets
  all        All secrets (default when --bot is omitted)

Credential backend (store writes to tier 1; get cascades all tiers):
  1. keychain     macOS dedicated agentshroud.keychain (never auto-locks, works over SSH)
  2. secretstore  Linux secret-tool / libsecret
  3. 1password    1Password CLI — non-interactive fallback (no biometric prompt)
  4. homedir      ~/.agentshroud/secrets/*.txt — file fallback

Override auto-detection: AGENTSHROUD_SECRET_BACKEND=keychain|secretstore|homedir|prompt
Override 1Password vault: AGENTSHROUD_OP_VAULT="Agent Shroud Bot Credentials"
Override 1Password item:  AGENTSHROUD_OP_ITEM="AgentShroud - marvin [agentshroud-bot]"

Typical first-time setup (all bots, new machine):
  1. ./setup-secrets.sh migrate    # pull from 1Password → Keychain (approve once)
  2. ./setup-secrets.sh extract    # write *.txt files Docker mounts need
  3. docker compose -f docker/docker-compose.yml up -d

First-time setup without 1Password (store directly):
  1. ./setup-secrets.sh store      # enter secrets; stored in Keychain
  2. ./setup-secrets.sh extract    # write *.txt files
  3. docker compose ... up -d

From any SSH session after migration:
  ./setup-secrets.sh extract   # prompt-free; reads from Keychain
EOF
}

# ── Dispatch ───────────────────────────────────────────────────────────────────
# Guard allows tests to `source` this script to access helpers without triggering dispatch.
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    OP_STATE_DIR="$(mktemp -d)"
    trap 'rm -rf "$OP_STATE_DIR"' EXIT
    SUBCOMMAND="${1:-}"
    shift || true  # consume subcommand; remaining args parsed below
    # store-one takes a positional secret name, which the flag parser below rejects.
    STORE_ONE_NAME=""
    if [[ "$SUBCOMMAND" == "store-one" ]]; then
        STORE_ONE_NAME="${1:-}"
        shift || true
    fi

    # Parse optional --bot flag for store/extract subcommands.
    # Exported as BOT_FILTER so helper functions can read it.
    BOT_FILTER="all"
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --bot)
                shift
                BOT_FILTER="${1:-all}"
                case "$BOT_FILTER" in
                    openclaw|hermes|all) ;;
                    *)
                        echo "Invalid --bot value: '$BOT_FILTER'. Use: openclaw, hermes, all" >&2
                        exit 1
                        ;;
                esac
                shift
                ;;
            *)
                echo "Unknown argument: $1" >&2
                echo "Run './setup-secrets.sh help' for usage." >&2
                exit 1
                ;;
        esac
    done
    export BOT_FILTER

    case "$SUBCOMMAND" in
        store)   cmd_store ;;
        store-one) cmd_store_one "$STORE_ONE_NAME" ;;
        extract) cmd_extract ;;
        migrate) cmd_migrate ;;
        edge-init) cmd_edge_init ;;
        edge-ensure) cmd_edge_ensure ;;
        agent-token-ensure) cmd_agent_token_ensure ;;
        dump-op-refs) cmd_dump_op_refs ;;
        help|--help|-h) cmd_help ;;
        "")      cmd_interactive ;;
        *)
            echo "Unknown subcommand: $SUBCOMMAND" >&2
            echo "Run './setup-secrets.sh help' for usage." >&2
            exit 1
            ;;
    esac
fi
