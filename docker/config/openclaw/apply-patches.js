#!/usr/bin/env node
// Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
/**
 * apply-patches.js — Idempotent openclaw.json patch script.
 */

'use strict';

const fs = require('fs');
const path = require('path');

const configPath = process.argv[2] ||
  (fs.existsSync('/home/node/.agentshroud/openclaw.json')
    ? '/home/node/.agentshroud/openclaw.json'
    : '/home/node/.openclaw/openclaw.json');

let config = {};
let isNew = false;

if (fs.existsSync(configPath)) {
  try {
    config = JSON.parse(fs.readFileSync(configPath, 'utf8'));
  } catch (err) {
    const ts = new Date().toISOString().replace(/[:.]/g, '-');
    const quarantinePath = `${configPath}.corrupt-${ts}.bak`;
    try {
      fs.renameSync(configPath, quarantinePath);
      console.error(`[init-patch] WARNING: invalid JSON in ${configPath}; moved to ${quarantinePath}`);
    } catch (renameErr) {
      console.error(
        `[init-patch] WARNING: invalid JSON in ${configPath} and failed to quarantine (${renameErr.message}); continuing with fresh config`
      );
    }
    config = {};
    isNew = true;
  }
} else {
  console.log(`[init-patch] ${configPath} not found — creating seed file`);
  isNew = true;
  fs.mkdirSync(path.dirname(configPath), { recursive: true });
}

let changed = false;
const MODEL_MODE = String(process.env.AGENTSHROUD_MODEL_MODE || 'local').toLowerCase();
// The local provider key is derived from MODEL_MODE, never trusted from
// AGENTSHROUD_LOCAL_MODEL_REF's own prefix — that ref can carry a stale/
// wrong provider prefix (e.g. left over from a prior mode) while the actual
// provider registered under config.models.providers below is always mode-
// derived. Building LOCAL_MODEL_REF from the same LOCAL_PROVIDER_KEY keeps
// the primary model and the registered provider from ever diverging, so
// this stays correct across future local-model swaps without requiring the
// ref's prefix to be kept in sync by hand. Incident: 2026-09-04 — OpenClaw's
// primary model pointed at "openai-local/<model>" while only "ollama" was
// registered, so every job failed with FailoverError: Unknown model.
const LOCAL_PROVIDER_KEY = MODEL_MODE === 'local-multi' ? 'openai-local' : 'ollama';
const LOCAL_MODEL_NAME =
  process.env.AGENTSHROUD_LOCAL_MODEL ||
  (process.env.AGENTSHROUD_LOCAL_MODEL_REF || '').split('/').slice(-1)[0] ||
  'qwen3:14b';
const LOCAL_MODEL_REF = `${LOCAL_PROVIDER_KEY}/${LOCAL_MODEL_NAME}`;
const CLOUD_MODEL_REF = process.env.AGENTSHROUD_CLOUD_MODEL_REF || 'anthropic/claude-opus-4-6';
const inferredMainModel = MODEL_MODE === 'cloud' ? CLOUD_MODEL_REF : LOCAL_MODEL_REF;
const MAIN_MODEL = process.env.OPENCLAW_MAIN_MODEL || inferredMainModel;
const OLLAMA_BASE_URL_RAW = process.env.OLLAMA_BASE_URL || 'http://gateway:8080/v1';
const OLLAMA_PROVIDER_API = process.env.OPENCLAW_OLLAMA_API || 'ollama';
const OLLAMA_BASE_URL = /\/v1\/?$/i.test(OLLAMA_BASE_URL_RAW)
  ? OLLAMA_BASE_URL_RAW.replace(/\/+$/, '')
  : `${OLLAMA_BASE_URL_RAW.replace(/\/+$/, '')}/v1`;

// LM Studio provider (Anchor + Coding models via OpenAI-compatible API on port 1234)
const LMSTUDIO_BASE_URL_RAW = process.env.LMSTUDIO_API_BASE || 'http://host.docker.internal:1234';
const LMSTUDIO_BASE_URL = /\/v1\/?$/i.test(LMSTUDIO_BASE_URL_RAW)
  ? LMSTUDIO_BASE_URL_RAW.replace(/\/+$/, '')
  : `${LMSTUDIO_BASE_URL_RAW.replace(/\/+$/, '')}/v1`;
const LMSTUDIO_ANCHOR_MODEL = process.env.AGENTSHROUD_ANCHOR_MODEL || 'qwen3.8-27b-mlx';
const LMSTUDIO_CODING_MODEL = process.env.AGENTSHROUD_CODING_MODEL || 'qwen2.5-coder:32b';

// Patch 0: agents.defaults.model (startup/default model resolution path)
config.agents = config.agents || {};
config.agents.defaults = config.agents.defaults || {};
config.commands = config.commands || {};
// commands.ownerDisplay / ownerDisplaySecret retired in OpenClaw 2026.9.6 —
// "Unrecognized key" schema-validate failure; vendor now always renders owner
// ids raw (no more hash-masking option). Strip any stale value from an older
// config so validate doesn't reject it.
if ('ownerDisplay' in config.commands) { delete config.commands.ownerDisplay; changed = true; }
if ('ownerDisplaySecret' in config.commands) { delete config.commands.ownerDisplaySecret; changed = true; }
// agents.ownership: OpenClaw 2026.9.6 requires an explicit ownership marker
// for any multi-agent roster with no single agents.list[].default=true entry
// (this AgentShroud config always seeds >=2 agents — collaborator + per-collaborator
// + group-project — with none marked default). Schema-validate failure otherwise:
// "multi-agent rosters require agents.ownership=\"explicit\"...". Vendor's own
// `openclaw doctor --fix` stamps this same value for the same condition.
if (config.agents.ownership !== 'explicit') {
  config.agents.ownership = 'explicit';
  changed = true;
}
const currentDefaultsModel =
  typeof config.agents.defaults.model === 'string'
    ? config.agents.defaults.model
    : (config.agents.defaults.model && config.agents.defaults.model.primary) || '';
if (currentDefaultsModel !== MAIN_MODEL) {
  config.agents.defaults.model = { primary: MAIN_MODEL };
  changed = true;
}
config.agents.defaults.models = config.agents.defaults.models || {};
if (!config.agents.defaults.models[MAIN_MODEL]) {
  config.agents.defaults.models[MAIN_MODEL] = { alias: 'local-qwen' };
  changed = true;
}
if (!config.agents.defaults.timeoutSeconds || config.agents.defaults.timeoutSeconds < 900) {
  config.agents.defaults.timeoutSeconds = 900;
  changed = true;
}

// Patch 0a1a: channels.telegram.streaming — normalize from string to object.
// Older OpenClaw configs stored streaming as a plain string (e.g. "partial").
// Newer OpenClaw schema (2026.3+) requires it to be an object. This patch
// upgrades any string value to { mode: <value> } on every boot.
if (config.channels?.telegram && typeof config.channels.telegram.streaming === 'string') {
  const mode = config.channels.telegram.streaming;
  config.channels.telegram.streaming = { mode };
  changed = true;
}

