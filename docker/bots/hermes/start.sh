#!/command/with-contenv sh
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# AgentShroud startup wrapper for Hermes Agent.
#
# Architecture note: This runs as the s6-overlay "main program" (CMD).
# main-wrapper.sh detects it as an executable and runs:
#   exec s6-setuidgid hermes /usr/local/bin/start-hermes.sh
# The with-contenv shebang populates env from /run/s6/container_environment/
# (including secrets injected by 00-agentshroud-secrets.sh).
#
# s6-setuidgid drops uid/gid to hermes (10000) but does NOT set HOME.
# with-contenv may have HOME=/root from the container init context.
# Override explicitly so Hermes writes lock files and state to /opt/data.

set -eu

# Ensure Hermes writes runtime state to the data volume, not /root
export HOME=/opt/data
export HERMES_HOME=/opt/data
export XDG_STATE_HOME=/opt/data/.local/state
export XDG_DATA_HOME=/opt/data/.local/share
export XDG_CACHE_HOME=/opt/data/.cache

# ---------------------------------------------------------------------------
# Crash backoff escalation (Item 4)
# Track every start in a rolling 10-minute window.  More than 5 restarts
# in 600 seconds → pause 5 minutes before proceeding.  This prevents runaway
# Telegram rate-limiting during asyncio crash-loops and gives the gateway's
# getUpdates long-poll lock time to expire naturally on Telegram's servers.
# ---------------------------------------------------------------------------
_HISTORY_FILE="/opt/data/.start-history"
touch "${_HISTORY_FILE}" 2>/dev/null || true

_now_epoch="$(date +%s)"
_window_start=$(( _now_epoch - 600 ))

# Append current epoch and prune entries older than 600s (atomic via temp file)
{
    printf '%s\n' "${_now_epoch}"
    while IFS= read -r _ts; do
        [ "${_ts:-0}" -gt "${_window_start}" ] 2>/dev/null && printf '%s\n' "${_ts}"
    done < "${_HISTORY_FILE}"
} > "${_HISTORY_FILE}.tmp" && mv "${_HISTORY_FILE}.tmp" "${_HISTORY_FILE}" 2>/dev/null || true

_recent_starts="$(wc -l < "${_HISTORY_FILE}" 2>/dev/null || printf '0')"

if [ "${_recent_starts}" -gt 5 ]; then
    echo "[hermes-startup] BACKOFF: ${_recent_starts} starts in last 600s — pausing 300s to avoid Telegram rate-limit"
    # Send Telegram notice before sleeping so Isaiah knows why Hermes goes quiet.
    # (Telegram helpers not yet defined here; use raw curl with the known base URL.)
    _bt="${TELEGRAM_BOT_TOKEN:-}"
    _gw="${GATEWAY_OP_PROXY_URL:-http://gateway:8080}/telegram-api"
    if [ -n "${_bt}" ]; then
        curl -sf --max-time 10 -X POST "${_gw}/bot${_bt}/sendMessage" \
            -H "Content-Type: application/json" \
            -H "Authorization: Bearer ${GATEWAY_AUTH_TOKEN:-}" \
            -H "X-AgentShroud-System: 1" \
            -d "{\"chat_id\":\"8096968754\",\"text\":\"⏸ Hermes backoff: ${_recent_starts} restarts in 10min — pausing 5min to avoid Telegram rate-limit\"}" \
            >/dev/null 2>&1 || true
    fi
    sleep 300
fi

# Verify Telegram token was injected (non-fatal — gateway warns if absent)
if [ -n "${TELEGRAM_BOT_TOKEN:-}" ]; then
    echo "[hermes-startup] Telegram bot token present (${#TELEGRAM_BOT_TOKEN} chars)"
else
    echo "[hermes-startup] WARNING: TELEGRAM_BOT_TOKEN not set — Telegram channel disabled"
fi

if [ -n "${ANTHROPIC_API_KEY:-}" ]; then
    echo "[hermes-startup] Anthropic API key present"
fi

if [ -n "${API_SERVER_KEY:-}" ]; then
    echo "[hermes-startup] API server key present — OpenAI-compatible API server will be auth-gated"
else
    echo "[hermes-startup] WARNING: API_SERVER_KEY not set — API server will reject all requests"
fi


