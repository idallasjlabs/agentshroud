#!/bin/bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
# init-openclaw-config.sh — Bootstrap OpenClaw config from image defaults.
#
# Called by entrypoint-agentshroud.sh before OpenClaw starts.
# Safe to run on every container startup (all operations are idempotent).
#
# What this does:
#   1. Bootstraps cron/jobs.json from image defaults (only on fresh volume)
#   2. Patches openclaw.json for required agent routing (always, idempotent)
#      2e. Registers/reconciles MCP servers from mcp/servers.json (always)
#      2f. Applies agents.defaults.sandbox.* config (always, idempotent)
#   3. Manages workspace brand/identity files
#   4. Refreshes SSH config (approved host allowlist) from image defaults

set -euo pipefail

# INIT_DEFAULTS_DIR / INIT_OPENCLAW_DIR are test-only path overrides (mirrors the
# SKILLGUARD_TEST_DEST_ROOT hook in sync-llm-settings.sh) so the wiring can be
# exercised against sandbox dirs without touching the container paths. Unset in
# production, where the baked/volume paths below are used.
DEFAULTS_DIR="${INIT_DEFAULTS_DIR:-/app/config-defaults/openclaw}"
OPENCLAW_DIR="${INIT_OPENCLAW_DIR:-/home/node/.openclaw}"

# ── 0. OpenClaw runtime version — reseed FIRST ───────────────────────────────
# Runs before any step below that invokes the `openclaw` CLI (2c2 doctor, 2e
# MCP, 2f sandbox `config set`). PATH resolves to this volume, so when it was
# seeded later every CLI call on an upgrade boot ran the PREVIOUS release
# against config the new release had just migrated (dev, 2026-10-25).
# --- OpenClaw runtime version management ---
# Seeds openclaw into the NPM_CONFIG_PREFIX volume (writable at runtime).
# This enables the "Update now" button to install newer versions without
# hitting the read-only rootfs (/usr/local/).
IMAGE_VERSION_FILE="/app/.openclaw-image-version"
RUNTIME_VERSION_FILE="${NPM_CONFIG_PREFIX:-/usr/local}/.openclaw-runtime-version"

if [ -n "${NPM_CONFIG_PREFIX}" ] && [ -d "${NPM_CONFIG_PREFIX}" ]; then
  IMAGE_VER="unknown"
  [ -f "${IMAGE_VERSION_FILE}" ] && IMAGE_VER=$(cat "${IMAGE_VERSION_FILE}")

  RUNTIME_VER="none"
  [ -f "${RUNTIME_VERSION_FILE}" ] && RUNTIME_VER=$(cat "${RUNTIME_VERSION_FILE}")

  if [ "${RUNTIME_VER}" != "${IMAGE_VER}" ]; then
    echo "[init] Seeding openclaw ${IMAGE_VER} into NPM_CONFIG_PREFIX (was: ${RUNTIME_VER})..."
    if npm install -g "openclaw@${IMAGE_VER}" 2>&1 | tail -5; then
      echo "${IMAGE_VER}" > "${RUNTIME_VERSION_FILE}"
      echo "[init] ✓ openclaw ${IMAGE_VER} seeded to ${NPM_CONFIG_PREFIX}"
      # Re-apply SDK patches to the volume-installed openclaw.
      # The image build patches /usr/local/lib/node_modules/openclaw/, but the
      # volume copy at NPM_CONFIG_PREFIX/lib/node_modules/ is unpatched.
      # Without this, grammY and the Anthropic SDK bypass the gateway proxy.
      for _patch in patch-anthropic-sdk.sh patch-telegram-sdk.sh patch-slack-sdk.sh patch-ws-proxy.sh; do
        if [ -x "/usr/local/bin/${_patch}" ]; then
          echo "[init] Re-applying ${_patch} to NPM_CONFIG_PREFIX install..."
          sh "/usr/local/bin/${_patch}" 2>&1 || echo "[init] ⚠ ${_patch} failed (non-fatal)"
        fi
      done
    else
      echo "[init] ⚠ openclaw seed failed — bot will use image-bundled version (/usr/local/bin/openclaw)"
    fi
  else
    echo "[init] ✓ openclaw ${RUNTIME_VER} already in NPM_CONFIG_PREFIX"
  fi

  # Always ensure ws proxy patch is applied to the runtime volume.
  # The patch is idempotent (skips if AGENTSHROUD_WS_PROXY_PATCHED marker found).
  # Must run outside the version-check block because existing volumes pre-date the patch.
  if [ -x "/usr/local/bin/patch-ws-proxy.sh" ]; then
    echo "[init] Ensuring ws proxy patch on NPM_CONFIG_PREFIX install..."
    sh /usr/local/bin/patch-ws-proxy.sh 2>&1 || echo "[init] ⚠ patch-ws-proxy.sh failed (non-fatal)"
  fi

  # Always ensure Telegram/Anthropic/Slack SDK patches are applied to the runtime volume.
  # These patches route API calls through the gateway proxy. They are idempotent — each
  # checks for the old string before replacing, so re-running on already-patched files is safe.
  # Must run outside the version-check block: plain container recreates (same image version)
  # skip the version-check block entirely, leaving the runtime volume copy unpatched.
  for _sdk_patch in patch-telegram-sdk.sh patch-anthropic-sdk.sh patch-slack-sdk.sh; do
    if [ -x "/usr/local/bin/${_sdk_patch}" ]; then
      echo "[init] Ensuring ${_sdk_patch} on NPM_CONFIG_PREFIX install..."
      sh "/usr/local/bin/${_sdk_patch}" 2>&1 || echo "[init] ⚠ ${_sdk_patch} failed (non-fatal)"
    fi
  done
fi

# ── 1. cron/jobs.json — bootstrap on first run, re-seed when the image ship ──
# Seeding model (fixes the stale-volume trap):
#   - First run (missing file): copy the image default.
#   - Subsequent runs: only re-copy when the IMAGE default changed since we last
#     seeded it (checksum mismatch). This propagates corrected defaults baked into
#     a new image (e.g. the lab-host-connectivity fix that removed raw ssh /
#     Tailscale hostnames) onto pre-existing volumes, which the old
#     "copy only if missing" logic never did.
#   - Between image builds the shipped checksum is unchanged, so live CLI edits
#     via `openclaw cron edit` are preserved across plain container restarts.
#   - To force a reset without an image change, delete the volume file and restart.
# The last-seeded checksum is recorded on the volume next to jobs.json.

CRON_DIR="${OPENCLAW_DIR}/cron"
CRON_JOBS="${CRON_DIR}/jobs.json"
CRON_SEED_SRC="${DEFAULTS_DIR}/cron/jobs.json"
CRON_SEED_STAMP="${CRON_DIR}/.jobs.json.seed-sha256"