// Patch 0a1b: tools.web — enable web_fetch and wire BRAVE_API_KEY for web_search.
// Local models (qwen3-14b) will only call web tools if OpenClaw explicitly presents
// them with a configured API key. Without this patch, BRAVE_API_KEY stays in the
// environment but is never surfaced to the tools config, and web_search silently
// omits the key causing the tool to be skipped.
config.tools = config.tools || {};
config.tools.web = config.tools.web || {};
config.tools.web.fetch = config.tools.web.fetch || {};
if (!config.tools.web.fetch.enabled) {
  config.tools.web.fetch.enabled = true;
  changed = true;
}
// useTrustedEnvProxy: route web_fetch DNS through the gateway HTTPS proxy (HTTPS_PROXY env).
// The bot runs on an internal-true Docker network with no direct external DNS resolution,
// so local DNS lookups fail with EAI_AGAIN. Setting this true makes OpenClaw skip local
// DNS pinning and trust the operator-controlled gateway proxy to resolve and policy-check.
if (config.tools.web.fetch.useTrustedEnvProxy !== true) {
  config.tools.web.fetch.useTrustedEnvProxy = true;
  changed = true;
}
const BRAVE_KEY = process.env.BRAVE_API_KEY || '';
if (BRAVE_KEY) {
  // OpenClaw 2026.5+ moved search config to plugins.entries.brave.config.webSearch.
  // Schema allows ONLY { webSearch: { apiKey } } — no other fields.
  config.plugins = config.plugins || {};
  config.plugins.entries = config.plugins.entries || {};
  config.plugins.entries.brave = config.plugins.entries.brave || {};
  if (!config.plugins.entries.brave.enabled) { config.plugins.entries.brave.enabled = true; changed = true; }
  const braveWS = ((config.plugins.entries.brave.config = config.plugins.entries.brave.config || {}).webSearch =
    config.plugins.entries.brave.config.webSearch || {});
  if (braveWS.apiKey !== BRAVE_KEY) { braveWS.apiKey = BRAVE_KEY; changed = true; }
  // Legacy field for fallback (no additional props beyond provider)
  config.tools.web.search = config.tools.web.search || {};
  if (!config.tools.web.search.enabled) { config.tools.web.search.enabled = true; changed = true; }
  if (config.tools.web.search.provider !== 'brave') { config.tools.web.search.provider = 'brave'; changed = true; }
}

// Patch 0a1c: cron lane + agents.defaults timeout + compaction headroom.
// cron.maxConcurrentRuns retired in OpenClaw 2026.9.6 (RETIRED_TUNING_PATHS,
// no replacement key found) — "Unrecognized key" schema-validate failure.
// It previously serialised cron jobs (maxConcurrentRuns=1) so LM Studio never
// received more than one long-context request at a time, preventing KV-cache
// OOM crashes. FOLLOW-UP (flagged in Sunday upgrade report): verify whether
// 2026.9.6 now serialises cron runs by default, or whether this is a genuine
// capability loss that needs a different mitigation before relying on it.
config.cron = config.cron || {};
if ('maxConcurrentRuns' in config.cron) { delete config.cron.maxConcurrentRuns; changed = true; }

// agents.defaults timeout + compaction headroom.
// Cron jobs with long competitive intelligence prompts need >900s and a generous
// compaction buffer to avoid context-window resets mid-run.
config.agents = config.agents || {};
config.agents.defaults = config.agents.defaults || {};
if (config.agents.defaults.timeoutSeconds !== 1800) {
  config.agents.defaults.timeoutSeconds = 1800;
  changed = true;
}
config.agents.defaults.compaction = config.agents.defaults.compaction || { mode: 'safeguard' };
// reserveTokensFloor retired in OpenClaw 2026.9.6 (RETIRED_AGENT_TUNING_PATHS)
// — "Unrecognized key" schema-validate failure. It previously let OpenClaw
// decide compaction boundaries without a minimum floor (reserveTokensFloor=0),
// avoiding an LM Studio JIT-reload failure mode. Strip any stale value; no
// replacement key found in the vendor's legacy-migration table.
if ('reserveTokensFloor' in config.agents.defaults.compaction) {
  delete config.agents.defaults.compaction.reserveTokensFloor;
  changed = true;
}

// Patch 0a2: tools.exec — set security to 'full' for container environment.
// The bot runs inside a Docker container which is already isolated; 'full' allows
// all commands within the container (ssh, cat, df, curl, etc.) without needing
// a separate exec-approvals allowlist file.
// Note: 'allowlist' mode reads approved commands from exec-approvals.json, NOT from
// openclaw.json — the 'allowlist' key is not valid in the config schema.
config.tools = config.tools || {};
config.tools.exec = config.tools.exec || {};
if (config.tools.exec.security !== 'full') {
  config.tools.exec.security = 'full';
  changed = true;
}
// Remove any stale invalid 'allowlist' key if it exists from a prior bad patch.
if ('allowlist' in config.tools.exec) {
  delete config.tools.exec.allowlist;
  changed = true;
}
// Enable elevated tools for the owner on Telegram (needed for SSH to lab hosts).
config.tools.elevated = config.tools.elevated || {};
if (!config.tools.elevated.enabled) {
  config.tools.elevated.enabled = true;
  changed = true;
}
// allowFrom expects arrays of user IDs; ["*"] means all users on that channel.
// "cron" and "direct" are needed for cron jobs that use exec (e.g. read gateway_agent_token).
const desiredAllowFrom = { telegram: ['*'], slack: ['*'], webchat: ['*'], cron: ['*'], direct: ['*'] };
if (JSON.stringify(config.tools.elevated.allowFrom) !== JSON.stringify(desiredAllowFrom)) {
  config.tools.elevated.allowFrom = desiredAllowFrom;
  changed = true;
}

// Patch 0b: models.providers.ollama fallback registration.
// This gives OpenClaw an explicit provider + model definition even if dynamic
// model discovery is unavailable at startup.
// In local-multi mode all 3 models (Anchor, Coding, Reasoning) run under Ollama.
config.models = config.models || {};
config.models.providers = config.models.providers || {};
// In local-multi mode the provider key is "openai-local" (not "ollama") so OpenClaw
// uses OpenAI stream parsing instead of Ollama-native parsing. Reuses
// LOCAL_PROVIDER_KEY (computed above) rather than re-deriving it, so this
// registration can never drift from the primary model reference.
const PROVIDER_KEY = LOCAL_PROVIDER_KEY;
const currentProvider = config.models.providers[PROVIDER_KEY] || {};
// Context windows per model role (must match what the serving backend actually
// loads — a mismatch here causes OpenClaw's own precheck to falsely reject
// jobs as "context overflow" even when the real backend has headroom).
// Anchor: 262144 — rapid-mlx serving NVIDIA Nemotron 3.5 Lightning 30B-A3B
//   (switched 2026-08-19 from qwen3-14b's 32768 after a local-llms bake-off;
//   262144 is the model's verified native max_position_embeddings via
//   rapid-mlx's own /v1/models — no server flag reduces it).
// Reasoning (deepseek-r1-*): 16384 — smaller model, 16K is sufficient.
// Coding: 32768 — match anchor's old value; not yet re-verified against the
//   qwen3-coder-30b-a3b fallback's real capacity.
// 2026-12-27: anchor lowered 262144 -> 131072. local-llms moved :8002 to
//   Qwen4-35B-A3B (served id unchanged; /v1/models max_model_len 483191) for
//   prompt-injection resistance. Measured on marvin: ~41 tok/s output, ~815
//   tok/s prefill, so a 262144-token history needs >300 s just to prefill.
//   This is OpenClaw's compaction budget, not the model's limit: compacting at
//   131072 keeps a full-history request near 160 s of prefill.
const ANCHOR_CONTEXT_WINDOW = 131072;
const REASONING_CONTEXT_WINDOW = 16384;
const CODING_CONTEXT_WINDOW = 32768;