# Seed /opt/data config on first boot (idempotent)
/usr/local/bin/init-hermes-config.sh

# Telegram notification helpers — ALL traffic routes through AgentShroud gateway.
# No direct api.telegram.org calls. No hardcoded bot tokens.
_OWNER_CHAT_ID="8096968754"
_GATEWAY_TELEGRAM_BASE="${GATEWAY_OP_PROXY_URL:-http://gateway:8080}/telegram-api"

_telegram_bot_token() {
    # Token is injected into env by s6 with-contenv (from 00-agentshroud-secrets.sh).
    printf '%s' "${TELEGRAM_BOT_TOKEN:-}"
}

_telegram_send() {
    local text="$1"
    local token
    token="$(_telegram_bot_token)"
    if [ -z "$token" ]; then
        echo "[hermes-startup] ⚠ No Telegram bot token available — cannot send notification" >&2
        return 1
    fi
    # Route through AgentShroud gateway Telegram proxy (never direct to api.telegram.org).
    # X-AgentShroud-System marks this as a system notification (not LLM output) so the
    # gateway skips outbound content filtering for these admin messages.
    curl -sf --max-time 10 -X POST "${_GATEWAY_TELEGRAM_BASE}/bot${token}/sendMessage" \
        -H "Content-Type: application/json" \
        -H "Authorization: Bearer ${GATEWAY_AUTH_TOKEN:-}" \
        -H "X-AgentShroud-System: 1" \
        -d "{\"chat_id\":\"${_OWNER_CHAT_ID}\",\"text\":\"${text}\"}" \
        >/dev/null 2>&1
}

_telegram_send_photo() {
    local caption="$1"
    local photo_path="${2:-/app/branding/logo.png}"
    local token
    token="$(_telegram_bot_token)"
    if [ -z "$token" ]; then
        echo "[hermes-startup] ⚠ Photo notification: no bot token available" >&2
        return 1
    fi
    if [ ! -f "$photo_path" ]; then
        echo "[hermes-startup] ⚠ Photo notification: logo file not found at ${photo_path}" >&2
        return 1
    fi
    # Logo PNG is ~300 KB; on a VPN link the upload can take up to 30s.
    # Use --max-time 45 to match the gateway's 45s binary-upload timeout.
    local resp exit_code
    resp=$(curl -s --max-time 45 -X POST "${_GATEWAY_TELEGRAM_BASE}/bot${token}/sendPhoto" \
        -H "Authorization: Bearer ${GATEWAY_AUTH_TOKEN:-}" \
        -H "X-AgentShroud-System: 1" \
        -F "chat_id=${_OWNER_CHAT_ID}" \
        -F "caption=${caption}" \
        -F "photo=@${photo_path}" \
        2>/dev/null)
    exit_code=$?
    if [ "$exit_code" -ne 0 ]; then
        echo "[hermes-startup] ⚠ Photo notification: curl failed (exit=${exit_code})" >&2
        return 1
    fi
    if ! echo "$resp" | grep -q '"ok":true'; then
        echo "[hermes-startup] ⚠ Photo notification: gateway error: $(printf '%.200s' "$resp")" >&2
        return 1
    fi
    return 0
}

_telegram_get_me_ready() {
    local token
    token="$(_telegram_bot_token)"
    if [ -z "$token" ]; then
        return 1
    fi
    curl -sf --max-time 8 -X POST "${_GATEWAY_TELEGRAM_BASE}/bot${token}/getMe" \
        -H "Content-Type: application/json" \
        -H "Authorization: Bearer ${GATEWAY_AUTH_TOKEN:-}" \
        -H "X-AgentShroud-System: 1" \
        >/dev/null 2>&1
}

_STARTUP_NOTICE_STAMP="/tmp/.hermes-startup-notify-sent"
_STARTUP_NOTICE_COOLDOWN_SECONDS=60