mkdir -p "${CRON_DIR}"

# Portable SHA-256 (coreutils sha256sum on Linux; shasum -a 256 as fallback).
_sha256() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | awk '{print $1}'
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | awk '{print $1}'
  else
    echo ""  # no hasher available — force re-seed on first run only (below)
  fi
}

_seed_sha="$(_sha256 "${CRON_SEED_SRC}")"

if [ ! -f "${CRON_JOBS}" ] && [ ! -f "${CRON_SEED_STAMP}" ]; then
  # Genuinely never seeded (both jobs.json AND the seed stamp are absent) — vs.
  # jobs.json missing because OpenClaw's own doctor/gateway-startup migration
  # already archived it into its SQLite-backed cron store (cron/jobs.json is
  # unconditionally treated as a legacy source there — see
  # dist/doctor-state-migration-fs-*.mjs's archiveLegacyStateSource). The seed
  # stamp survives that archival (only jobs.json itself gets renamed away), so
  # its presence is the durable "already seeded once" signal. Without this
  # distinction, every boot re-bootstrapped a "first run" jobs.json that the
  # very next migration pass archived again — 293 accumulated
  # jobs.json.migrated.N files (9.3MB) from one new file per restart, observed
  # 2026-09-15.
  cp "${CRON_SEED_SRC}" "${CRON_JOBS}"
  printf '%s' "${_seed_sha}" > "${CRON_SEED_STAMP}" 2>/dev/null || true
  echo "[init] ✓ Bootstrapped cron/jobs.json from image defaults (first run)"
else
  _prev_sha=""
  [ -f "${CRON_SEED_STAMP}" ] && _prev_sha="$(cat "${CRON_SEED_STAMP}" 2>/dev/null || true)"
  if [ -n "${_seed_sha}" ] && [ "${_seed_sha}" != "${_prev_sha}" ]; then
    cp "${CRON_SEED_SRC}" "${CRON_JOBS}"
    printf '%s' "${_seed_sha}" > "${CRON_SEED_STAMP}" 2>/dev/null || true
    echo "[init] ✓ Re-seeded cron/jobs.json — image default changed since last seed (stale volume copy replaced)"
  elif [ -f "${CRON_JOBS}" ]; then
    echo "[init] ✓ cron/jobs.json matches last-seeded image default — skipping (use CLI to modify)"
  else
    echo "[init] ✓ cron/jobs.json already consumed by OpenClaw's cron store (image default unchanged since seed) — not recreating"
  fi
fi

# ── 2. openclaw.json — patch required fields (idempotent) ────────────────────
# Applies agents.list and bindings patches every startup.
# All other fields (Telegram token, channel config, etc.) are preserved.

node "${DEFAULTS_DIR}/apply-patches.js" "${OPENCLAW_DIR}/openclaw.json"

# ── 2b. auth-profiles.json — inject provider credentials (cloud + local) ─────
# OpenClaw validates credentials from its per-agent auth store before making
# API calls. We seed provider keys here so model-mode switching is one env var.
AUTH_PROFILES_DIR="${OPENCLAW_DIR}/agents/main/agent"
AUTH_PROFILES="${AUTH_PROFILES_DIR}/auth-profiles.json"

mkdir -p "${AUTH_PROFILES_DIR}"

node -e "
  const fs = require('fs');
  const p = '${AUTH_PROFILES}';
  let raw = {};
  try { raw = JSON.parse(fs.readFileSync(p, 'utf8')); } catch (e) {}

  const store = (raw && typeof raw === 'object' && raw.profiles && typeof raw.profiles === 'object')
    ? raw
    : { version: 1, profiles: {} };

  let changed = !raw.profiles;

  // Migrate legacy { provider: { apiKey } } shape to OpenClaw auth profile store.
  if (!raw.profiles && raw && typeof raw === 'object') {
    for (const [provider, value] of Object.entries(raw)) {
      const apiKey = value && typeof value === 'object' ? String(value.apiKey || value.key || '').trim() : '';
      if (!apiKey) continue;
      const profileId = provider + ':default';
      store.profiles[profileId] = { type: 'api_key', provider, key: apiKey };
      changed = true;
    }
  }

  const setApiKey = (provider, key) => {
    const normalized = String(key || '').trim();
    if (!normalized) return;
    const profileId = provider + ':default';
    const next = { type: 'api_key', provider, key: normalized };
    const prev = store.profiles[profileId];
    if (!prev || prev.type !== next.type || prev.provider !== next.provider || prev.key !== next.key) {
      store.profiles[profileId] = next;
      changed = true;
    }
  };

  setApiKey('anthropic', process.env.ANTHROPIC_OAUTH_TOKEN || process.env.ANTHROPIC_API_KEY || '');
  setApiKey('google', process.env.GOOGLE_API_KEY || '');
  setApiKey('openai', process.env.OPENAI_API_KEY || '');

  const modelMode = String(process.env.AGENTSHROUD_MODEL_MODE || 'local').toLowerCase();
  const mainModel = String(process.env.OPENCLAW_MAIN_MODEL || '');
  const localOnly = modelMode !== 'cloud' || mainModel.startsWith('ollama/') || mainModel.startsWith('openai-local/');
  if (localOnly) {
    setApiKey('ollama', process.env.OLLAMA_API_KEY || 'ollama-local');
    // local-multi uses "openai-local" provider (LM Studio, OpenAI-compatible).
    setApiKey('openai-local', process.env.OLLAMA_API_KEY || 'lm-studio');
  }

  if (changed) {
    fs.writeFileSync(p, JSON.stringify({
      version: Number(store.version || 1),
      profiles: store.profiles || {}
    }, null, 2), 'utf8');
    console.log('[init] ✓ Seeded auth-profiles.json for available providers (anthropic/google/openai/ollama)');
  } else {
    console.log('[init] ✓ auth-profiles.json already up-to-date');
  }
"
chmod 600 "${AUTH_PROFILES}" 2>/dev/null || true

# Mirror provider auth at OpenClaw root. Some OpenClaw flows (including pairing/
# channel runs) resolve provider auth from ~/.openclaw/auth-profiles.json.
ROOT_AUTH_PROFILES="${OPENCLAW_DIR}/auth-profiles.json"
cp "${AUTH_PROFILES}" "${ROOT_AUTH_PROFILES}"
chmod 600 "${ROOT_AUTH_PROFILES}" 2>/dev/null || true

# ── 2c. models.json — ensure Ollama provider/model registration for local mode ─
# OpenClaw can fail with "Unknown model: ollama/<model>" when provider metadata
# is left at image defaults (127.0.0.1 + empty models[]). We register the active
# Ollama endpoint and local model name on every startup.
MODELS_JSON="${AUTH_PROFILES_DIR}/models.json"

