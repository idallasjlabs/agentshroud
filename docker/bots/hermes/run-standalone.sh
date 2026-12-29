#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# docker/bots/hermes/run-standalone.sh — Launch Hermes via `docker run`, not compose.
#
# 2026-07-18: a restart storm (735+ restarts, silent SIGTERM 3-14s into the
# Telegram connect handshake) was confirmed reproducible ONLY when Hermes is
# started by `docker-compose ... up -d` — five isolated `docker run` tests with
# an otherwise byte-identical image, token, volume, network, and resource limits
# stayed stable every time (see project memory
# project_hermes_do_request_ptb226_fix.md). Root cause inside compose's own
# container lifecycle was never pinned down; this script sidesteps it entirely
# by launching Hermes the way that has proven stable, while gateway/openclaw/
# voice-gateway keep deploying through docker/docker-compose.yml as before.
#
# This mirrors the hermes: service block in docker/docker-compose.yml field for
# field. If that block changes, update this script in the same commit.
#
# Usage: docker/bots/hermes/run-standalone.sh {up|down|status|logs}
#
# Env (all optional — asb sets these when it calls this script; this script
# also sources docker/.env itself as a fallback, see below):
#   AGENTSHROUD_PROJECT       compose project name (default: agentshroud)
#   AGENTSHROUD_VERSION       image tag (default: latest)
#   AGENTSHROUD_SECRETS_DIR   dir of <secret_name>.txt files (default:
#                             $HOME/.agentshroud/.asb-secrets if present,
#                             else docker/secrets/ under the repo)

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"

# 2026-10-14 incident fix: previously this script only read whatever
# AGENTSHROUD_PROD_CRON_KEEP etc. the CALLER's shell happened to already have
# exported (asb's _hermes_up and update-agentshroud.sh both do `set -a; .
# docker/.env; set +a` before invoking this script) — any invocation that
# skips that step (bare `bash run-standalone.sh up`, or whatever recreated
# the container around 2026-10-12T12:19 EDT without going through asb) got
# AGENTSHROUD_PROD_CRON_KEEP="" and init-config.sh's prod reconciliation
# paused all 35 Hermes cron jobs with only an INFO log line (see
# project_daily_brief_pipeline_live.md). Source it here too so this script is
# self-sufficient regardless of caller. Safe no-op on dev hosts / anywhere
# docker/.env doesn't exist (2>/dev/null || true — matches the exact pattern
# already used by asb and update-agentshroud.sh for this same file).
set -a
# shellcheck source=docker/.env disable=SC1091
. "$REPO_DIR/docker/.env" 2>/dev/null || true
set +a

PROJECT="${AGENTSHROUD_PROJECT:-agentshroud}"
# BEGIN version fallback
# 2026-10-16 prod incident: a bare `run-standalone.sh up` (docker/.env without
# AGENTSHROUD_VERSION) defaulted to "latest", but no agentshroud/hermes:latest
# image exists — the old container was already removed, the new one failed to
# start, ~5 min Hermes outage until rerun with AGENTSHROUD_VERSION=1.7.0.
# docker/versions.env is the single source of truth for the product version
# (every image is built and tagged from it), so fall back to that, and only
# then to "latest".
if [ -z "${AGENTSHROUD_VERSION:-}" ] && [ -f "$REPO_DIR/docker/versions.env" ]; then
  AGENTSHROUD_VERSION="$(sed -n 's/^AGENTSHROUD_VERSION=//p' "$REPO_DIR/docker/versions.env" | head -1)"
fi
VERSION="${AGENTSHROUD_VERSION:-latest}"
# END version fallback