# ---------------------------------------------------------------------------
# Graceful Telegram session handoff (Item 3)
# Call `close` on the Telegram Bot API before killing the daemon.  This is the
# documented method for releasing a long-poll session before instance migration
# (https://core.telegram.org/bots/api#close).  Without it, the restarted
# instance hits "Conflict: terminated by other getUpdates" → 20s × 5 backoff.
# As belt-and-suspenders we also drain the in-flight poll via getUpdates
# offset=-1&timeout=0 (no-op if already expired, harmless if not).
# ---------------------------------------------------------------------------
_release_telegram_lock() {
    local token
    token="$(_telegram_bot_token)"
    [ -z "$token" ] && return 0
    curl -sf --max-time 5 -X POST \
        "${_GATEWAY_TELEGRAM_BASE}/bot${token}/close" \
        -H "Authorization: Bearer ${GATEWAY_AUTH_TOKEN:-}" \
        -H "X-AgentShroud-System: 1" >/dev/null 2>&1 || true
    # Drain in-flight getUpdates (idempotent — no-op if lock already released)
    curl -sf --max-time 3 -X POST \
        "${_GATEWAY_TELEGRAM_BASE}/bot${token}/getUpdates?offset=-1&timeout=0" \
        -H "Authorization: Bearer ${GATEWAY_AUTH_TOKEN:-}" \
        -H "X-AgentShroud-System: 1" >/dev/null 2>&1 || true
}

# ---------------------------------------------------------------------------
# Email helper (Item 8)
# Send an email to the owner via the gateway /email/send-owner endpoint.
# No SMTP credentials, no 1Password CLI, no nodemailer needed inside Hermes —
# the gateway already holds the Gmail credentials and does the actual send.
# Usage: _email_owner "Subject line" "Body text" [--html]
# ---------------------------------------------------------------------------
_email_owner() {
    local subject="$1"
    local body="$2"
    local is_html="${3:-false}"
    [ "${is_html}" = "--html" ] && is_html="true"
    local gw_url="${GATEWAY_OP_PROXY_URL:-http://gateway:8080}"
    # Escape double-quotes in subject and body for JSON embedding
    local subj_esc body_esc
    subj_esc="$(printf '%s' "${subject}" | sed 's/"/\\"/g')"
    body_esc="$(printf '%s' "${body}" | sed 's/"/\\"/g')"
    curl -sf --max-time 30 -X POST "${gw_url}/email/send-owner" \
        -H "Content-Type: application/json" \
        -H "Authorization: Bearer ${GATEWAY_AUTH_TOKEN:-}" \
        -H "X-AgentShroud-System: 1" \
        -d "{\"subject\":\"${subj_esc}\",\"body\":\"${body_esc}\",\"is_html\":${is_html}}" \
        >/dev/null 2>&1
}

# Forward TERM/INT to a clean shutdown.
# Order: release Telegram lock first (removes getUpdates conflict on restart),
# then notify Isaiah, then exit — the actual gateway process (gateway-default)
# is s6-rc supervised and torn down by the normal container shutdown sequence,
# not by this script. This trap must end with `exit 0`: without it, the
# script would resume the keep-alive loop below instead of actually stopping,
# leaving the container to hang until Docker's SIGKILL grace period expires.
trap '
    echo "[hermes-startup] Shutdown signal received"
    _release_telegram_lock \
        && echo "[hermes-startup] ✓ Released Telegram long-poll lock" \
        || echo "[hermes-startup] ⚠ Could not release Telegram lock"
    _telegram_send "🔴 Hermes shutting down" \
        && echo "[hermes-startup] ✓ Sent Telegram shutdown notification" \
        || echo "[hermes-startup] ⚠ Could not send Telegram shutdown notification"
    exit 0
' TERM INT

# Wait for the gateway's /telegram-api reverse proxy to be ready before
# launching the daemon. Without this gate, a gateway restart that overlaps
# with Hermes boot causes the daemon's 30s connect window to exhaust all
# retries against a not-yet-ready gateway and give up permanently.
if [ -n "${TELEGRAM_BOT_TOKEN:-}" ]; then
    echo "[hermes-startup] Waiting for gateway Telegram proxy to be ready..."
    _i=0; _ready=0
    while [ "$_i" -lt 60 ]; do
        if curl -fsS -m 5 -o /dev/null \
             "http://gateway:8080/telegram-api/bot${TELEGRAM_BOT_TOKEN}/getMe" 2>/dev/null; then
            echo "[hermes-startup] Gateway Telegram proxy ready after ${_i}s"
            _ready=1; break
        fi
        _i=$((_i + 2)); sleep 2
    done
    [ "$_ready" -eq 1 ] || echo "[hermes-startup] WARNING: gateway Telegram proxy not ready after 60s — starting anyway (cron-only fallback)"