node -e "
  const fs = require('fs');
  const p = '${MODELS_JSON}';
  let cfg = {};
  try { cfg = JSON.parse(fs.readFileSync(p, 'utf8')); } catch (e) {}
  cfg.providers = cfg.providers || {};

  const modelRef = String(process.env.AGENTSHROUD_LOCAL_MODEL_REF || 'ollama/qwen3:14b');
  const modelName = String(process.env.AGENTSHROUD_LOCAL_MODEL || modelRef.split('/').slice(-1)[0] || 'qwen3:14b');
  const rawBaseUrl = String(process.env.OLLAMA_BASE_URL || 'http://gateway:8080/v1').replace(/\/+$/, '');
  const baseUrl = /\/v1$/i.test(rawBaseUrl) ? rawBaseUrl : rawBaseUrl + '/v1';

  // Register under whichever provider key the actual configured model ref
  // uses (e.g. 'ollama' for AGENTSHROUD_MODEL_MODE=local, 'openai-local' for
  // local-multi — see apply-patches.js's LOCAL_PROVIDER_KEY), not a hardcoded
  // 'ollama'. Previously this always wrote to providers.ollama regardless of
  // modelRef's own prefix, so an openai-local/<model> ref (local-multi mode,
  // AgentShroud's own convention) never got a models[] entry under
  // providers['openai-local'] at all — every cron job using that model failed
  // every run with 'Unknown model: openai-local/... Found
  // agents.defaults.models[...], but no matching
  // models.providers[\"openai-local\"].models[] entry' (observed 2026-09-17/18
  // on both dev and prod — AGENTSHROUD_MODEL_MODE=local-multi on prod,
  // =local-but-openai-local-ref on dev, same gap either way since the
  // provider key was never derived from the ref itself).
  const providerKey = modelRef.includes('/') ? modelRef.split('/')[0] : 'ollama';
  cfg.providers[providerKey] = cfg.providers[providerKey] || {};
  const provider = cfg.providers[providerKey];

  let changed = false;
  const setIfChanged = (k, v) => {
    if (provider[k] !== v) {
      provider[k] = v;
      changed = true;
    }
  };

  setIfChanged('baseUrl', baseUrl);
  setIfChanged('api', providerKey === 'ollama' ? 'ollama' : 'openai');
  setIfChanged('apiKey', 'OLLAMA_API_KEY');

  // Each entry must be a ModelDefinitionSchema object ({id, ...}), not a bare
  // string — OpenClaw's models.json validator requires providers.*.models[] to
  // be objects (dist/model-registry-*.mjs: ModelDefinitionSchema requires
  // 'id: string'). Bare strings fail schema validation with
  // 'providers.ollama.models.0: must be object', which disables the whole
  // custom model catalog (observed 2026-09-15/16: '[agents/model-registry]
  // model catalog load issue' + 'remote model catalog refresh failed').
  // Self-heal any legacy string entries already on the volume, in place.
  const existingModels = Array.isArray(provider.models) ? provider.models : [];
  const normalizedModels = existingModels.map((m) => (typeof m === 'string' ? { id: m } : m));
  if (JSON.stringify(normalizedModels) !== JSON.stringify(existingModels)) {
    changed = true;
  }
  if (!normalizedModels.some((m) => m && m.id === modelName)) {
    normalizedModels.push({ id: modelName });
    changed = true;
  }
  provider.models = normalizedModels;

  if (changed) {
    fs.writeFileSync(p, JSON.stringify(cfg, null, 2), 'utf8');
    console.log('[init] ✓ Registered ' + providerKey + ' provider/models in models.json');
  } else {
    console.log('[init] ✓ models.json already up-to-date');
  }
"
chmod 600 "${MODELS_JSON}" 2>/dev/null || true

# Mirror provider catalog at OpenClaw root for channel/runtime resolvers.
ROOT_MODELS_JSON="${OPENCLAW_DIR}/models.json"
cp "${MODELS_JSON}" "${ROOT_MODELS_JSON}"
chmod 600 "${ROOT_MODELS_JSON}" 2>/dev/null || true

# ── 2c2. Normalize config after this script's own writes, before this script's
# own CLI calls need it ────────────────────────────────────────────────────
# apply-patches.js (step 2) and the auth-profiles/models.json seeding above
# (2b/2c) write config in whatever shape they know about, which can be a shape
# OpenClaw's current schema considers legacy (retired keys, credential stores
# needing migration). The `openclaw doctor --fix` pending-migration repair in
# start-agentshroud.sh runs BEFORE this script is even invoked, so it only
# catches migrations already pending in a config this script hasn't touched
# yet — it cannot catch legacy shapes THIS script just (re)introduced. Left
# unfixed, every `openclaw config set` / `openclaw mcp *` CLI call below fails
# with "OpenClaw config is invalid", which is exactly how the 2f sandbox step
# was firing "SECURITY: sandbox config INCOMPLETE" on every boot (observed
# 2026-09-15) despite the outer start-agentshroud.sh fix. This has to run here
# — after this script's writes, before its CLI calls — and still before the
# gateway starts (once it's up it owns the state-database-coordinator lock and
# `doctor --fix` fails with contention; see start-agentshroud.sh's comment).
# Image binary, not PATH's runtime-volume copy, for the same reason as in
# start-agentshroud.sh: the volume is reseeded only further down this script.
_oc_image_bin="/usr/local/bin/openclaw"
[ -x "${_oc_image_bin}" ] || _oc_image_bin="$(command -v openclaw || true)"
if [ -n "${_oc_image_bin}" ]; then
  _cfg_doctor_status="$("${_oc_image_bin}" doctor 2>&1 || true)"
  # Here-string, not a pipe: under pipefail `printf | grep -q` reads false on
  # large doctor output (grep exits early, printf takes SIGPIPE).
  if grep -qiE "requires (legacy )?(credential )?migration|requires migration|doctor --fix|config is invalid|migration refused|config unavailable" <<<"${_cfg_doctor_status}"; then
    if _cfg_doctor_out="$("${_oc_image_bin}" doctor --fix 2>&1)"; then
      echo "[init] ✓ Normalized openclaw.json after config writes (openclaw doctor --fix)"
    else
      echo "[init] ⚠ openclaw doctor --fix did not complete after config writes: $(printf '%s' "${_cfg_doctor_out}" | tail -3)" >&2
    fi
  fi
fi

# Security: harden config and state dir permissions
chmod 700 "${OPENCLAW_DIR}" 2>/dev/null || true
chmod 600 "${OPENCLAW_DIR}/openclaw.json" 2>/dev/null || true