# AGENTSHROUD_ENV — auto-detected from the invoking macOS account, since dev
# and prod containers were otherwise indistinguishable from the inside (same
# AGENTSHROUD_BOT_ID, same container name). Found 2026-08-24: dev's
# init-config.sh unconditionally re-seeds the same 9 cron jobs prod runs, on
# the same schedule — every rebuild silently re-enabled a full duplicate
# schedule hitting the same shared local model backends. agentshroud-bot's
# own checkout runs this same script under its own account; prod runs under
# ijefferson.admin. Override with AGENTSHROUD_ENV=dev|prod if this host/
# account naming convention ever changes.
if [ -z "${AGENTSHROUD_ENV:-}" ]; then
  case "$(whoami 2>/dev/null)" in
    agentshroud-bot) AGENTSHROUD_ENV="dev" ;;
    *) AGENTSHROUD_ENV="prod" ;;
  esac
fi
IMAGE="agentshroud/hermes:${VERSION}"

# BEGIN hermes resource caps
# 2026-10-16 owner directive: the Mac is tight on memory and dev must run with
# less than prod. Prod keeps the caps this script always had (3g / 1.5 CPUs,
# mirrored from docker-compose.yml's hermes block); dev — auto-detected above
# from the invoking account — gets 2g / 1.0, which fits its 4 CPU / 9 GiB
# Colima VM next to the lowered caps in docker-compose.agentshroud-bot.marvin.yml.
# Override either explicitly with AGENTSHROUD_HERMES_MEMORY / AGENTSHROUD_HERMES_CPUS.
if [ "$AGENTSHROUD_ENV" = "dev" ]; then
  HERMES_MEMORY="${AGENTSHROUD_HERMES_MEMORY:-2g}"
  HERMES_CPUS="${AGENTSHROUD_HERMES_CPUS:-1.0}"
else
  HERMES_MEMORY="${AGENTSHROUD_HERMES_MEMORY:-3g}"
  HERMES_CPUS="${AGENTSHROUD_HERMES_CPUS:-1.5}"
fi
# END hermes resource caps

# 2026-09-18 owner directive: dev containers must be distinguishable from prod
# by name alone — pasted logs/status dumps had no way to tell which
# environment they came from. Prod keeps the original name (unchanged,
# nothing here affects it); dev gets an agentshroud-dev-* prefix.
if [ "$AGENTSHROUD_ENV" = "dev" ]; then
  CONTAINER="agentshroud-dev-hermes-v2"
else
  CONTAINER="agentshroud-hermes-v2"
fi
NETWORK="${PROJECT}_agentshroud-isolated"
GATEWAY_DATA_VOL="${PROJECT}_gateway-data"
SECURITY_REPORTS_VOL="${PROJECT}_security-reports"
HERMES_CONFIG_VOL="hermes-config"

if [ -n "${AGENTSHROUD_SECRETS_DIR:-}" ]; then
  SECRETS_DIR="$AGENTSHROUD_SECRETS_DIR"
elif [ -d "$HOME/.agentshroud/.asb-secrets" ]; then
  SECRETS_DIR="$HOME/.agentshroud/.asb-secrets"
else
  SECRETS_DIR="$REPO_DIR/docker/secrets"
fi
FALLBACK_SECRETS_DIR="$REPO_DIR/docker/secrets"

# Same secret keys as docker/docker-compose.yml's `hermes: secrets:` list.
# Compose bind-mounts each at /run/secrets/<key> regardless of source filename;
# replicate that exactly with -v.
#
# feedbin_email/feedbin_password are deliberately NOT in this list — see
# _feedbin_env_args() below for why a -v mount can never work for these two
# specific keys on this image.
HERMES_SECRET_KEYS=(
  hermes_telegram_bot_token
  slack_bot_token_hermes
  slack_app_token_hermes
  brave_api_key
  anthropic_oauth_token
  openai_api_key
  hermes_api_key
  github_pat
  hermes_healthchecks_url
  gateway_password
  podcastindex_api_key
  podcastindex_api_secret
)