fi

echo "[hermes-startup] Starting Hermes Agent gateway (Telegram/Discord long-poll)..."

# Missing-secret visibility — owner feedback 2026-09-04: run-standalone.sh's
# secret-mount step silently WARN-and-skips any configured key with no
# backing file, which is exactly how Feedbin credentials went missing for
# two days before anyone noticed (only surfaced once cron jobs started
# failing). Check from inside the container (catches the gap regardless of
# deploy path — docker run or compose) and fold it into the startup banner
# so it's visible on every single restart, not just discoverable later via
# a failed cron run. Keep this key list in sync with run-standalone.sh's
# HERMES_SECRET_KEYS.
_HERMES_EXPECTED_SECRETS="hermes_telegram_bot_token slack_bot_token_hermes slack_app_token_hermes brave_api_key anthropic_oauth_token openai_api_key hermes_api_key github_pat hermes_healthchecks_url gateway_agent_token feedbin_email feedbin_password podcastindex_api_key podcastindex_api_secret"  # pragma: allowlist secret -- names of mounted secret files, not values
_hermes_missing_secrets=""
for _key in ${_HERMES_EXPECTED_SECRETS}; do
    if [ -s "/run/secrets/${_key}" ]; then
        continue
    fi
    # run-standalone.sh deliberately passes feedbin_email/feedbin_password as
    # FEEDBIN_EMAIL/FEEDBIN_PASSWORD env vars instead of mounted files (see its
    # _feedbin_env_args — a -v mount of those two never works on that image
    # path), and feedbin.py accepts either form. Before 2026-10-16 this loop
    # only looked at /run/secrets, so every prod boot flagged both as missing
    # although the skill had them. An env var of the same name, upper-cased,
    # counts as present.
    _env_name="$(printf '%s' "${_key}" | tr '[:lower:]' '[:upper:]')"
    if [ -n "$(printenv "${_env_name}" 2>/dev/null || true)" ]; then
        continue
    fi
    echo "[hermes-startup] ERROR: configured secret '${_key}' has no mounted file at /run/secrets/${_key} and no ${_env_name} env var — any skill that needs it will fail" >&2
    _hermes_missing_secrets="${_hermes_missing_secrets}${_hermes_missing_secrets:+, }${_key}"
done
_HERMES_STARTUP_NOTE=""
if [ -n "${_hermes_missing_secrets}" ]; then
    _HERMES_STARTUP_NOTE=" — ⚠️ missing secrets: ${_hermes_missing_secrets}"
fi
# Written by init-hermes-config.sh (ran above) when AGENTSHROUD_PROD_CRON_KEEP
# was empty on a prod boot and every cron job got paused — the 2026-10-12
# silent Daily Brief outage. Surface it in the one message the owner reads.
if [ -s /opt/data/.agentshroud-prod-cron-keep-empty ]; then
    _HERMES_STARTUP_NOTE="${_HERMES_STARTUP_NOTE} — 🚨 AGENTSHROUD_PROD_CRON_KEEP is EMPTY: all $(cat /opt/data/.agentshroud-prod-cron-keep-empty) cron jobs PAUSED (no Daily Brief). Set it in docker/.env and relaunch Hermes."
fi