# ── 2d. Skills — install synced skills into OpenClaw's discovery path ─────────
# OpenClaw auto-discovers skills from ${OPENCLAW_DIR}/skills/<name>/ (each with a
# SKILL.md); `openclaw skills list` then reports them as "✓ ready" (see
# docs/reference/PUBLISH-TO-CLAWHUB.md). The synced skill tree is baked to
# ${DEFAULTS_DIR}/skills/ by sync-llm-settings.sh (single source of truth:
# ~/.llm_settings/skills/). Refresh on every boot so repo edits take effect after
# rebuild. This is OpenClaw's OWN skill path — independent of Hermes.
SKILLS_SRC="${DEFAULTS_DIR}/skills"
SKILLS_DEST="${OPENCLAW_DIR}/skills"
if [ -d "${SKILLS_SRC}" ]; then
  mkdir -p "${SKILLS_DEST}"
  # Copy each skill dir authoritatively (overwrite managed skills; leave others).
  for _skill_path in "${SKILLS_SRC}"/*/; do
    [ -d "${_skill_path}" ] || continue
    _skill_name="$(basename "${_skill_path}")"
    rm -rf "${SKILLS_DEST:?}/${_skill_name}"
    cp -r "${_skill_path}" "${SKILLS_DEST}/${_skill_name}"
  done
  echo "[init] ✓ Installed synced skills into ${SKILLS_DEST} ($(ls "${SKILLS_DEST}" 2>/dev/null | wc -l | tr -d ' ') skill(s))"
else
  echo "[init] ⚠ No synced skills dir at ${SKILLS_SRC} — run scripts/sync-llm-settings.sh (skipping)"
fi

# ── 2e. MCP servers — register from synced mcp/servers.json (idempotent) ──────
# Source of truth: ~/.llm_settings/mcp/servers.json → baked to
# ${DEFAULTS_DIR}/mcp/servers.json by sync-llm-settings.sh. We read the server
# name + url from that file (NOT hardcoded) and register each enabled server with
# OpenClaw's native `openclaw mcp set <name> '<json>'` CLI (the CLI owns the
# openclaw.json mcp.servers schema, so we never hand-write an unverified key).
#
# Verified live against OpenClaw 2026.7.1 (agentshroud-openclaw):
#   $ openclaw mcp set agentshroud-gateway '{"url":"...","transport":"streamable-http"}'
#   $ openclaw mcp list   →  - agentshroud-gateway
# We use `mcp set` (NOT `mcp add`): `add` probes/connects to the server before
# saving, which fails at init time when the gateway MCP endpoint is not yet
# reachable; `set` writes the config unconditionally. For an HTTP MCP server the
# canonical entry is {"url": <url>, "transport": "streamable-http"} — OpenClaw's
# HTTP transport values are "streamable-http" or "sse" (NOT the literal "http").
#
# Idempotency: skip any server already present in `openclaw mcp list`. No secrets
# are written here — the servers.json comment notes tokens are injected at deploy
# time; the agentshroud-gateway server needs none (internal Docker control plane).
MCP_SERVERS_JSON="${DEFAULTS_DIR}/mcp/servers.json"
_openclaw_bin="$(command -v openclaw || true)"
if [ -f "${MCP_SERVERS_JSON}" ] && [ -n "${_openclaw_bin}" ]; then
  # Emit one line per enabled server: "<name>\t<openclaw-json-entry>".
  # Map servers.json "type" → OpenClaw transport: http → streamable-http, sse → sse.
  _mcp_rows="$(node -e "
    try {
      const cfg = JSON.parse(require('fs').readFileSync('${MCP_SERVERS_JSON}', 'utf8'));
      const servers = (cfg && cfg.servers) || {};
      for (const [name, s] of Object.entries(servers)) {
        if (s && s.enabled === false) continue;
        const url = (s && s.url) || '';
        if (!url) continue;
        const t = String((s && s.type) || 'http').toLowerCase();
        const transport = t === 'sse' ? 'sse' : 'streamable-http';
        const entry = JSON.stringify({ url, transport });
        process.stdout.write(name + '\t' + entry + '\n');
      }
    } catch (e) { process.stderr.write('mcp parse error: ' + e.message + '\n'); }
  " 2>/dev/null)"

  if [ -n "${_mcp_rows}" ]; then
    _mcp_existing="$(openclaw mcp list 2>/dev/null || true)"
    printf '%s\n' "${_mcp_rows}" | while IFS="$(printf '\t')" read -r _name _entry; do
      [ -n "${_name}" ] && [ -n "${_entry}" ] || continue
      if printf '%s' "${_mcp_existing}" | grep -qw "${_name}"; then
        echo "[init] ✓ MCP server '${_name}' already registered — skipping"
        continue
      fi
      if openclaw mcp set "${_name}" "${_entry}" >/dev/null 2>&1; then
        echo "[init] ✓ Registered MCP server '${_name}' → ${_entry}"
      else
        echo "[init] ⚠ Could not register MCP server '${_name}' via 'openclaw mcp set' (will retry next boot)"
      fi
    done
  else
    echo "[init] ⚠ No enabled MCP servers found in ${MCP_SERVERS_JSON} — skipping"
  fi

  # Reconciliation: the loop above only ever ADDS servers newly present in
  # _mcp_rows (enabled ones) and never revisits a server already in `openclaw
  # mcp list` — so a server that WAS enabled and got registered, then later had
  # its servers.json entry flipped to enabled:false (e.g. agentshroud-gateway,
  # disabled 2026-07-18 because gateway has never actually served /mcp — see
  # servers.json's own comment), stays registered forever across every future
  # boot. Explicitly unset any currently-registered server whose servers.json
  # entry is enabled:false, every startup, so a disable actually takes effect.
  _mcp_disabled="$(node -e "
    try {
      const cfg = JSON.parse(require('fs').readFileSync('${MCP_SERVERS_JSON}', 'utf8'));
      const servers = (cfg && cfg.servers) || {};
      for (const [name, s] of Object.entries(servers)) {
        if (s && s.enabled === false) process.stdout.write(name + '\n');
      }
    } catch (e) { process.stderr.write('mcp parse error: ' + e.message + '\n'); }
  " 2>/dev/null)"
  if [ -n "${_mcp_disabled}" ]; then
    _mcp_existing="$(openclaw mcp list 2>/dev/null || true)"
    printf '%s\n' "${_mcp_disabled}" | while IFS= read -r _name; do
      [ -n "${_name}" ] || continue
      if printf '%s' "${_mcp_existing}" | grep -qw "${_name}"; then
        if openclaw mcp unset "${_name}" >/dev/null 2>&1; then
          echo "[init] ✓ Unregistered disabled MCP server '${_name}'"
        else
          echo "[init] ⚠ Could not unregister disabled MCP server '${_name}' (will retry next boot)"
        fi
      fi
    done
  fi
elif [ ! -f "${MCP_SERVERS_JSON}" ]; then
  echo "[init] ⚠ No synced mcp/servers.json at ${MCP_SERVERS_JSON} — run scripts/sync-llm-settings.sh (skipping MCP)"
else
  echo "[init] ⚠ openclaw CLI not on PATH — skipping MCP registration"
fi

# ── 2f. Sandbox config — required for all agent-run isolation (idempotent) ───
# agents.defaults.sandbox.* controls whether OpenClaw's exec/read/write/edit
# tools run inside a per-task Docker sandbox at all. This config lives only in
# OpenClaw's own openclaw.json on the agentshroud-config volume — a fresh
# volume (or one predating the 2026-08-17 sandboxing fix) has NONE of this set,
# which means sandboxing is silently OFF (OPENCLAW_SANDBOX_MODE env var is
# dead — grepped the whole installed package, zero references). Apply on every
# boot, mirroring how docker/bots/hermes/start.sh bakes its own idempotent
# `hermes config set terminal.*` calls. docker.network must be the isolated
# network (NOT OpenClaw's own network:none default) — network:none also blocks
# the sandboxed exec tool from reaching the gateway for SSH-exec, breaking any
# cron job that shells out via agentshroud-ssh-exec.sh.
if [ -n "${_openclaw_bin}" ]; then
  # AGENTSHROUD_PROJECT (docker-compose.yml, sourced from scripts/asb's
  # exported $PROJECT) carries the actual compose project prefix — "agentshroud"
  # in prod, "agentshroud-bot" on the dev host — so this matches whichever
  # environment is running instead of only ever matching prod (2026-08-21 fix;
  # every dev-host sandboxed cron job failed with "network ... not found"
  # until this was parameterized).
  _sandbox_network="${AGENTSHROUD_PROJECT:-agentshroud}_agentshroud-isolated"

  # These four were previously bare `openclaw config set ... 2>/dev/null` with
  # no `|| true`. Under this script's `set -euo pipefail` (line 19) that makes
  # ANY non-zero exit kill init instantly — and because stderr was discarded,
  # it died with no message at all. That is exactly how the 2026-09-15 dev
  # restart loop presented: the container exited 1 straight after the MCP line,
  # 14 restarts deep, with nothing whatsoever in the logs to say why.
  #
  # A config write failing should never take the agent down, and must never be
  # silent. Surface the real error, keep going, and let the explicit check
  # below report the outcome.
  _oc_config_set() {
    local key="$1" val="$2" _err
    if _err="$(openclaw config set "$key" "$val" 2>&1)"; then
      return 0
    fi
    echo "[init] ⚠ openclaw config set ${key} failed: ${_err}" >&2
    return 1
  }

  # TEMPORARY (2026-10-16, owner-approved stopgap): mode forced to "off", not
  # "all". /home/node/.openclaw/workspace is a named Docker volume
  # (agentshroud_agentshroud-config), not a host bind-mount -- sandbox
  # provisioning needs a real host path to hand through to the sibling
  # sandbox container it spawns, and a named volume can't be referenced that
  # way. With mode=all this failed on every message that triggered sandbox
  # provisioning ("Cannot resolve sandbox bind sources from this Gateway
  # container"), i.e. OpenClaw couldn't reply to anything. mode=off is a real,
  # lasting reduction in isolation -- exec/read/write/edit run in OpenClaw's
  # own container instead of an ephemeral per-session sandbox -- not a
  # same-night-only workaround; it persists across every future restart until
  # someone restores mode=all AND fixes the volume/bind-mount mismatch.
  _sandbox_ok=1
  _oc_config_set agents.defaults.sandbox.mode off                      || _sandbox_ok=0
  _oc_config_set agents.defaults.sandbox.backend docker                || _sandbox_ok=0
  _oc_config_set agents.defaults.sandbox.scope session                 || _sandbox_ok=0
  _oc_config_set agents.defaults.sandbox.workspaceAccess rw            || _sandbox_ok=0
  _oc_config_set agents.defaults.sandbox.docker.network "${_sandbox_network}" || _sandbox_ok=0

  if [ "${_sandbox_ok}" -eq 1 ]; then
    echo "[init] ✓ Sandbox config applied (mode=off [TEMPORARY stopgap, see comment above], backend=docker, scope=session, workspaceAccess=rw, docker.network=${_sandbox_network})"
  else
    # Loud, not fatal. Sandboxing being off is a real security regression, so
    # it must be visible in the log and to the SOC surface — but a config-write
    # hiccup must not crash-loop the agent.
    echo "[init] ⚠ SECURITY: sandbox config INCOMPLETE — agent isolation may be degraded. See the errors above." >&2
  fi
else
  echo "[init] ⚠ openclaw CLI not on PATH — skipping sandbox config"
fi

# ── 3. Workspace brand/identity files ────────────────────────────────────────
# BRAND.md    — always refreshed from image (authoritative trademark & brand rules)
# IDENTITY.md — seeded on first run only (bot evolves this over time)
# AGENTS.md   — append "read BRAND.md" instruction if not already present

WORKSPACE_DIR="${OPENCLAW_DIR}/workspace"
mkdir -p "${WORKSPACE_DIR}"

# BRAND.md: always overwrite — it's the authoritative source from the repo.
cp "${DEFAULTS_DIR}/workspace/BRAND.md" "${WORKSPACE_DIR}/BRAND.md"
echo "[init] ✓ Refreshed BRAND.md (trademark & brand rules)"

# SOUL.md: always overwrite — anti-hallucination rules for the main agent.
# Without this, after long sessions the bot generates fake security block messages
# instead of answering questions plainly (B1.14b regression).
if [ -f "${DEFAULTS_DIR}/workspace/SOUL.md" ]; then
  cp "${DEFAULTS_DIR}/workspace/SOUL.md" "${WORKSPACE_DIR}/SOUL.md"
  echo "[init] ✓ Refreshed SOUL.md (anti-hallucination rules for main agent)"
fi

# DEVELOPER.md: always overwrite — development context (TDD, SDLC, skill/agent lookup).
# Gives the bot the same development standards as Claude Code when working on the repo.
# Must match repo on every restart so changes baked into the image take effect immediately.
if [ -f "${DEFAULTS_DIR}/workspace/DEVELOPER.md" ]; then
  cp "${DEFAULTS_DIR}/workspace/DEVELOPER.md" "${WORKSPACE_DIR}/DEVELOPER.md"
  echo "[init] ✓ Refreshed DEVELOPER.md (development context)"
fi

# jira_dev_ticket.py: always overwrite — generalized Jira dev-ticket helper
# (create/comment/transition) used by the i-odev orchestration skill so every
# autonomous dev batch gets a real SCRUM ticket. Same rationale/pattern as
# Hermes's jira_weekly_review.py: it reads no persistent state, so a refresh
# on every boot is safe and ships code fixes on upgrade.
if [ -f "${DEFAULTS_DIR}/workspace/jira_dev_ticket.py" ]; then
  cp "${DEFAULTS_DIR}/workspace/jira_dev_ticket.py" "${WORKSPACE_DIR}/jira_dev_ticket.py"
  chmod 755 "${WORKSPACE_DIR}/jira_dev_ticket.py" 2>/dev/null || true
  echo "[init] ✓ Refreshed jira_dev_ticket.py (Jira dev-ticket helper)"
else
  echo "[init] ⚠ jira_dev_ticket.py not found in defaults — skipping"
fi

# IDENTITY.md: seed only if missing or still the unfilled OpenClaw default.
# Source of truth is the synced persona from ~/.llm_settings/agents/openclaw-identity.md
# (baked to ${DEFAULTS_DIR}/agents/openclaw-identity.md by sync-llm-settings.sh). This
# keeps OpenClaw's identity on its OWN path — Hermes' persona (hermes-soul.md) is NEVER
# loaded here. Fall back to the legacy workspace/IDENTITY.md only if the synced file is
# absent (e.g. an image built before the sync ran).
IDENTITY_FILE="${WORKSPACE_DIR}/IDENTITY.md"
IDENTITY_SRC="${DEFAULTS_DIR}/agents/openclaw-identity.md"
[ -f "${IDENTITY_SRC}" ] || IDENTITY_SRC="${DEFAULTS_DIR}/workspace/IDENTITY.md"
if [ ! -f "${IDENTITY_FILE}" ] || grep -q "_Fill this in during your first conversation_" "${IDENTITY_FILE}" 2>/dev/null; then
  cp "${IDENTITY_SRC}" "${IDENTITY_FILE}"
  echo "[init] ✓ Seeded IDENTITY.md from ${IDENTITY_SRC##*/} (OpenClaw identity)"