const providerModels = [
  {
    id: LOCAL_MODEL_NAME,
    name: LOCAL_MODEL_NAME,
    reasoning: false,
    input: ['text'],
    contextWindow: ANCHOR_CONTEXT_WINDOW,
    maxTokens: 8192,
  },
];
if (MODEL_MODE === 'local-multi') {
  const ANCHOR_MODEL_NAME = process.env.AGENTSHROUD_ANCHOR_MODEL || 'qwen3-14b';
  const CODING_MODEL_NAME = process.env.AGENTSHROUD_CODING_MODEL || 'qwen3-coder-30b-a3b-instruct';
  const REASONING_MODEL_NAME = process.env.AGENTSHROUD_REASONING_MODEL || 'deepseek-r1-0528-qwen3-8b';
  for (const [id, label, reasoning, ctxWin] of [
    [ANCHOR_MODEL_NAME, 'Anchor', false, ANCHOR_CONTEXT_WINDOW],
    [CODING_MODEL_NAME, 'Coding', false, CODING_CONTEXT_WINDOW],
    [REASONING_MODEL_NAME, 'Reasoning', true, REASONING_CONTEXT_WINDOW],
  ]) {
    if (!providerModels.some((m) => m.id === id)) {
      providerModels.push({ id, name: label + ' (' + id + ')', reasoning, input: ['text'], contextWindow: ctxWin, maxTokens: 8192 });
    }
  }
  // Remove stale "ollama" provider key from previous config to avoid dual-provider confusion.
  if (config.models.providers.ollama) {
    delete config.models.providers.ollama;
    changed = true;
  }
}
// Provider timeout: 1800s for local-multi — qwen3-14b at 40960 ctx takes 2-5 min prefill
// before the first token. 600s killed requests during that prefill window.
// Single-model mode: 600s (was 300s until 2026-12-27). With Qwen4 on :8002, a
// 131072-token prefill (~160 s) plus an 8192-token reply at ~41 tok/s (~200 s)
// exceeds 300s; 600s covers both with headroom.
const PROVIDER_TIMEOUT_SECONDS = MODEL_MODE === 'local-multi' ? 1800 : 600;
const desiredProvider = {
  baseUrl: OLLAMA_BASE_URL,
  api: OLLAMA_PROVIDER_API,
  apiKey: process.env.OLLAMA_API_KEY || 'lm-studio',
  timeoutSeconds: PROVIDER_TIMEOUT_SECONDS,
  models: providerModels,
};
if (JSON.stringify(currentProvider) !== JSON.stringify(desiredProvider)) {
  config.models.providers[PROVIDER_KEY] = desiredProvider;
  changed = true;
}
// OPENCLAW_MAIN_MODEL can name a local provider other than the MODEL_MODE-
// derived one (dev: MODE=local with an openai-local/<model> ref). Declare that
// provider here too. OpenClaw 2026.10.6's `doctor --fix` treats a model whose
// provider no models.providers entry declares as stale: it strips every
// per-agent model pin and replaces agents.defaults.model with a cloud model
// (dev, 2026-10-25: collaborators silently routed to openai/gpt-6-astra).
const MAIN_PROVIDER_KEY = MAIN_MODEL.includes('/') ? MAIN_MODEL.split('/')[0] : '';
if ((MAIN_PROVIDER_KEY === 'ollama' || MAIN_PROVIDER_KEY === 'openai-local') && MAIN_PROVIDER_KEY !== PROVIDER_KEY) {
  const mainModelName = MAIN_MODEL.split('/').slice(1).join('/');
  const desiredMainProvider = {
    ...desiredProvider,
    // 2026-11-15: 'openai' is not in OpenClaw 2026.11's models.providers.*.api enum
    // (openai-completions|openai-responses|...). Writing it left openclaw.json invalid
    // whenever `doctor --fix` could not normalize it, which crash-looped the container.
    api: MAIN_PROVIDER_KEY === 'ollama' ? 'ollama' : 'openai-completions',
    models: providerModels.some((m) => m.id === mainModelName)
      ? providerModels
      : [{ ...providerModels[0], id: mainModelName, name: mainModelName }, ...providerModels],
  };
  if (JSON.stringify(config.models.providers[MAIN_PROVIDER_KEY] || {}) !== JSON.stringify(desiredMainProvider)) {
    config.models.providers[MAIN_PROVIDER_KEY] = desiredMainProvider;
    changed = true;
  }
}

// Patch 0c: models.providers.lmstudio — only registered when LMSTUDIO_API_BASE is
// explicitly set (i.e. user has LM Studio running alongside Ollama).
// In the default local-multi setup all models run under Ollama; this block is a no-op.
if (process.env.LMSTUDIO_API_BASE) {
  const currentLmStudio = config.models.providers.lmstudio || {};
  const desiredLmStudio = {
    baseUrl: LMSTUDIO_BASE_URL,
    api: 'openai-completions',
    apiKey: 'lm-studio',
    timeoutSeconds: PROVIDER_TIMEOUT_SECONDS,
    models: [
      {
        id: LMSTUDIO_ANCHOR_MODEL,
        name: 'Anchor (' + LMSTUDIO_ANCHOR_MODEL + ')',
        reasoning: false,
        input: ['text'],
        contextWindow: ANCHOR_CONTEXT_WINDOW,
        maxTokens: 8192,
      },
      {
        id: LMSTUDIO_CODING_MODEL,
        name: 'Coding (' + LMSTUDIO_CODING_MODEL + ')',
        reasoning: false,
        input: ['text'],
        contextWindow: CODING_CONTEXT_WINDOW,
        maxTokens: 8192,
      },
    ],
  };
  if (JSON.stringify(currentLmStudio) !== JSON.stringify(desiredLmStudio)) {
    config.models.providers.lmstudio = desiredLmStudio;
    console.log('[init-patch] Registered LM Studio provider with Anchor + Coding models');
    changed = true;
  }
}

// Roster shape: OpenClaw 2026.10.6 retired agents.list for keyed
// agents.entries ({ <id>: {...} }). When both exist, `openclaw doctor --fix`
// keeps entries and deletes list — so roster patches written only to the list
// were silently discarded every boot, and OpenClaw's own entries kept no
// per-agent model pin (agents fell back to the default model) and a stale
// collaborator tool deny-list (dev, 2026-10-25). The patches below work on
// config.agents.list as an in-memory array; a keyed roster is loaded from
// entries here and written back as entries just before the file is saved.
// A list-only roster (OpenClaw < 2026.10.6) is left as a list.
const ROSTER_KEYED =
  config.agents.entries !== null &&
  typeof config.agents.entries === 'object' &&
  !Array.isArray(config.agents.entries);
if (ROSTER_KEYED) {
  if ('list' in config.agents) changed = true;
  config.agents.list = Object.entries(config.agents.entries).map(([id, entry]) => ({ ...entry, id }));
}