# Startup notification subshell — runs in background while Hermes daemon launches.
# Uses a cooldown stamp file to suppress duplicate notifications on rapid restarts.
(
    now_epoch="$(date +%s)"
    last_notice_epoch=""
    if [ -f "${_STARTUP_NOTICE_STAMP}" ]; then
        last_notice_epoch="$(cat "${_STARTUP_NOTICE_STAMP}" 2>/dev/null || true)"
    fi
    should_notify="yes"
    if [ -n "${last_notice_epoch}" ] && [ "${last_notice_epoch}" -eq "${last_notice_epoch}" ] 2>/dev/null; then
        age="$(( now_epoch - last_notice_epoch ))"
        if [ "${age}" -lt "${_STARTUP_NOTICE_COOLDOWN_SECONDS}" ]; then
            should_notify="no"
        fi
    fi
    if [ "${should_notify}" != "yes" ]; then
        echo "[hermes-startup] Startup notification suppressed (cooldown active)"
        exit 0
    fi

    printf '%s\n' "${now_epoch}" > "${_STARTUP_NOTICE_STAMP}" 2>/dev/null || true
    _telegram_send "🟡 Hermes starting" \
        && echo "[hermes-startup] ✓ Sent Telegram starting notification" \
        || echo "[hermes-startup] ⚠ Could not send Telegram starting notification"

    # Poll Telegram getMe readiness — up to 120s
    ready="no"
    for _i in $(seq 1 60); do
        if _telegram_get_me_ready; then
            ready="yes"
            break
        fi
        sleep 2
    done

    if [ "${ready}" = "yes" ]; then
        if _telegram_send_photo "🛡️ Hermes online${_HERMES_STARTUP_NOTE}" "/app/branding/logo.png"; then
            echo "[hermes-startup] ✓ Sent Telegram startup photo notification"
        else
            _telegram_send "🛡️ Hermes online${_HERMES_STARTUP_NOTE}" \
                && echo "[hermes-startup] ✓ Sent Telegram startup notification" \
                || echo "[hermes-startup] ⚠ Could not send Telegram startup notification"
        fi
    else
        _telegram_send "🟠 Hermes starting (readiness delayed)${_HERMES_STARTUP_NOTE}" \
            && echo "[hermes-startup] ⚠ Sent delayed startup notification" \
            || echo "[hermes-startup] ⚠ Could not send delayed startup notification"
    fi
) &

# 2026-07-18: this used to `exec`/background its own `hermes gateway run` here
# and `wait` on it below. The vendored image now ALSO auto-starts its own
# s6-rc-supervised gateway process for the persisted "default" profile
# (service `gateway-default`, launched by `hermes_cli.container_boot` from
# /etc/cont-init.d/02-reconcile-profiles, BEFORE this script ever runs, using
# `hermes gateway run --replace`). Launching a second instance here raced it
# for the same Telegram getUpdates session — confirmed via `ps aux` showing
# both processes live for the same bot token — and whichever one we launched
# would lose the Conflict and die. Because this script is s6-overlay's "main
# program" (Docker's CMD), that death made `wait $_HERMES_PID` return, which
# ended the whole container (not just one service), triggering
# `restart: unless-stopped` and repeating the race forever — the restart
# storm documented in project memory project_hermes_do_request_ptb226_fix.md.
# Do NOT launch a second gateway here. `gateway-default` is authoritative;
# this script only needs to stay alive as the container's main program so
# the TERM/INT trap above (Telegram lock release + shutdown notice) still
# fires on a real container stop, while s6-rc handles gateway-default's own
# restarts independently without tearing down the container.
echo "[hermes-startup] Hermes gateway is owned by the s6-rc 'gateway-default' service — not launching a second instance here."