else
  echo "[init] ✓ IDENTITY.md already set — skipping"
fi

# context.md: seed only if missing — nightly cron overwrites daily
CONTEXT_FILE="${WORKSPACE_DIR}/memory/context.md"
mkdir -p "${WORKSPACE_DIR}/memory/journal"
if [ ! -f "${CONTEXT_FILE}" ]; then
  if [ -f "${DEFAULTS_DIR}/workspace/memory/context.md" ]; then
    cp "${DEFAULTS_DIR}/workspace/memory/context.md" "${CONTEXT_FILE}"
    echo "[init] ✓ Seeded context.md (initial operational context)"
  fi
else
  echo "[init] ✓ context.md already exists — skipping"
fi

# AGENTS.md: add "read BRAND.md" to the session startup checklist if absent.
AGENTS_FILE="${WORKSPACE_DIR}/AGENTS.md"
if [ -f "${AGENTS_FILE}" ] && ! grep -q "BRAND.md" "${AGENTS_FILE}" 2>/dev/null; then
  # Insert after the last numbered item in the "Every Session" section
  sed -i 's/4\. \*\*If in MAIN SESSION\*\*/5. Read `BRAND.md` — AgentShroud trademark \& communication standards\n4. **If in MAIN SESSION**/' "${AGENTS_FILE}"
  echo "[init] ✓ Added BRAND.md to AGENTS.md session startup checklist"