# 2026-10-08: agentshroud/hermes:1.7.0 bakes /run/secrets/feedbin_email and
# /run/secrets/feedbin_password as pre-existing EMPTY DIRECTORIES in an image
# layer dated 2026-09-06 (origin unknown -- not created by anything in this
# repo's Dockerfile or cont-init scripts, so almost certainly a vendor base-
# image artifact). Bind-mounting a host FILE onto a path the image already
# defines as a directory does not fail loudly here -- `docker run` accepts
# it, but the mount never actually takes effect: `/run/secrets/feedbin_email`
# stays a directory inside the running container (confirmed live: rmdir
# fails "Device or resource busy", docker cp fails "mounted volume is marked
# read-only" -- the mount IS active, it just never presents as a file).
# Result: feedbin.py silently got "no credentials" every single day this
# secret was needed, with no error anywhere pointing at the real cause.
#
# feedbin.py already documents its own fallback ("need /run/secrets/
# feedbin_email + feedbin_password, or FEEDBIN_EMAIL/FEEDBIN_PASSWORD") --
# use that instead of ever touching the cursed path. -e environment
# variables are set directly in the container's process environment at
# `docker run` time; they never go through the filesystem/mount layer, so
# this sidesteps the defect entirely regardless of what the image bakes in.
_feedbin_env_args() {
  local key path env_name
  for key in feedbin_email feedbin_password; do
    path="$SECRETS_DIR/${key}.txt"
    if [ ! -f "$path" ] || [ ! -s "$path" ]; then
      path="$FALLBACK_SECRETS_DIR/${key}.txt"
    fi
    env_name="$(echo "$key" | tr '[:lower:]' '[:upper:]')"
    if [ -f "$path" ] && [ -s "$path" ]; then
      printf -- '-e\n%s=%s\n' "$env_name" "$(cat "$path")"
    else
      echo "  [hermes-standalone] ERROR: no secret file found for '${key}' (checked $SECRETS_DIR and $FALLBACK_SECRETS_DIR) — skipping env var; feedbin skills will fail until this is fixed" >&2
    fi
  done
}

# Optional: Hermes's dashboard binds loopback-only by default (vendor's
# auth-gate-free safe default, see docker-compose.yml's HERMES_DASHBOARD_HOST
# comment and gateway/tests/test_security_regressions_v1_2.py's
# TestHermesDashboardBridgeReachability — reachability across containers
# always goes through docker/bots/hermes/dashboard_bridge.py, never a bind
# change). Flipping to 0.0.0.0 is only safe when paired with real
# credentials, so this is opt-in: if these two secret files don't exist, no
# env vars are emitted and the dashboard stays loopback-bound + unauthed
# (network-membership-only access, the documented default). If they do
# exist, _dashboard_host_default() below switches the bind to 0.0.0.0 so the
# vendor's auth gate actually activates.
_dashboard_auth_env_args() {
  local key path env_name
  for key in hermes_dashboard_basic_auth_username hermes_dashboard_basic_auth_password; do
    path="$SECRETS_DIR/${key}.txt"
    if [ ! -f "$path" ] || [ ! -s "$path" ]; then
      path="$FALLBACK_SECRETS_DIR/${key}.txt"
    fi
    if [ -f "$path" ] && [ -s "$path" ]; then
      env_name="$(echo "$key" | tr '[:lower:]' '[:upper:]')"
      printf -- '-e\n%s=%s\n' "$env_name" "$(cat "$path")"
    fi
  done
}

_dashboard_host_default() {
  local user_path pass_path
  user_path="$SECRETS_DIR/hermes_dashboard_basic_auth_username.txt"
  [ -f "$user_path" ] && [ -s "$user_path" ] || user_path="$FALLBACK_SECRETS_DIR/hermes_dashboard_basic_auth_username.txt"
  pass_path="$SECRETS_DIR/hermes_dashboard_basic_auth_password.txt"
  [ -f "$pass_path" ] && [ -s "$pass_path" ] || pass_path="$FALLBACK_SECRETS_DIR/hermes_dashboard_basic_auth_password.txt"
  if [ -f "$user_path" ] && [ -s "$user_path" ] && [ -f "$pass_path" ] && [ -s "$pass_path" ]; then
    echo "0.0.0.0"
  else
    echo "127.0.0.1"
  fi
}