// Patch 0d: image generation → local FLUX.1-schnell via the AgentShroud gateway
// (owner directive 2026-12-25). The gateway forwards POST
// gateway:8080/v1/images/generations to the host FLUX server (:8239), clamps sizes
// to its 1024 max and retries its 503 "try again later" (gateway/proxy/llm_proxy.py).
//
// Provider: OpenClaw's OpenAI-compatible "litellm" image provider, NOT "openai".
// gateway is a private address and OpenClaw's SSRF guard blocks private image
// endpoints. The litellm provider honours the provider-scoped
// models.providers.litellm.request.allowPrivateNetwork opt-in; OpenClaw
// 2026.12.17's openai image runtime ignores the scoped opt-in (it passes an
// explicit false) and only honours the GLOBAL browser.ssrfPolicy switch, which
// would open every private host to the browser tool. Never set that switch.
//
// fallbacks: [] — no configured cloud fallback. This alone does NOT stop OpenClaw
// adding keyed cloud providers (google, openai) after a FLUX failure: the
// `openclaw infer image generate` path still did on prod 2026-12-27 (SCRUM-851).
// docker/scripts/patch-openclaw-media-fallback.sh (image build) closes that.
// "local" is FLUX's placeholder key, not a credential.
{
  const IMAGE_BASE_URL = (process.env.AGENTSHROUD_IMAGE_GEN_BASE_URL || 'http://gateway:8080/v1').replace(/\/+$/, '');
  const desiredImageProvider = {
    baseUrl: IMAGE_BASE_URL,
    api: 'openai-completions',
    apiKey: 'local', // pragma: allowlist secret
    timeoutSeconds: 420,
    request: { allowPrivateNetwork: true },
    models: [],
  };
  if (JSON.stringify(config.models.providers.litellm || {}) !== JSON.stringify(desiredImageProvider)) {
    config.models.providers.litellm = desiredImageProvider;
    changed = true;
  }
  config.agents.defaults.mediaModels = config.agents.defaults.mediaModels || {};
  const desiredImage = { primary: 'litellm/flux1-schnell', timeoutMs: 420000, fallbacks: [] };
  if (JSON.stringify(config.agents.defaults.mediaModels.image || {}) !== JSON.stringify(desiredImage)) {
    config.agents.defaults.mediaModels.image = desiredImage;
    changed = true;
  }
}

// Patch 1: agents.list
config.agents.list = config.agents.list || [];
const hasMain = config.agents.list.some((a) => a.id === 'main');
if (!hasMain) {
  config.agents.list.unshift({ id: 'main', name: 'AgentShroud Main Agent', model: MAIN_MODEL });
  changed = true;
} else {
  if (config.agents.list[0].id !== 'main') {
    const idx = config.agents.list.findIndex((a) => a.id === 'main');
    const [mainEntry] = config.agents.list.splice(idx, 1);
    config.agents.list.unshift(mainEntry);
    changed = true;
  }
  if (config.agents.list[0].model !== MAIN_MODEL) {
    config.agents.list[0].model = MAIN_MODEL;
    changed = true;
  }
}

// Trimmed 2026-08-18 (owner directive) — removed 8545356403 (Chris Shelton),
// 15712621992 (Gabriel Fuentes), 8526379012 (TJ Winter), 8633775668 (Ana):
// none had any real human-sent message in their session transcripts, only
// automated heartbeat/system entries. Mirrors the same trim in
// gateway/security/rbac_config.py's collaborator_user_ids — keep both in
// sync if this list changes again.
const COLLABORATOR_IDS = {
  '8506022825': 'Brett Galura',
  '8279589982': 'Steve Hay',
  '7614658040': 'Isaiah (collaborator test)',
};
const OWNER_TELEGRAM_ID = '8096968754';

// Collaborator tool restriction profiles.
// OpenClaw supports 4 profiles: 'minimal', 'coding', 'messaging', 'full'.
// 'minimal' → file tools only (read/write/edit). 'full' → all tools including web_search, web_fetch.
// Restrictive/project_scoped tier uses 'minimal'; full_access tier uses 'full'.
const _COLLAB_TOOL_DENY = [
  'exec', 'process', 'gateway', 'cron', 'message',
  'sessions_spawn', 'sessions_send', 'subagents',
  'memory_search', 'memory_get', 'tts', 'pdf',
  'nodes', 'browser', 'canvas', 'agents_list',
  'sessions_list', 'sessions_history', 'session_status',
  'image', 'web_fetch', 'web_search',
];

// full_access tier: profile:'full' provides web_search/web_fetch.
// Deny list still blocks exec/process/gateway/cron/sessions/agent introspection.
const _COLLAB_TOOL_DENY_FULL_ACCESS = [
  'exec', 'process', 'gateway', 'cron', 'message',
  'sessions_spawn', 'sessions_send', 'subagents',
  'memory_search', 'memory_get',
  'nodes', 'agents_list',
  'sessions_list', 'sessions_history', 'session_status',
  'canvas',
];

// Parse TEAMS_JSON early so _resolveCollabToolConfig can inspect group collab_mode
// before per-collaborator agents are created. Patch 1c will reuse this variable.
const TEAMS_JSON_RAW = process.env.AGENTSHROUD_TEAMS_JSON || '';
let _teamsJsonParsed = null;
try { if (TEAMS_JSON_RAW) _teamsJsonParsed = JSON.parse(TEAMS_JSON_RAW); } catch (e) {}

const COLLAB_LOCAL_INFO_ONLY = (process.env.AGENTSHROUD_COLLAB_LOCAL_INFO_ONLY || '1').trim().toLowerCase();
const _is_global_full_access = ['0', 'false', 'no'].includes(COLLAB_LOCAL_INFO_ONLY);

// Load per-user mode overrides from group_overrides.json (gateway-data volume).
let _userOverrides = {};
try {
  const _overridesPath = '/home/node/agentshroud/gateway-data/group_overrides.json';
  const _overridesRaw = require('fs').readFileSync(_overridesPath, 'utf-8');
  _userOverrides = JSON.parse(_overridesRaw).__user_overrides__ || {};
} catch (e) { /* file may not exist yet */ }

// Resolve tool config (profile + deny list) for a collaborator.
// Priority: per-user override in group_overrides.json → group collab_mode → global env var.
function _resolveCollabToolConfig(uid, teamsJson) {
  let isFullAccess = false;
  // 1. Per-user override
  if (uid && _userOverrides[uid] && _userOverrides[uid].collab_mode === 'full_access') {
    isFullAccess = true;
  }
  // 2. Group membership
  if (!isFullAccess && uid && teamsJson && teamsJson.groups) {
    for (const g of Object.values(teamsJson.groups)) {
      if (g.members && g.members.includes(uid) && g.collab_mode === 'full_access') {
        isFullAccess = true;
        break;
      }
    }
  }
  // 3. Global env var fallback
  if (!isFullAccess) isFullAccess = _is_global_full_access;
  return isFullAccess
    ? { profile: 'full', deny: _COLLAB_TOOL_DENY_FULL_ACCESS }
    : { profile: 'minimal', deny: _COLLAB_TOOL_DENY };
}

// Backward-compat: keep old name as alias
function _resolveCollabDenyList(uid, teamsJson) {
  return _resolveCollabToolConfig(uid, teamsJson).deny;
}

