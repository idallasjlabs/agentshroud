#!/bin/sh
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# /etc/cont-init.d/00-agentshroud-secrets.sh
#
# s6-overlay cont-init script — runs before any supervised service starts, as the
# hermes user (UID 10000) since SCRUM-846.
# Reads Docker secret files from /run/secrets/ and writes their values to
# /run/s6/container_environment/ so all supervised processes (dashboard, CMD) inherit
# them automatically via the with-contenv mechanism.
#
# This runs at priority 00 — before hermes' own 01-hermes-setup — so secrets are
# available from the very start of init.

set -eu

S6_ENV="/run/s6/container_environment"

inject() {
    local var="$1" file="$2"
    if [ -f "$file" ] && [ -s "$file" ]; then
        # Non-root (SCRUM-846): a secret file hermes cannot read must never be
        # injected as an empty value — `printf "$(cat ...)"` exits 0 even when
        # cat fails. Log it loudly and leave the variable unset instead.
        if ! [ -r "$file" ]; then
            echo "[agentshroud-secrets] ERROR: $var: $file exists but is not readable by uid $(id -u); not injected" >&2
            return 0
        fi
        # Write value without trailing newline (s6 env values must not have trailing \n)
        printf '%s' "$(cat "$file")" > "$S6_ENV/$var"
        echo "[agentshroud-secrets] Injected $var"
    else
        echo "[agentshroud-secrets] Skipped $var (secret file absent or empty)"
    fi
}

# Hermes Telegram bot token (separate from OpenClaw's token)
#
# AGENTSHROUD_HERMES_DISABLE_TELEGRAM=1 (set by run-standalone.sh from the launching
# shell) means: this container must never poll Telegram. Not mounting the secret is
# not enough on its own -- an earlier boot persisted the token into /opt/data/.env on
# the config volume, and Hermes's dotenv tier reads it back and starts the adapter
# anyway (observed 2026-10-16: "TELEGRAM_BOT_TOKEN not set" from start.sh, then
# "Connected to Telegram (polling mode)" from the adapter). Strip it here, before any
# supervised service starts.
if [ "${AGENTSHROUD_HERMES_DISABLE_TELEGRAM:-0}" = "1" ]; then
    echo "[agentshroud-secrets] AGENTSHROUD_HERMES_DISABLE_TELEGRAM=1 -- not injecting TELEGRAM_BOT_TOKEN"
    rm -f "$S6_ENV/TELEGRAM_BOT_TOKEN"
    if [ -f /opt/data/.env ] && grep -q '^TELEGRAM_BOT_TOKEN=' /opt/data/.env; then
        sed -i '/^TELEGRAM_BOT_TOKEN=/d' /opt/data/.env
        echo "[agentshroud-secrets] Removed persisted TELEGRAM_BOT_TOKEN from /opt/data/.env"
    fi
else
    inject TELEGRAM_BOT_TOKEN   /run/secrets/hermes_telegram_bot_token
fi

# Gateway auth token — needed by email_helper.sh to call /email/send-owner
inject GATEWAY_AUTH_TOKEN   /run/secrets/gateway_password

# Slack integration (optional — socket mode)
inject SLACK_BOT_TOKEN      /run/secrets/slack_bot_token_hermes
inject SLACK_APP_TOKEN      /run/secrets/slack_app_token_hermes

# Brave Search (optional — shared key)
inject BRAVE_API_KEY        /run/secrets/brave_api_key

# Anthropic API key (routed through gateway:8080 via ANTHROPIC_BASE_URL in compose)
inject ANTHROPIC_API_KEY    /run/secrets/anthropic_oauth_token

# OpenAI API key (routed through gateway:8080 via OPENAI_BASE_URL in compose).
# Without this, hermes' OpenAI client rebuild logs "missing OPENAI_API_KEY"
# warnings on every config reload even though all calls go via the gateway.
inject OPENAI_API_KEY       /run/secrets/openai_api_key

# Hermes OpenAI-compatible API server key (gates port 8642)
inject API_SERVER_KEY       /run/secrets/hermes_api_key

# Healthchecks.io dead-man's-switch ping URL (optional — item 2)
inject HERMES_HEALTHCHECKS_URL  /run/secrets/hermes_healthchecks_url

# GitHub Personal Access Token (for GitHub MCP server — optional)
inject GITHUB_TOKEN                 /run/secrets/github_pat
inject GITHUB_PERSONAL_ACCESS_TOKEN /run/secrets/github_pat

# Hermes runs as uid 10000; these paths can be created root-owned on a prior
# boot (e.g. auth.json, mcp.json written by a root container init step) or by
# a root `docker exec` session (.hermes_history — CLI history append fails with
# EACCES), causing EACCES on token refresh, MCP config reads, or CLI use.
# Reclaim ownership here.
for _f in /opt/data/auth.json /opt/data/mcp.json /opt/data/.local /opt/data/.cache \
          /opt/data/cron /opt/data/.hermes_history /opt/data/.crashwatch-state.json \
          /opt/data/skills/.hub; do
    [ -e "$_f" ] && chown -R 10000:10000 "$_f" 2>/dev/null || true
done