_secret_mount_args() {
  local key path
  for key in "${HERMES_SECRET_KEYS[@]}"; do
    # Opt-in: skip the Telegram token so start.sh sees no TELEGRAM_BOT_TOKEN and
    # Hermes never starts its Telegram poller. Needed on the dev host, where
    # hermes_telegram_bot_token*.txt is the SAME bot as prod's -- two pollers on
    # one token make Telegram 409 both of them and silently split the owner's
    # messages between dev and prod (2026-10-16). Default (unset) = unchanged.
    if [ "$key" = "hermes_telegram_bot_token" ] && [ "${AGENTSHROUD_HERMES_DISABLE_TELEGRAM:-0}" = "1" ]; then
      echo "  [hermes-standalone] AGENTSHROUD_HERMES_DISABLE_TELEGRAM=1 -- NOT mounting ${key}; Telegram channel will be disabled in this container" >&2
      continue
    fi
    path="$SECRETS_DIR/${key}.txt"
    if [ ! -f "$path" ] || [ ! -s "$path" ]; then
      path="$FALLBACK_SECRETS_DIR/${key}.txt"
    fi
    if [ -f "$path" ]; then
      printf -- '-v\n%s:/run/secrets/%s:ro\n' "$path" "$key"
    else
      echo "  [hermes-standalone] ERROR: no secret file found for '${key}' (checked $SECRETS_DIR and $FALLBACK_SECRETS_DIR) — skipping mount; any skill needing it will fail until this is fixed" >&2
    fi
  done
}

_wait_for_gateway_healthy() {
  local timeout="${1:-180}" waited=0 status
  # Resolve by compose labels, not a hardcoded name: host-specific overrides
  # (e.g. docker-compose.agentshroud-bot.marvin.yml) set a custom
  # container_name (e.g. agentshroud-marvin-gateway), but docker-compose
  # always tags containers with these labels regardless of that override, so
  # this works for any host without needing to know its override's naming.
  local gateway_container
  gateway_container="$(docker ps -a \
    --filter "label=com.docker.compose.project=${PROJECT}" \
    --filter "label=com.docker.compose.service=gateway" \
    --format '{{.Names}}' | head -1)"
  if [ -z "$gateway_container" ]; then
    gateway_container="agentshroud-gateway"  # fallback: default (non-overridden) name
  fi
  echo "  [hermes-standalone] waiting for ${gateway_container} to be healthy (timeout ${timeout}s)..."
  while [ "$waited" -lt "$timeout" ]; do
    status="$(docker inspect --format '{{.State.Health.Status}}' "$gateway_container" 2>/dev/null || echo "missing")"
    if [ "$status" = "healthy" ]; then
      echo "  [hermes-standalone] ${gateway_container} is healthy."
      return 0
    fi
    sleep 2
    waited=$((waited + 2))
  done
  echo "  [hermes-standalone] ERROR: ${gateway_container} did not become healthy within ${timeout}s (last status: ${status})" >&2
  return 1
}