const cIdx = config.agents.list.findIndex((a) => a.id === 'collaborator');
const { profile: _genericProfile, deny: _genericCollabDeny } = _resolveCollabToolConfig(null, _teamsJsonParsed);
if (cIdx < 0) {
  config.agents.list.push({
    id: 'collaborator',
    name: 'AgentShroud Collaborator',
    model: MAIN_MODEL,
    tools: { profile: _genericProfile, deny: _genericCollabDeny },
    skills: [],
    workspace: '.agentshroud/collaborator-workspace',
    // agents.entries.*.memorySearch moved to agents.entries.*.memory.search in
    // OpenClaw 2026.9.6 — "Unrecognized key" schema-validate failure otherwise.
    memory: { search: { enabled: false } },
  });
  console.log(`[init-patch] Added collaborator agent (${MAIN_MODEL}, profile:${_genericProfile})`);
  changed = true;
} else {
  if (config.agents.list[cIdx].model !== MAIN_MODEL) {
    config.agents.list[cIdx].model = MAIN_MODEL;
    changed = true;
  }
  if ('memorySearch' in config.agents.list[cIdx]) {
    delete config.agents.list[cIdx].memorySearch;
    config.agents.list[cIdx].memory = config.agents.list[cIdx].memory || {};
    config.agents.list[cIdx].memory.search = config.agents.list[cIdx].memory.search || { enabled: false };
    changed = true;
  }
  // Migrate stale workspace path from read-only rootfs to writable volume path
  if (config.agents.list[cIdx].workspace === 'collaborator-workspace') {
    config.agents.list[cIdx].workspace = '.agentshroud/collaborator-workspace';
    console.log('[init-patch] Migrated collaborator workspace to .agentshroud/collaborator-workspace');
    changed = true;
  }
  // Ensure tools config is current (correct profile + tier deny list)
  const existingTools = config.agents.list[cIdx].tools || {};
  if (existingTools.profile !== _genericProfile || existingTools.allow || JSON.stringify(existingTools.deny) !== JSON.stringify(_genericCollabDeny)) {
    config.agents.list[cIdx].tools = { profile: _genericProfile, deny: _genericCollabDeny };
    console.log(`[init-patch] Updated collaborator agent tools to profile:${_genericProfile} + deny list`);
    changed = true;
  }
}

// Patch 1b: bindings — owner + all collaborator IDs
config.bindings = Array.isArray(config.bindings) ? config.bindings : [];

const hasOwnerBinding = config.bindings.some(
  (b) => b.agentId === 'main' && b.match && b.match.peer && b.match.peer.id === OWNER_TELEGRAM_ID
);
if (!hasOwnerBinding) {
  config.bindings = config.bindings.filter(
    (b) => !(b.match && b.match.peer && b.match.peer.id === OWNER_TELEGRAM_ID)
  );
  config.bindings.unshift({
    agentId: 'main',
    match: { channel: 'telegram', peer: { kind: 'direct', id: OWNER_TELEGRAM_ID } },
  });
  console.log(`[init-patch] Added Telegram binding: ${OWNER_TELEGRAM_ID} → main`);
  changed = true;
}

// Per-collaborator isolated agents: each known collaborator gets their own agent
// with a dedicated workspace so memory never bleeds between collaborators or the owner.
for (const [collabId, collabName] of Object.entries(COLLABORATOR_IDS)) {
  const agentId = `collab-${collabId}`;
  const agentIdx = config.agents.list.findIndex((a) => a.id === agentId);
  const { profile: _collabProfile, deny: _collabDeny } = _resolveCollabToolConfig(collabId, _teamsJsonParsed);
  if (agentIdx < 0) {
    config.agents.list.push({
      id: agentId,
      name: `${collabName} (Collaborator)`,
      model: MAIN_MODEL,
      tools: { profile: _collabProfile, deny: _collabDeny },
      skills: [],
      workspace: `.agentshroud/collab-${collabId}`,
      memory: { search: { enabled: false } },
    });
    console.log(`[init-patch] Added per-collaborator agent: ${agentId} (${collabName}, profile:${_collabProfile})`);
    changed = true;
  } else {
    if (config.agents.list[agentIdx].model !== MAIN_MODEL) {
      config.agents.list[agentIdx].model = MAIN_MODEL;
      changed = true;
    }
    // Fix any agent with wrong profile or wrong tier deny list
    const existingTools = config.agents.list[agentIdx].tools || {};
    if (existingTools.profile !== _collabProfile || existingTools.allow || JSON.stringify(existingTools.deny) !== JSON.stringify(_collabDeny)) {
      config.agents.list[agentIdx].tools = { profile: _collabProfile, deny: _collabDeny };
      console.log(`[init-patch] Fixed ${agentId} tools: profile:${_collabProfile} + tier deny list`);
      changed = true;
    }
  }

  // Bind this collaborator's Telegram ID to their dedicated per-user agent.
  // Migrate any existing generic 'collaborator' binding to the per-user agent.
  const hasPerUserBind = config.bindings.some(
    (b) => b.agentId === agentId && b.match && b.match.peer && b.match.peer.id === collabId
  );
  if (!hasPerUserBind) {
    config.bindings = config.bindings.filter(
      (b) => !(b.match && b.match.peer && b.match.peer.id === collabId)
    );
    config.bindings.push({
      agentId: agentId,
      match: { channel: 'telegram', peer: { kind: 'direct', id: collabId } },
    });
    console.log(`[init-patch] Bound ${collabId} (${collabName}) → ${agentId}`);
    changed = true;
  }
}

// Patch 1c: group workspaces (V9-4E)
// Read AGENTSHROUD_TEAMS_JSON from env to discover groups and create shared workspace dirs.
// The sharedWorkspace field is set on each per-collaborator agent so the bot knows where
// the group's shared memory and workspace live on the config volume.
// Note: TEAMS_JSON_RAW is declared earlier (before Patch 1b) so _resolveCollabDenyList
// can inspect group collab_mode during per-collaborator agent creation.
if (TEAMS_JSON_RAW) {
  try {
    const teams = JSON.parse(TEAMS_JSON_RAW);
    const groups = teams.groups || {};
    for (const [groupId, group] of Object.entries(groups)) {
      const groupDir = `.agentshroud/groups/${groupId}`;
      const groupWorkspaceDir = `${groupDir}/workspace`;
      // Create group dirs on the config volume if they don't already exist
      if (!fs.existsSync(groupDir)) {
        fs.mkdirSync(groupDir, { recursive: true });
        console.log(`[init-patch] Created group workspace dir: ${groupDir}`);
      }
      if (!fs.existsSync(groupWorkspaceDir)) {
        fs.mkdirSync(groupWorkspaceDir, { recursive: true });
      }
      // Attach sharedWorkspace to each group member's per-collaborator agent
      const members = group.members || [];
      for (const memberId of members) {
        const agentId = `collab-${memberId}`;
        const agentIdx = config.agents.list.findIndex((a) => a.id === agentId);
        if (agentIdx >= 0 && config.agents.list[agentIdx].sharedWorkspace !== groupWorkspaceDir) {
          config.agents.list[agentIdx].sharedWorkspace = groupWorkspaceDir;
          changed = true;
        }
      }
    }
  } catch (e) {
    console.warn(`[init-patch] Could not parse AGENTSHROUD_TEAMS_JSON: ${e.message}`);
  }
}