# Post-migration model lock (SCRUM-70 — WS-C local-model parity):
# Hermes schema migration (0→30) resets model.default to a cloud model on every
# fresh volume. Previously this block hard-locked model.default to a cloud Claude
# model, which silently defeated local mode — HERMES_MAIN_MODEL / AGENTSHROUD_MODEL_MODE
# were written by switch_model.sh and passed into the container, then ignored here.
#
# Now the resolver decides the model + provider from the container environment so
# Hermes runs fully local (or cloud) exactly as switch_model.sh selected. The health
# endpoint comes up only after migration finishes, so we apply after readiness.
_RESOLVER="/usr/local/lib/agentshroud/resolve_model.py"
_HERMES_PY="/opt/hermes/.venv/bin/python3"
[ -x "${_HERMES_PY}" ] || _HERMES_PY="python3"
(
    _retries=0
    while [ $_retries -lt 30 ]; do
        if curl -sf --max-time 2 "http://localhost:8642/health" >/dev/null 2>&1; then
            if [ -f "${_RESOLVER}" ]; then
                _model="$("${_HERMES_PY}" "${_RESOLVER}" model 2>/dev/null)"
                _provider="$("${_HERMES_PY}" "${_RESOLVER}" provider 2>/dev/null)"
            else
                _model=""
                _provider=""
            fi
            if [ -n "${_model}" ]; then
                hermes config set model.default "${_model}" 2>/dev/null \
                    && hermes config set model.provider "${_provider}" 2>/dev/null \
                    && echo "[hermes-startup] ✓ Model set to ${_model} (provider=${_provider}, mode=${AGENTSHROUD_MODEL_MODE:-cloud})" \
                    || echo "[hermes-startup] ⚠ Could not set resolved model ${_model}"
                # Sandboxed terminal execution (2026-08-17) — idempotent, applied on
                # every boot since a fresh hermes-config volume has none of this.
                # These MUST be set via `hermes config set` (nested terminal.* keys
                # in config.yaml), NOT as TERMINAL_DOCKER_* environment variables —
                # confirmed the hard way: env vars only reach an internal capability
                # probe (task_id="prompt-backend-probe" in agent/prompt_builder.py),
                # never the real per-task sandbox container agent/tools use, which
                # reads container_config from config.yaml. terminal.docker_volumes
                # bind-mounts the REAL host path backing the hermes-config docker
                # volume (not Hermes's own in-container /opt/data path — the Docker
                # daemon resolves bind sources in its own host/DooD namespace, not
                # Hermes's) so sandboxed read/write/edit/exec still persists to the
                # real workspace cron jobs depend on. terminal.docker_network=false
                # + docker_extra_args=["--network","none"] together are what actually
                # produce NetworkMode:none — network=false alone still left the
                # sandbox on the default bridge network with real internet egress.
                hermes config set terminal.backend docker 2>/dev/null
                hermes config set terminal.docker_network false 2>/dev/null
                hermes config set terminal.docker_extra_args '["--network","none"]' 2>/dev/null
                hermes config set terminal.docker_volumes '["/var/lib/docker/volumes/hermes-config/_data:/opt/data:rw"]' 2>/dev/null \
                    && echo "[hermes-startup] ✓ Sandboxed terminal execution enabled (docker backend, network:none, workspace bind-mounted)" \
                    || echo "[hermes-startup] ⚠ Could not enable sandboxed terminal execution"
                # Auxiliary fallback lane (2026-08-20) — idempotent, applied on every
                # boot. Without this, auxiliary tasks (vision, web_extract, etc.) that
                # exhaust the local/custom provider silently fall back to a non-free
                # OpenRouter model and may incur real spend — matches the local-model-
                # only policy applied everywhere else in this deployment.
                hermes config set auxiliary.free_only true 2>/dev/null \
                    && echo "[hermes-startup] ✓ Auxiliary fallback restricted to free models" \
                    || echo "[hermes-startup] ⚠ Could not restrict auxiliary fallback to free models"
                # cron.model / cron.model_provider is a SEPARATE resolution axis
                # from model.default/model.provider above — the cron scheduler's
                # pre-dispatch preflight (hermes/cron/scheduler.py
                # _preflight_check_provider_key) only consults job.provider or
                # this cron.* fleet default, never model.default. Left unset,
                # every cron job with provider=null blocks with "No Anthropic
                # credentials found" regardless of what model.default resolved
                # to above — discovered 2026-08-14 when every scheduled job
                # failed immediately after a routine rebuild despite the main
                # chat model correctly resolving to the local model.
                hermes config set cron.model "${_model}" 2>/dev/null \
                    && hermes config set cron.model_provider "${_provider}" 2>/dev/null \
                    && echo "[hermes-startup] ✓ Cron fleet default set to ${_model} (provider=${_provider})" \
                    || echo "[hermes-startup] ⚠ Could not set cron fleet default ${_model}"
            else
                echo "[hermes-startup] ⚠ Model resolver produced no model — leaving migration default"
            fi
            break
        fi
        _retries=$((_retries + 1))
        sleep 2
    done
) &

# Keep this main program alive so the container doesn't exit while
# gateway-default (s6-rc supervised, see the note above) keeps running and
# restarts independently of this script on its own failures. `sleep` is
# backgrounded and re-waited in a loop (not `exec`'d) so the TERM/INT trap
# above still fires immediately and can run its cleanup + `exit 0`.
# `wait` returns non-zero (128+signum) whenever the backgrounded sleep is
# interrupted by ANY signal, including ones this script doesn't trap (e.g.
# SIGCHLD-adjacent job-control noise from other s6-rc services churning) —
# under `set -e` that non-zero return would silently kill this script (and
# therefore the whole container, since this is s6-overlay's main program)
# even though no real shutdown was requested. `|| true` neutralizes that;
# the trap's own explicit `exit 0` still ends the script on a genuine TERM/INT.
while true; do
    sleep 3600 &
    wait $! || true
done