else
  echo "[init] ✓ AGENTS.md already references BRAND.md — skipping"
fi

# AGENTS.md: inject explicit SSH-lab-host access rules if absent.
# AGENTS.md (this vendor-scaffolded workspace file, NOT docker/config/openclaw/AGENTS.md)
# is the one file the project has confirmed local models (Qwen3, qwen2.5-coder,
# deepseek-r1) reliably obey for tool-use rules — SOUL.md's equivalent SSH section
# (workspace/SOUL.md "SSH Access") is not reliably read once OpenClaw fails over to a
# local model. Without this, a freshly-scaffolded (or pre-2026-07-29) AGENTS.md has
# zero SSH guidance, so a local-model run tries raw ssh/ping against lab hosts and
# fails (no LAN route, no Tailscale daemon in this container) — Hermes never hit this
# because it has a single always-refreshed SOUL.md and no local-model fallback split.
if [ -f "${AGENTS_FILE}" ] && ! grep -q "agentshroud-ssh-exec.sh" "${AGENTS_FILE}" 2>/dev/null; then
  SSH_SECTION_FILE="$(mktemp)"
  cat > "${SSH_SECTION_FILE}" <<'SSHDOC'

## SSH Access (Lab Hosts)

You are inside a Docker container with NO LAN route and NO Tailscale daemon. Raw `ssh`,
`ping`, and Tailscale hostnames (`*.ts.net`) all FAIL from here — this applies regardless
of which model backend (cloud or local) is currently active. The ONLY way to reach a lab
host is the baked-in helper `agentshroud-ssh-exec.sh <host> "<command>" "<reason>"
"<optional-cwd>"`, which routes through the AgentShroud gateway's `/ssh/exec` endpoint.
NEVER use raw `ssh`, `ping`, or Tailscale hostnames — and do not hand-write a
`curl http://gateway:8080/ssh/exec` call either; use the helper script.

| Host | Address | User | Purpose |
|------|---------|------|---------|
| `marvin` | 192.168.7.137 | agentshroud-bot | macOS dev workstation (Colima Docker runtime) |
| `raspberrypi` | 192.168.7.25 | agentshroud-bot | Home lab Pi |
| `trillian` | 192.168.7.103 | agentshroud-bot | Linux server (ethernet) |

You have this access. Never claim you "cannot connect" as a blanket refusal — attempt the
operation via `agentshroud-ssh-exec.sh` first. If it genuinely fails, report the real
`stderr`/`exit_code` and diagnose from there.
SSHDOC
  if grep -q "^Don't ask permission\. Just do it\.\$" "${AGENTS_FILE}"; then
    sed -i "/^Don't ask permission\. Just do it\.\$/r ${SSH_SECTION_FILE}" "${AGENTS_FILE}"
  else
    cat "${SSH_SECTION_FILE}" >> "${AGENTS_FILE}"
  fi
  rm -f "${SSH_SECTION_FILE}"
  echo "[init] ✓ Added SSH lab-host access rules to AGENTS.md (local-model reliability fix)"
else
  echo "[init] ✓ AGENTS.md already documents agentshroud-ssh-exec.sh — skipping"