// Patch 1d: group-project agent — broader tool access for collaborative team use.
// Allows web_search, web_fetch, memory_search, memory_get, image, pdf.
// Denies exec/process/gateway/cron/session management (same as collaborator).
const _GROUP_TOOL_DENY = [
  'exec', 'process', 'gateway', 'cron', 'message',
  'sessions_spawn', 'sessions_send', 'subagents',
  'nodes', 'agents_list',
  'sessions_list', 'sessions_history', 'session_status',
  'canvas',
];
const gpIdx = config.agents.list.findIndex((a) => a.id === 'group-project');
if (gpIdx < 0) {
  config.agents.list.push({
    id: 'group-project',
    name: 'AgentShroud Group Project',
    model: MAIN_MODEL,
    tools: { profile: 'minimal', deny: _GROUP_TOOL_DENY },
    skills: [],
    workspace: '.agentshroud/group-project',
    memory: { search: { enabled: true } },
  });
  console.log('[init-patch] Added group-project agent (web+memory enabled)');
  changed = true;
} else {
  if (config.agents.list[gpIdx].model !== MAIN_MODEL) {
    config.agents.list[gpIdx].model = MAIN_MODEL;
    changed = true;
  }
  const existingGpTools = config.agents.list[gpIdx].tools || {};
  if (JSON.stringify(existingGpTools.deny) !== JSON.stringify(_GROUP_TOOL_DENY)) {
    config.agents.list[gpIdx].tools = { profile: 'minimal', deny: _GROUP_TOOL_DENY };
    console.log('[init-patch] Updated group-project agent tool config');
    changed = true;
  }
}

// Patch 1e: multi-group allowlist — bind each allowlisted Telegram group to its own
// per-chat agent (group-{chatId}). This reconciles the agent-id scheme used by
// gateway/approval_queue/group_router.py (which expects "group-{chat_id}") with
// OpenClaw's binding model. The legacy single-ID var (AGENTSHROUD_GROUP_CHAT_ID) is
// accepted as a fallback for backward compat.
//
// Set AGENTSHROUD_GROUP_CHAT_IDS to a comma-separated list of Telegram group/supergroup
// chat IDs (negative integers). Example: "-1001234567890,-1009876543210"
// Legacy single-ID: AGENTSHROUD_GROUP_CHAT_ID (kept for compat, added to the list).
const _rawGroupIds = [
  process.env.AGENTSHROUD_GROUP_CHAT_IDS || '',
  process.env.AGENTSHROUD_GROUP_CHAT_ID || '',  // legacy compat
].join(',');
const GROUP_CHAT_IDS = _rawGroupIds
  .split(',')
  .map((s) => s.trim())
  .filter(Boolean);

for (const chatId of GROUP_CHAT_IDS) {
  // Each group gets its own agent id (group-{chatId}) so group_router.py can extract
  // the real chat_id from the agent_id prefix. Keep group-project as the fallback/default.
  const groupAgentId = `group-${chatId}`;

  // Ensure the per-chat group agent exists (idempotent: find by id before push).
  const existingAgentIdx = config.agents.list.findIndex((a) => a.id === groupAgentId);
  if (existingAgentIdx < 0) {
    config.agents.list.push({
      id: groupAgentId,
      name: `AgentShroud Group ${chatId}`,
      model: MAIN_MODEL,
      tools: { profile: 'minimal', deny: _GROUP_TOOL_DENY },
      skills: [],
      workspace: `.agentshroud/group-${chatId}`,
      memory: { search: { enabled: true } },
    });
    console.log(`[init-patch] Added per-chat group agent: ${groupAgentId}`);
    changed = true;
  }

  // Bind this chat id → its per-chat agent (idempotent).
  const hasBinding = config.bindings.some(
    (b) => b.agentId === groupAgentId && b.match && b.match.peer && b.match.peer.id === chatId
  );
  if (!hasBinding) {
    // Remove any stale binding for this chat id to a different agent (e.g. stale group-project).
    config.bindings = config.bindings.filter(
      (b) => !(b.match && b.match.peer && b.match.peer.id === chatId)
    );
    config.bindings.push({
      agentId: groupAgentId,
      match: { channel: 'telegram', peer: { kind: 'group', id: chatId } },
    });
    console.log(`[init-patch] Bound group chat ${chatId} → ${groupAgentId}`);
    changed = true;
  }
}

// Remove stale bindings for chat IDs that are no longer in the allowlist.
// This prevents orphaned group-{chatId} bindings from accumulating on the config volume.
const staleGroupBindings = config.bindings.filter(
  (b) =>
    b.agentId &&
    b.agentId.startsWith('group-') &&
    b.agentId !== 'group-project' &&
    b.match && b.match.peer &&
    !GROUP_CHAT_IDS.includes(String(b.match.peer.id))
);
if (staleGroupBindings.length > 0) {
  config.bindings = config.bindings.filter(
    (b) => !staleGroupBindings.includes(b)
  );
  staleGroupBindings.forEach((b) =>
    console.log(`[init-patch] Removed stale group binding: ${b.agentId} (chat ${b.match && b.match.peer && b.match.peer.id})`)
  );
  changed = true;
}

// Patch 1f: channel-wide Telegram fallback — with multiple agents configured
// (main, per-collaborator, group-project/group-{chatId}), OpenClaw requires an
// explicit default owner for the account or it refuses to start the telegram
// channel at all: "Multiple agents are configured, but telegram account
// default routing has no explicit owner." (observed 2026-09-15/16, crash-loop
// with growing backoff, never recovering). `openclaw doctor --fix` can
// materialize this automatically only when every narrower binding names the
// same single agent — not the case here (owner, several collaborators, and
// group-project all point at different agents) — so it correctly declines to
// guess and this has to be explicit. Falls through to `main` (the owner's own
// agent) for any Telegram sender not covered by a more specific peer/group
// binding above; per-peer bindings always take precedence over this
// channel-wide one regardless of array order.
const hasChannelWideFallback = config.bindings.some(
  (b) => b.agentId === 'main' && b.match && b.match.channel === 'telegram' && b.match.accountId === '*' && !b.match.peer
);
if (!hasChannelWideFallback) {
  config.bindings.push({
    agentId: 'main',
    match: { channel: 'telegram', accountId: '*' },
  });
  console.log('[init-patch] Added Telegram channel-wide fallback binding → main');
  changed = true;
}

// Patch 2: gateway auth and cleanup
config.gateway = config.gateway || {};
if (Object.prototype.hasOwnProperty.call(config.gateway, 'model')) {
  delete config.gateway.model;
  console.log('[init-patch] Removed unsupported key gateway.model');
  changed = true;
}

let gwPassword = process.env.OPENCLAW_GATEWAY_PASSWORD;
if (!gwPassword && process.env.OPENCLAW_GATEWAY_PASSWORD_FILE && fs.existsSync(process.env.OPENCLAW_GATEWAY_PASSWORD_FILE)) {
  gwPassword = fs.readFileSync(process.env.OPENCLAW_GATEWAY_PASSWORD_FILE, 'utf8').trim();
}

if (gwPassword) {
  config.gateway.auth = config.gateway.auth || {};
  if (config.gateway.auth.token !== gwPassword) {
    config.gateway.auth.token = gwPassword;
    changed = true;
  }
  config.gateway.remote = config.gateway.remote || {};
  if (config.gateway.remote.password !== gwPassword) {
    config.gateway.remote.password = gwPassword;
    changed = true;
  }
}

// Patch 2b: control UI origins for non-loopback bind
config.gateway.controlUi = config.gateway.controlUi || {};
const gatewayPort = process.env.GATEWAY_HOST_PORT || '8080';
const allowedOrigins = [
  `http://localhost:${gatewayPort}`,
  `http://127.0.0.1:${gatewayPort}`,
  'http://localhost:18790',
  'http://127.0.0.1:18790',
];
// Extra origins from AGENTSHROUD_CONTROL_UI_ORIGINS (comma-separated, e.g. Tailscale hostnames)
const extraOrigins = (process.env.AGENTSHROUD_CONTROL_UI_ORIGINS || '')
  .split(',').map(o => o.trim()).filter(o => o.length > 0);