cmd_up() {
  if ! docker network inspect "$NETWORK" >/dev/null 2>&1; then
    echo "  [hermes-standalone] ERROR: network '$NETWORK' not found — start gateway via compose first (asb up)" >&2
    exit 1
  fi

  _wait_for_gateway_healthy 180

  docker rm -f "$CONTAINER" >/dev/null 2>&1 || true

  # Portable equivalent of `mapfile -t` — macOS ships bash 3.2 as /bin/bash
  # (mapfile/readarray need bash 4+), and asb invokes this script via a literal
  # `bash run-standalone.sh`, which resolves to /bin/bash regardless of any
  # newer Homebrew bash earlier on PATH (bypasses the #!/usr/bin/env bash
  # shebang lookup this script would otherwise get if run directly).
  SECRET_ARGS=()
  while IFS= read -r _secret_arg_line; do
    SECRET_ARGS+=("$_secret_arg_line")
  done < <(_secret_mount_args)
  while IFS= read -r _secret_arg_line; do
    SECRET_ARGS+=("$_secret_arg_line")
  done < <(_feedbin_env_args)
  while IFS= read -r _secret_arg_line; do
    SECRET_ARGS+=("$_secret_arg_line")
  done < <(_dashboard_auth_env_args)

  _DASHBOARD_HOST_DEFAULT="$(_dashboard_host_default)"

  echo "  [hermes-standalone] starting ${CONTAINER} from ${IMAGE} on ${NETWORK}..."
  # shellcheck disable=SC2086
  # com.agentshroud.role=hermes: this is a `docker run` container, not
  # compose, so it gets none of compose's automatic com.docker.compose.*
  # labels — tag it explicitly so scripts/post-deploy-check.sh can resolve
  # the real container by label instead of a hardcoded name, the same
  # principle as the compose-label lookup above in _wait_for_gateway_healthy.
  # Image generation: config.yaml image_gen (key_env FLUX_API_KEY) -> gateway:8080/v1
  # -> local FLUX server. Compose's hermes environment never reaches this
  # `docker run` container, so the variable must be passed here. "local" is the
  # FLUX server's fixed placeholder, not a credential; the gateway sets its own key.
  _FLUX_PLACEHOLDER_KEY="local"  # pragma: allowlist secret
  docker run -d \
    --name "$CONTAINER" \
    --hostname "$CONTAINER" \
    --label "com.agentshroud.role=hermes" \
    --restart unless-stopped \
    --network "$NETWORK" \
    -v "${HERMES_CONFIG_VOL}:/opt/data" \
    -v "${GATEWAY_DATA_VOL}:/data/gateway:ro" \
    -v "${SECURITY_REPORTS_VOL}:/data/security-reports:ro" \
    "${SECRET_ARGS[@]}" \
    -e HTTP_PROXY="http://gateway:8181" \
    -e HTTPS_PROXY="http://gateway:8181" \
    -e NO_PROXY="gateway,${CONTAINER},api.telegram.org,127.0.0.1,localhost" \
    -e ANTHROPIC_BASE_URL="http://gateway:8080" \
    -e OLLAMA_BASE_URL="http://gateway:8080/v1" \
    -e AGENTSHROUD_MODEL_MODE="${AGENTSHROUD_MODEL_MODE:-cloud}" \
    -e AGENTSHROUD_LOCAL_MODEL_REF="${AGENTSHROUD_LOCAL_MODEL_REF:-openai-local/nemotron-3.5-lightning-rapid}" \
    -e AGENTSHROUD_LOCAL_MODEL="${AGENTSHROUD_LOCAL_MODEL:-nemotron-3.5-lightning-rapid}" \
    -e AGENTSHROUD_CLOUD_MODEL_REF="${AGENTSHROUD_CLOUD_MODEL_REF:-anthropic/claude-opus-4-6}" \
    -e HERMES_MAIN_MODEL="${HERMES_MAIN_MODEL:-}" \
    -e TELEGRAM_ALLOWED_USERS="8096968754" \
    -e TELEGRAM_HOME_CHANNEL="8096968754" \
    -e HERMES_TELEGRAM_DISABLE_FALLBACK_IPS="1" \
    -e AGENTSHROUD_HERMES_DISABLE_TELEGRAM="${AGENTSHROUD_HERMES_DISABLE_TELEGRAM:-0}" \
    -e HERMES_TELEGRAM_HTTP_CONNECT_TIMEOUT="90" \
    -e HERMES_TELEGRAM_INIT_TIMEOUT="90" \
    -e HERMES_DASHBOARD="1" \
    -e HERMES_DASHBOARD_HOST="${HERMES_DASHBOARD_HOST:-${_DASHBOARD_HOST_DEFAULT}}" \
    -e HERMES_DASHBOARD_PORT="9119" \
    -e HERMES_DASHBOARD_BRIDGE_PORT="9120" \
    -e AGENTSHROUD_BOT_ID="hermes" \
    -e AGENTSHROUD_VERSION="${VERSION}" \
    -e AGENTSHROUD_ENV="${AGENTSHROUD_ENV}" \
    -e AGENTSHROUD_PROD_CRON_KEEP="${AGENTSHROUD_PROD_CRON_KEEP:-}" \
    -e AGENTSHROUD_EDGE_DELEGATE="${AGENTSHROUD_EDGE_DELEGATE:-0}" \
    -e AGENTSHROUD_EDGE_CANARIES \
    -e TZ="${HERMES_TZ:-America/New_York}" \
    -e SEARXNG_URL="${SEARXNG_URL:-http://searxng-local:8080}" \
    -e FLUX_API_KEY="${_FLUX_PLACEHOLDER_KEY}" \
    -e AGENTSHROUD_IMAGE_GEN_BASE_URL="${AGENTSHROUD_IMAGE_GEN_BASE_URL:-http://gateway:8080/v1}" \
    -e API_SERVER_ENABLED="1" \
    -e API_SERVER_HOST="0.0.0.0" \
    -e API_SERVER_PORT="8642" \
    -e DOCKER_HOST="tcp://127.0.0.1:12375" \
    --security-opt "seccomp=${REPO_DIR}/docker/seccomp/agentshroud-seccomp.json" \
    --cap-drop ALL \
    --security-opt no-new-privileges:true \
    --tmpfs /tmp:size=128m,mode=1777 \
    --memory "${HERMES_MEMORY}" \
    --cpus "${HERMES_CPUS}" \
    --pids-limit 512 \
    --health-cmd "curl -fsS http://127.0.0.1:8642/health || exit 1" \
    --health-interval 30s \
    --health-timeout 10s \
    --health-start-period 120s \
    --health-retries 3 \
    "$IMAGE"

  # SearXNG lives in a separate stack (~/Development/local-llms), on the
  # default `bridge` network — not on Hermes's isolated network, so Hermes's
  # web_search tool can't reach it without this. Found 2026-08-24: without
  # this connection, web_search silently falls through to direct
  # DuckDuckGo/Bing calls, which fail outright on this network (no general
  # internet egress by design), and every research-based cron job returned
  # false "nothing new" results for an unknown period. `docker network
  # connect` is idempotent-safe here (harmless no-op) if already connected,
  # or if searxng-local isn't running yet (logged, not fatal — Hermes still
  # starts; reconnect manually or restart Hermes once SearXNG is up).
  if docker network connect agentshroud_agentshroud-isolated searxng-local 2>/dev/null; then
    echo "  [hermes-standalone] connected to searxng-local (web_search backend)"
  else
    echo "  [hermes-standalone] WARN: could not connect to searxng-local (not running, or already connected) — web_search may fall back to broken direct-engine calls"
  fi

  echo "  [hermes-standalone] ${CONTAINER} started."
}

cmd_down() {
  docker rm -f "$CONTAINER" >/dev/null 2>&1 \
    && echo "  [hermes-standalone] ${CONTAINER} removed." \
    || echo "  [hermes-standalone] ${CONTAINER} was not running."
}

cmd_status() {
  docker ps -a --filter "name=^${CONTAINER}\$" \
    --format 'table {{.Names}}\t{{.Status}}\t{{.Image}}'
}

cmd_logs() {
  docker logs -f --tail=100 "$CONTAINER"
}

case "${1:-}" in
  up)     cmd_up ;;
  down)   cmd_down ;;
  status) cmd_status ;;
  logs)   cmd_logs ;;
  *)
    echo "Usage: $0 {up|down|status|logs}" >&2
    exit 1
    ;;
esac