fi

# ── 3b. Collaborator workspace files ─────────────────────────────────────────
# SOUL.md    — always refresh (authoritative anti-hallucination rules)
# PUBLIC-INFO.md — seed only if missing (collaborator can't overwrite project info)
#
# The collaborator agent runs in a separate workspace at .agentshroud/collaborator-workspace/.
# Without these files the agent has no anti-hallucination rules and fabricates
# fake security block messages instead of answering questions normally.

COLLAB_WORKSPACE_DIR="${OPENCLAW_DIR}/collaborator-workspace"
COLLAB_DEFAULTS="${DEFAULTS_DIR}/collaborator-workspace"

if [ -d "${COLLAB_DEFAULTS}" ]; then
  mkdir -p "${COLLAB_WORKSPACE_DIR}"

  # SOUL.md: always overwrite — authoritative, must match repo on every restart
  if [ -f "${COLLAB_DEFAULTS}/SOUL.md" ]; then
    cp "${COLLAB_DEFAULTS}/SOUL.md" "${COLLAB_WORKSPACE_DIR}/SOUL.md"
    echo "[init] ✓ Refreshed collaborator SOUL.md (anti-hallucination rules)"
  fi

  # PUBLIC-INFO.md: seed only if missing
  if [ ! -f "${COLLAB_WORKSPACE_DIR}/PUBLIC-INFO.md" ] && [ -f "${COLLAB_DEFAULTS}/PUBLIC-INFO.md" ]; then
    cp "${COLLAB_DEFAULTS}/PUBLIC-INFO.md" "${COLLAB_WORKSPACE_DIR}/PUBLIC-INFO.md"
    echo "[init] ✓ Seeded collaborator PUBLIC-INFO.md"
  else
    echo "[init] ✓ Collaborator PUBLIC-INFO.md already present — skipping"
  fi
else
  echo "[init] ⚠ Collaborator workspace defaults not found at ${COLLAB_DEFAULTS} — skipping"
fi

# ── 3c. Claude Code config — agents, skills, hooks, ORCHESTRATOR.md ──────────
# Always refresh on every startup so repo changes take effect after rebuild.
# Hooks fail gracefully (check for tools before running) so safe in container.

CLAUDE_DEFAULTS="/app/config-defaults/claude"
CLAUDE_CONFIG_DIR="${WORKSPACE_DIR}/.claude"

if [ -d "${CLAUDE_DEFAULTS}" ]; then
  mkdir -p "${CLAUDE_CONFIG_DIR}"

  # settings.json and ORCHESTRATOR.md — always overwrite (authoritative from image)
  [ -f "${CLAUDE_DEFAULTS}/settings.json" ] && cp "${CLAUDE_DEFAULTS}/settings.json" "${CLAUDE_CONFIG_DIR}/settings.json"
  [ -f "${CLAUDE_DEFAULTS}/ORCHESTRATOR.md" ] && cp "${CLAUDE_DEFAULTS}/ORCHESTRATOR.md" "${CLAUDE_CONFIG_DIR}/ORCHESTRATOR.md"

  # agents/ — always overwrite (authoritative from image)
  if [ -d "${CLAUDE_DEFAULTS}/agents" ]; then
    mkdir -p "${CLAUDE_CONFIG_DIR}/agents"
    cp -r "${CLAUDE_DEFAULTS}/agents/"* "${CLAUDE_CONFIG_DIR}/agents/" 2>/dev/null || true
  fi

  # skills/ — always overwrite (authoritative from image)
  if [ -d "${CLAUDE_DEFAULTS}/skills" ]; then
    mkdir -p "${CLAUDE_CONFIG_DIR}/skills"
    cp -r "${CLAUDE_DEFAULTS}/skills/"* "${CLAUDE_CONFIG_DIR}/skills/" 2>/dev/null || true
  fi

  # scripts/ (hook scripts) — always overwrite, ensure executable
  if [ -d "${CLAUDE_DEFAULTS}/scripts" ]; then
    mkdir -p "${CLAUDE_CONFIG_DIR}/scripts"
    cp -r "${CLAUDE_DEFAULTS}/scripts/"* "${CLAUDE_CONFIG_DIR}/scripts/" 2>/dev/null || true
    find "${CLAUDE_CONFIG_DIR}/scripts" -type f -name "*.sh" -exec chmod +x {} + 2>/dev/null || true
  fi

  echo "[init] ✓ Refreshed .claude config ($(ls "${CLAUDE_CONFIG_DIR}/agents" 2>/dev/null | wc -l | tr -d ' ') agents, $(ls "${CLAUDE_CONFIG_DIR}/skills" 2>/dev/null | wc -l | tr -d ' ') skills, hooks)"
else
  echo "[init] ⚠ Claude config defaults not found at ${CLAUDE_DEFAULTS} — skipping"
fi

# ── 3d. Gemini CLI config — agents, GEMINI.md, settings.json ─────────────────
# Always refresh on every startup so repo changes take effect after rebuild.

GEMINI_DEFAULTS="/app/config-defaults/gemini"
GEMINI_CONFIG_DIR="${WORKSPACE_DIR}/.gemini"

if [ -d "${GEMINI_DEFAULTS}" ]; then
  mkdir -p "${GEMINI_CONFIG_DIR}"

  [ -f "${GEMINI_DEFAULTS}/GEMINI.md" ] && cp "${GEMINI_DEFAULTS}/GEMINI.md" "${GEMINI_CONFIG_DIR}/GEMINI.md"
  [ -f "${GEMINI_DEFAULTS}/settings.json" ] && cp "${GEMINI_DEFAULTS}/settings.json" "${GEMINI_CONFIG_DIR}/settings.json"

  if [ -d "${GEMINI_DEFAULTS}/agents" ]; then
    mkdir -p "${GEMINI_CONFIG_DIR}/agents"
    cp -r "${GEMINI_DEFAULTS}/agents/"* "${GEMINI_CONFIG_DIR}/agents/" 2>/dev/null || true
  fi

  echo "[init] ✓ Refreshed .gemini config ($(ls "${GEMINI_CONFIG_DIR}/agents" 2>/dev/null | wc -l | tr -d ' ') agents)"
else
  echo "[init] ⚠ Gemini config defaults not found at ${GEMINI_DEFAULTS} — skipping"
fi

# ── 3e. Codex config — agents, AGENTS.md, config.toml ────────────────────────
# Always refresh on every startup so repo changes take effect after rebuild.

CODEX_DEFAULTS="/app/config-defaults/codex"
CODEX_CONFIG_DIR="${WORKSPACE_DIR}/.codex"