const allAllowedOrigins = [...allowedOrigins, ...extraOrigins];
const currentOrigins = Array.isArray(config.gateway.controlUi.allowedOrigins)
  ? config.gateway.controlUi.allowedOrigins
  : [];
const missingOrigins = allAllowedOrigins.filter((origin) => !currentOrigins.includes(origin));
if (missingOrigins.length > 0) {
  config.gateway.controlUi.allowedOrigins = [...currentOrigins, ...missingOrigins];
  console.log(`[init-patch] Added gateway.controlUi.allowedOrigins: ${missingOrigins.join(', ')}`);
  changed = true;
}
if (config.gateway.controlUi.dangerouslyAllowHostHeaderOriginFallback !== false) {
  config.gateway.controlUi.dangerouslyAllowHostHeaderOriginFallback = false;
  changed = true;
}

// Patch 2c: trustedProxies — trust Tailscale gateway so Control UI pairing works
// Without this, OpenClaw sees the Tailscale NAT address as an untrusted proxy and
// requires a full pairing challenge for every browser session from non-loopback origins.
const trustedProxies = (process.env.AGENTSHROUD_TRUSTED_PROXIES || '10.254.110.0/24')
  .split(',').map(p => p.trim()).filter(p => p.length > 0);
const currentProxies = Array.isArray(config.gateway.trustedProxies) ? config.gateway.trustedProxies : [];
const missingProxies = trustedProxies.filter(p => !currentProxies.includes(p));
if (missingProxies.length > 0) {
  config.gateway.trustedProxies = [...currentProxies, ...missingProxies];
  console.log(`[init-patch] Added gateway.trustedProxies: ${missingProxies.join(', ')}`);
  changed = true;
}

// Patch 2c-chat: OpenAI-compatible /v1/chat/completions for gateway /forward
// (owner decision 2026-12-17). OpenClaw 2026.12.12 serves no HTTP message
// endpoint by default, so "Ask OpenClaw" could never deliver. The gateway
// calls it over agentshroud-isolated with the gateway token, which OpenClaw
// treats as operator/owner authority, so the canvas proxy refuses /v1/* on
// the Serve port. /v1/responses stays off and URL-sourced images stay off
// (no prompt-driven fetches). AGENTSHROUD_OPENCLAW_CHAT_API=0 turns it off.
{
  const want = process.env.AGENTSHROUD_OPENCLAW_CHAT_API !== '0';
  config.gateway.http = config.gateway.http || {};
  const eps = (config.gateway.http.endpoints = config.gateway.http.endpoints || {});
  const cc = (eps.chatCompletions = eps.chatCompletions || {});
  cc.images = cc.images || {};
  const rs = (eps.responses = eps.responses || {});
  if (cc.enabled !== want || cc.images.allowUrl !== false || rs.enabled !== false) {
    cc.enabled = want;
    cc.images.allowUrl = false;
    rs.enabled = false;
    console.log(`[init-patch] gateway.http.endpoints.chatCompletions.enabled=${want} (responses off, image URLs off)`);
    changed = true;
  }
}

// Patch 2d-cleanup: Remove stale config.interfaces key written by a previous
// broken patch. OpenClaw's config validator rejects any unrecognized top-level
// key, so if this key exists the bot crash-loops. Safe to delete unconditionally.
if (Object.prototype.hasOwnProperty.call(config, 'interfaces')) {
  delete config.interfaces;
  console.log('[init-patch] Removed stale config.interfaces key (cleanup)');
  changed = true;
}

// Patch 3: Telegram
// Normalize: if the env var is a garbled multi-line blob (label + asterisks +
// real token — written by pre-017e7bd setup-secrets.sh), extract the last
// non-empty line. For a clean single-line value this is a no-op.
const telegramTokenRaw = process.env.TELEGRAM_BOT_TOKEN || '';
const telegramToken = telegramTokenRaw.split('\n').map((s) => s.trim()).filter(Boolean).pop() || '';
// Shape guard: Telegram bot tokens are always "<digits>:<35+ alphanum/dash/underscore>".
// Reject anything that doesn't match to prevent a garbled blob from being written to
// openclaw.json, which would crash-loop the bot with 404s on every API call.
const _TELEGRAM_TOKEN_RE = /^\d+:[A-Za-z0-9_-]{35,}$/;
if (telegramToken && !_TELEGRAM_TOKEN_RE.test(telegramToken)) {
  console.warn(
    '[init-patch] TELEGRAM_BOT_TOKEN is present but does not match Telegram bot-token shape' +
    ' — refusing to inject. Check secret backend for garbled multi-line value' +
    ' (re-run setup-secrets.sh store/extract on this host to fix).',
  );
}
if (telegramToken && _TELEGRAM_TOKEN_RE.test(telegramToken)) {
  config.channels = config.channels || {};
  config.channels.telegram = config.channels.telegram || {};

  if (config.channels.telegram.botToken !== telegramToken) {
    config.channels.telegram.botToken = telegramToken;
    changed = true;
  }

  // Set channels.telegram.apiRoot so OpenClaw's file download path
  // (downloadAndSaveTelegramFile) routes photo/media downloads through the
  // gateway proxy rather than calling api.telegram.org directly, which fails
  // because the bot container is on an isolated (internal: true) network.
  const telegramApiBase = process.env.TELEGRAM_API_BASE_URL;
  if (telegramApiBase && config.channels.telegram.apiRoot !== telegramApiBase) {
    config.channels.telegram.apiRoot = telegramApiBase;
    console.log('[init-patch] Set channels.telegram.apiRoot = ' + telegramApiBase);
    changed = true;
  }

  // SECURITY NOTE: dmPolicy="open" + allowFrom=["*"] is required because OpenClaw's
  // "pairing" mode (default) drops messages without a prior /start handshake, which
  // prevents the gateway from delivering local command responses (/status, /approve, etc.)
  // and collaborator-approval notices.
  //
  // The security tradeoff: any Telegram user can initiate a conversation with the bot.
  // This is MITIGATED by the gateway's RBAC layer which enforces owner/collaborator/
  // stranger classification on every message before forwarding to the bot. Unknown users
  // receive only a pending-approval notice; the bot never processes their messages.
  //
  // If OpenClaw adds a dmPolicy="allowlist" mode that accepts explicit peer IDs without
  // a prior /start handshake, migrate to that model and remove the "*" wildcard.
  if (config.channels.telegram.dmPolicy !== 'open') {
    config.channels.telegram.dmPolicy = 'open';
    console.log('[init-patch] Set channels.telegram.dmPolicy = open');
    changed = true;
  }
  const allowFrom = config.channels.telegram.allowFrom || [];
  if (allowFrom.indexOf('*') === -1) {
    allowFrom.push('*');
    config.channels.telegram.allowFrom = allowFrom;
    console.log('[init-patch] Added * to channels.telegram.allowFrom (required by dmPolicy=open)');
    changed = true;
  }

  // Prevent doctor warning/crash-loop noise for allowlist policy.
  const defaultAllowlist = ['8096968754', '7614658040', '8279589982', '8506022825', '8526379012', '8545356403', '15712621992', '8633775668'];
  const envAllow = String(process.env.AGENTSHROUD_TELEGRAM_ALLOWLIST || '')
    .split(',')
    .map((v) => v.trim())
    .filter(Boolean);
  const mergedAllowlist = Array.from(new Set([...defaultAllowlist, ...envAllow]));
  const groupPolicy = String(config.channels.telegram.groupPolicy || '').toLowerCase();
  const groupAllowFrom = Array.isArray(config.channels.telegram.groupAllowFrom)
    ? config.channels.telegram.groupAllowFrom
    : [];
  const currentAllowFrom = Array.isArray(config.channels.telegram.allowFrom)
    ? config.channels.telegram.allowFrom
    : [];
  if (groupPolicy === 'allowlist' && groupAllowFrom.length === 0 && currentAllowFrom.length === 0) {
    config.channels.telegram.groupAllowFrom = mergedAllowlist;
    console.log('[init-patch] Seeded channels.telegram.groupAllowFrom to satisfy allowlist policy');
    changed = true;
  }

  // v1.2.0 Workstream A: Extend groupAllowFrom with Telegram group chat IDs
  // so OpenClaw accepts messages from group/supergroup workspaces.
  //
  // AGENTSHROUD_TELEGRAM_GROUP_CHAT_IDS is a comma-separated list of negative
  // Telegram chat_ids (e.g. "-1001000000001,-1001000000002") that represent
  // group workspaces where the bot has been added as a member.
  //
  // These are appended to groupAllowFrom so OpenClaw routes group messages
  // through the gateway RBAC layer rather than dropping them at the OpenClaw
  // allowlist gate.  The gateway remains the enforcement point; adding the
  // chat_id here is a transport-layer unlock, not a security bypass.
  const groupChatIdsEnv = String(process.env.AGENTSHROUD_TELEGRAM_GROUP_CHAT_IDS || '')
    .split(',')
    .map((v) => v.trim())
    .filter(Boolean);
  if (groupChatIdsEnv.length > 0) {
    const existingGroupAllowFrom = Array.isArray(config.channels.telegram.groupAllowFrom)
      ? config.channels.telegram.groupAllowFrom
      : [];
    const updatedGroupAllowFrom = Array.from(new Set([...existingGroupAllowFrom, ...groupChatIdsEnv]));
    if (updatedGroupAllowFrom.length !== existingGroupAllowFrom.length) {
      config.channels.telegram.groupAllowFrom = updatedGroupAllowFrom;
      console.log(
        '[init-patch] Extended channels.telegram.groupAllowFrom with group chat IDs: ' +
        groupChatIdsEnv.join(', ')
      );
      changed = true;
    }
  }
}

// Patch 4: Slack (native Socket Mode — OpenClaw handles inbound directly)
const slackBotToken = process.env.SLACK_BOT_TOKEN || (() => {
  try { return fs.readFileSync('/run/secrets/slack_bot_token', 'utf8').trim(); } catch (e) { return ''; }
})();
const slackAppToken = process.env.SLACK_APP_TOKEN || (() => {
  try { return fs.readFileSync('/run/secrets/slack_app_token', 'utf8').trim(); } catch (e) { return ''; }
})();

if (slackBotToken && slackBotToken.startsWith('xoxb-') && slackAppToken && slackAppToken.startsWith('xapp-')) {
  config.channels = config.channels || {};
  config.channels.slack = config.channels.slack || {};

  if (config.channels.slack.enabled !== true) {
    config.channels.slack.enabled = true;
    changed = true;
  }
  if (config.channels.slack.mode !== 'socket') {
    config.channels.slack.mode = 'socket';
    changed = true;
  }
  if (config.channels.slack.botToken !== slackBotToken) {
    config.channels.slack.botToken = slackBotToken;
    changed = true;
  }
  if (config.channels.slack.appToken !== slackAppToken) {
    config.channels.slack.appToken = slackAppToken;
    changed = true;
  }
  // dmPolicy: allowlist restricts DMs to the owner only.
  // Owner's Slack user ID is provided via AGENTSHROUD_SLACK_OWNER_USER_ID.
  const slackOwnerUserId = process.env.AGENTSHROUD_SLACK_OWNER_USER_ID || '';
  if (config.channels.slack.dmPolicy !== 'open') {
    config.channels.slack.dmPolicy = 'open';
    changed = true;
  }
  // dmPolicy=open requires '*' in allowFrom (OpenClaw validation requirement).
  // IMPORTANT: Do NOT add explicit user IDs alongside '*'.  OpenClaw's resolveSlackUserAllowlist()
  // calls users.info for every non-'*' entry on every Slack provider start, which requires the
  // users:read scope.  Without it, every connect logs "user resolve failed; missing_scope".
  // Since '*' already grants all-user access, explicit entries are redundant and harmful.
  {
    let allowFrom = Array.isArray(config.channels.slack.allowFrom) ? config.channels.slack.allowFrom.slice() : [];
    let af_changed = false;
    if (!allowFrom.includes('*')) { allowFrom.push('*'); af_changed = true; }
    // Remove any explicit user IDs — they're redundant when '*' is present and cause API errors.
    const stripped = allowFrom.filter(e => e === '*');
    if (stripped.length !== allowFrom.length) { allowFrom = stripped; af_changed = true; }
    if (af_changed) {
      config.channels.slack.allowFrom = allowFrom;
      changed = true;
    }
  }
  // Remove healthMonitor if previously set — OpenClaw rejects this as an unrecognized key.
  if (Object.prototype.hasOwnProperty.call(config.channels.slack, 'healthMonitor')) {
    delete config.channels.slack.healthMonitor;
    console.log('[init-patch] Removed unsupported channels.slack.healthMonitor key');
    changed = true;
  }
  // Explicitly trust the external "slack" plugin.  Current OpenClaw refuses to
  // load an external channel plugin unless plugins.entries.<name>.enabled=true,
  // otherwise it logs: 'channels.slack: channel is configured, but external
  // plugin "slack" is installed without explicit trust.'  Only set here — inside
  // the token-guarded block — so the plugin is trusted solely when Slack is
  // actually configured.
  config.plugins = config.plugins || {};
  config.plugins.entries = config.plugins.entries || {};
  config.plugins.entries.slack = config.plugins.entries.slack || {};
  if (config.plugins.entries.slack.enabled !== true) {
    config.plugins.entries.slack.enabled = true;
    console.log('[init-patch] Trusted external slack plugin (plugins.entries.slack.enabled=true)');
    changed = true;
  }
  console.log('[init-patch] Patched channels.slack (Socket Mode, dmPolicy=open)');
} else {
  console.log('[init-patch] Slack tokens not found — skipping channels.slack patch');
  // Remove a stale channels.slack block that may have been written in a previous run when
  // tokens were valid.  Leaving it causes openclaw to attempt Slack Socket Mode with expired
  // or missing credentials, producing an 'invalid_auth' uncaught exception at startup.
  if (config.channels && Object.prototype.hasOwnProperty.call(config.channels, 'slack')) {
    delete config.channels.slack;
    console.log('[init-patch] Removed stale channels.slack block (no valid tokens present)');
    changed = true;
  }
}

if (ROSTER_KEYED) {
  const keyedEntries = Object.fromEntries(
    config.agents.list.map(({ id, ...entry }) => [id, entry]),
  );
  if (JSON.stringify(keyedEntries) !== JSON.stringify(config.agents.entries)) changed = true;
  config.agents.entries = keyedEntries;
  delete config.agents.list;
}

if (changed || isNew) {
  fs.writeFileSync(configPath, JSON.stringify(config, null, 2), 'utf8');
  console.log(`[init-patch] ✓ Patched ${configPath}`);
} else {
  console.log('[init-patch] ✓ No changes needed');
}