if [ -d "${CODEX_DEFAULTS}" ]; then
  mkdir -p "${CODEX_CONFIG_DIR}"

  [ -f "${CODEX_DEFAULTS}/AGENTS.md" ] && cp "${CODEX_DEFAULTS}/AGENTS.md" "${CODEX_CONFIG_DIR}/AGENTS.md"
  [ -f "${CODEX_DEFAULTS}/config.toml" ] && cp "${CODEX_DEFAULTS}/config.toml" "${CODEX_CONFIG_DIR}/config.toml"

  if [ -d "${CODEX_DEFAULTS}/agents" ]; then
    mkdir -p "${CODEX_CONFIG_DIR}/agents"
    cp -r "${CODEX_DEFAULTS}/agents/"* "${CODEX_CONFIG_DIR}/agents/" 2>/dev/null || true
  fi

  echo "[init] ✓ Refreshed .codex config ($(ls "${CODEX_CONFIG_DIR}/agents" 2>/dev/null | wc -l | tr -d ' ') agents)"
else
  echo "[init] ⚠ Codex config defaults not found at ${CODEX_DEFAULTS} — skipping"
fi

# ── 4. Memory persistence — backup/restore across fresh installs ─────────────
# Memory files (MEMORY.md, memory/*.md) are the bot's continuity.
# They live on the workspace volume, which survives rebuilds but not volume
# deletion. A host-mounted backup directory provides durability across
# fresh installs, volume resets, and machine migrations.

MEMORY_BACKUP_DIR="/app/memory-backups"
MEMORY_DIR="${WORKSPACE_DIR}/memory"
MEMORY_FILE="${WORKSPACE_DIR}/MEMORY.md"

# Restore: independently restore each memory artifact if missing from workspace.
# Each check is independent so a partial backup (e.g. memory/ present but MEMORY.md
# missing) still restores whatever is available.
if [ -d "${MEMORY_BACKUP_DIR}" ] && [ "$(ls -A ${MEMORY_BACKUP_DIR} 2>/dev/null)" ]; then
  _restored=0
  # MEMORY.md — restore if missing from workspace and present in backup
  if [ ! -f "${MEMORY_FILE}" ] && [ -f "${MEMORY_BACKUP_DIR}/MEMORY.md" ]; then
    cp "${MEMORY_BACKUP_DIR}/MEMORY.md" "${MEMORY_FILE}"
    echo "[init] ✓ Restored MEMORY.md"
    _restored=$((_restored + 1))
  fi
  # memory/ directory — restore if missing or empty
  if { [ ! -d "${MEMORY_DIR}" ] || [ -z "$(ls -A "${MEMORY_DIR}" 2>/dev/null)" ]; } && [ -d "${MEMORY_BACKUP_DIR}/memory" ]; then
    mkdir -p "${MEMORY_DIR}"
    cp -r "${MEMORY_BACKUP_DIR}/memory/"* "${MEMORY_DIR}/" 2>/dev/null || true
    echo "[init] ✓ Restored memory/ directory ($(ls "${MEMORY_DIR}" 2>/dev/null | wc -l | tr -d ' ') files)"
    _restored=$((_restored + 1))
  fi
  # Workspace files — restore each independently if missing
  for f in USER.md TOOLS.md HEARTBEAT.md; do
    if [ ! -f "${WORKSPACE_DIR}/${f}" ] && [ -f "${MEMORY_BACKUP_DIR}/${f}" ]; then
      cp "${MEMORY_BACKUP_DIR}/${f}" "${WORKSPACE_DIR}/${f}"
      echo "[init] ✓ Restored ${f}"
      _restored=$((_restored + 1))
    fi
  done
  if [ "${_restored}" -eq 0 ]; then
    echo "[init] ✓ Memory already present — no restore needed"
  fi
else
  echo "[init] ✓ No memory backup found (first-ever install or backup not mounted)"
fi

# Backup: save current memory to backup directory (runs every startup)
if [ -d "${MEMORY_BACKUP_DIR}" ]; then
  if [ -f "${MEMORY_FILE}" ] || [ -d "${MEMORY_DIR}" ]; then
    if touch "${MEMORY_BACKUP_DIR}/.write-test" 2>/dev/null && rm -f "${MEMORY_BACKUP_DIR}/.write-test"; then
      [ -f "${MEMORY_FILE}" ] && cp -f "${MEMORY_FILE}" "${MEMORY_BACKUP_DIR}/MEMORY.md"
      if [ -d "${MEMORY_DIR}" ]; then
        mkdir -p "${MEMORY_BACKUP_DIR}/memory"
        cp -rf "${MEMORY_DIR}/"* "${MEMORY_BACKUP_DIR}/memory/" 2>/dev/null || true
      fi
      for f in USER.md TOOLS.md HEARTBEAT.md; do
        [ -f "${WORKSPACE_DIR}/${f}" ] && cp -f "${WORKSPACE_DIR}/${f}" "${MEMORY_BACKUP_DIR}/${f}"
      done
      echo "[init] ✓ Memory backed up to ${MEMORY_BACKUP_DIR}"
    else
      echo "[init] ⚠ Memory backup mount is read-only — skipping backup (memory NOT persisted to host)"
    fi
  fi
fi

# ── 4. SSH config — always refresh from image (approved host allowlist) ──────
# Authoritative allowlist of approved SSH hosts.
# Overwrites on every startup so repo changes take effect on next restart.
# To add a new host: update docker/config/ssh/config in the repo, rebuild image.

SSH_CONFIG_SRC="/app/config-defaults/ssh/config"
SSH_TMP="/home/node/.ssh-tmp"

# SECURITY (H1): SSH volume is mounted read-only.
# - SSH key stays in the RO volume (/home/node/.ssh/id_ed25519)
# - Config and known_hosts go to tmpfs (/home/node/.ssh-tmp/)
# - OpenClaw SSH commands will use the tmpfs config

if [ -f "${SSH_CONFIG_SRC}" ]; then
  mkdir -p "${SSH_TMP}"
  cp "${SSH_CONFIG_SRC}" "${SSH_TMP}/config"
  chmod 600 "${SSH_TMP}/config"
  # Ensure IdentityFile points to RO volume key (absolute path)
  sed -i 's|~/.ssh/id_ed25519|/home/node/.ssh/id_ed25519|g' "${SSH_TMP}/config"
  # known_hosts in tmpfs (ephemeral, resets on restart)
  printf '\n# H1 fix: known_hosts in tmpfs\nHost *\n    UserKnownHostsFile /home/node/.ssh-tmp/known_hosts\n' >> "${SSH_TMP}/config"
  echo "[init] ✓ SSH config in tmpfs (key volume is read-only)"
else
  echo "[init] ⚠ SSH config defaults not found — skipping"
fi
