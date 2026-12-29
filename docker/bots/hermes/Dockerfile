# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# AgentShroud Hermes Agent runtime container.
# Wraps nousresearch/hermes-agent inside the AgentShroud security envelope:
#  - All egress via HTTP_PROXY=http://gateway:8181 (EgressFilter + PromptGuard + ApprovalQueue)
#  - LLM calls via ANTHROPIC_BASE_URL=http://gateway:8080 (PII redaction + audit chain)
#  - Telegram traffic proxied via gateway's telegram_proxy.py (multi-bot registry)
#  - No published ports — only reachable from gateway over agentshroud-isolated network
#
# Architecture note: nousresearch/hermes-agent:latest uses s6-overlay for process supervision.
# Entrypoint is /init (s6) → main-wrapper.sh → CMD. We hook into s6 via /etc/cont-init.d/
# for secrets injection and first-boot config seeding. Do NOT override ENTRYPOINT.
#
# SCRUM-846: the image runs as the hermes user (UID 10000) from PID 1 — see the
# USER line at the end. s6-overlay supports a non-root USER since 3.1 (this base
# ships 3.2.3.0) as long as /run is writable by that user, and the vendor's
# stage2 hook accepts exactly two starting UIDs: root or hermes's own. Every
# vendor s6-setuidgid call is guarded by `id -u = 0`, so it is skipped, and the
# root-only steps (UID remap, data-volume chown) warn and continue. Do not add
# `s6-setuidgid root` to any service: it fails without root.

# SCRUM-101: pin to a digest for supply-chain integrity. This is an upstream vendored
# base we do not control — its bulk CVEs live in vendored layers `apt upgrade` cannot
# patch (documented residual in cve-mitigation-matrix.md).
#
# Pin lives in docker/versions.env (HERMES_IMAGE) — the single source of truth shared
# with scripts/update-agentshroud.sh and CI's CVE tracking. To bump: run
# `scripts/update-agentshroud.sh --bot hermes --hermes-latest` (runs a compatibility
# check against the candidate before it ever touches this file), or manually refresh
# the digest with:
#   docker pull nousresearch/hermes-agent:latest && docker inspect \
#     --format='{{index .RepoDigests 0}}' nousresearch/hermes-agent:latest
# and edit HERMES_IMAGE in docker/versions.env directly. No default here — an unset
# build arg must fail the build loudly, not silently float to an untested version.
ARG HERMES_IMAGE
FROM ${HERMES_IMAGE}

USER root

# HOME must be /opt/data for uid 10000 so interactive docker exec shells write
# hermes CLI config (qwen creds, mcp config) to the persisted volume, not /root.
ENV HOME=/opt/data

# curl for healthcheck + jq for JSON state files; no dumb-init (s6-overlay is PID 1)
# xxd: hermes terminal_tool shells out to xxd for hex dumps — absent from the
# upstream image (debian trixie ships it as its own package, not vim-common).
RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
      curl \
      ca-certificates \
      jq \
      sqlite3 \
      xxd \
    && rm -rf /var/lib/apt/lists/*

# uv/uvx: Hermes v0.22.x dropped /usr/local/bin/uv from the upstream image (v0.21.x shipped
# 0.11.6 there, which carried quinn-proto GHSA-4w2j-m93h-cj5j and rustls-webpki
# GHSA-82j2-j2ch-gfr8). Install astral-sh's own current release binaries BEFORE the first
# `uv pip install` below; on an older base that still ships uv this replaces its binaries
# in place (`uv self update` refuses on the externally-installed copy).
RUN curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR=/usr/local/bin UV_NO_MODIFY_PATH=1 sh

# Pre-install ddgs (DuckDuckGo HTML scraper) into the hermes venv so the keyless
# web_search backend is available at first boot. Without it the cron's verify-
# every-claim contract degrades to "no sources" the first time the cloud LLM
# quota is exhausted and failover routes to local LM Studio. Installing into the
# venv keeps the system Python clean.
RUN /usr/local/bin/uv pip install --python /opt/hermes/.venv/bin/python3 ddgs==9.14.4

# SCRUM-101 follow-up (v1.3.0): patch a vendored-venv dep whose upstream image
# ships a vulnerable pin AND whose fix is a backward-compatible PATCH release
# (verified: full hermes starlette/fastapi/mcp/cryptography stack still
# imports after the bump — smoke-checked in build).
#   tornado 6.5.5 -> 6.5.8   (CVE-2026-49853 auth-header cross-origin redirect leak;
#                             CVE-2026-49855 gzip-bomb unbounded decompression;
#                             CVE-2026-82397 found 2026-09-08, fixed in 6.5.8)
# NOTE: starlette (->1.3.1) and cryptography (->48.0.1) are NOT bumped here — they are core
# hermes-agent pins whose fixed versions are minor/major jumps across the fastapi/mcp/auth stack
# that cannot be validated without full upstream integration testing; they are documented as
# upstream-vendored "currently unmitigable" residue in docs/security/cve-mitigation-matrix.md.
#
# 2026-09-21 Sunday upgrade (HERMES_IMAGE -> v2026.9.21 / semver 0.21.4, moved
# again from the v2026.9.14/0.20.6 target this comment originally named —
# Hermes shipped several more tags between the two discovery passes in this
# same run): dropped the python-multipart==0.0.30 pin that lived here
# (CVE-2026-53539 fix) — verified via `importlib.metadata` against the raw
# v2026.9.21 base image that the vendor now ships python-multipart 0.0.32
# natively (newer than our old pin), so re-asserting ==0.0.30 would have
# silently DOWNGRADED it on every future rebuild.
#
# Verified 2026-09-21 by running `importlib.metadata.version` inside the raw
# unpatched base image (sha256:6bece064, no build, no patch layer applied):
#     python-multipart  0.0.32
#     tornado           6.5.8
# The running container could not answer this — it reports 0.0.30 precisely
# BECAUSE the patch line put it there, so only the unpatched base is evidence.
#
# 2026-09-21 Sunday upgrade, third pass: PyPI's actual latest is 6.5.10
# (6.5.9 released 2026-09-14, 6.5.10 released 2026-09-15), but BOTH are
# BLOCKED BY AN UPSTREAM SUPPLY-CHAIN CONTROL, not available to us — this is
# a stated outcome, not a silent skip (CLAUDE.md §0.05). /opt/hermes's own
# pyproject.toml carries a `[tool.uv]` table with `exclude-newer = "14 days"`
# (a per-package exemption table sits alongside it — python-multipart is
# exempted, which is why that pin's removal above is safe; tornado is not
# exempted) — structurally identical to the npm min-release-age gate that
# broke the browserslist bump elsewhere in this file. Resolved cutoff this
# run: 2026-09-07T21:17:38Z. Both 6.5.9 and 6.5.10 postdate it and fail with
# `uv pip install`'s dependency resolver refusing to find a matching version.
# 6.5.10 unblocks ~2026-09-29 (14 days after its release) — check again then.
#
# An initial pass here incorrectly concluded "no Python-side equivalent gate
# exists" from checking only for a separate pip.conf/uv.toml file and missing
# the config lives inside pyproject.toml; caught and corrected same-run by
# prod's independent rebuild (real `uv pip install tornado==6.5.10` failure,
# not a theoretical read).
#
# No CVE tradeoff in reverting: OSV.dev reports no known advisory against
# 6.5.8-6.5.10 (checked 2026-09-21) — this was always a latest-stable bump
# per the no-exceptions directive, never a CVE fix, so there is no security
# regression in staying on the vendor's own already-shipped 6.5.8 until the
# gate clears. Floor (>=), not exact pin: protects against a future vendor
# rebuild regressing below 6.5.8 without re-triggering the gate itself.
RUN /usr/local/bin/uv pip install --python /opt/hermes/.venv/bin/python3 \
        'tornado>=6.5.8'

# CVE registry verification pass (2026-07-31): real per-CVE research against the exact
# installed versions in this image (see gateway/security/agent_cve_registry.py, Hermes
# dependency findings) turned up 6 more vendored deps with a currently-unpatched CVE and
# a backward-compatible PATCH/MINOR fix available -- same bump-in-venv pattern as above,
# each independently reasoned as unlikely to break hermes-agent's usage of the package:
#   httplib2         0.31.2 -> 0.32.0  (CVE-2026-59939 unbounded memory growth/OOM)
#   pillow           12.2.0 -> 12.3.0  (CVE-2026-55798 OS command injection via Image.show() on Windows)
#   pyasn1           0.6.3  -> 0.6.4   (CVE-2026-59886 availability-only DoS)
#                    0.6.4  -> 0.6.5   (2026-12-01: CVE-2026-119194/-119195/-119196/
#                                       -119197, trivy offline scan; 0.6.5 is PyPI
#                                       latest, uploaded 2026-10-27, clears the
#                                       vendor's 3-day uv exclude-newer gate)
#   pydantic-settings 2.13.1 -> 2.14.2 (CVE-2026-58203)
#   pygments         2.19.2 -> 2.20.0  (CVE-2026-4539 local-access-only ReDoS)
#   PyNaCl           1.5.0  -> 1.6.2   (CVE-2025-69277)
# NOT bumped: python_olm (libolm) -- CVE-2024-45191/2/3 (side-channel/crypto weaknesses).
# Upstream maintainers have stated libolm is deprecated and these will NOT be fixed; no
# newer release exists to bump to. Tracked as a genuine, permanent residual risk in
# docs/security/cve-mitigation-matrix.md, not hidden behind a green badge.
RUN /usr/local/bin/uv pip install --python /opt/hermes/.venv/bin/python3 \
        httplib2==0.32.0 \
        pillow==12.3.0 \
        pyasn1==0.6.5 \
        pydantic-settings==2.14.2 \
        pygments==2.20.0 \
        PyNaCl==1.6.2

# 2026-09-25 Sunday upgrade: CVE-2026-63374 / GHSA-82r6-8w77-94w6 (AnyIO
# TLSStream validates internationalized hostnames via the stdlib's IDNA 2003
# encoding instead of IDNA 2008 — an attacker who hijacks a connection to a
# non-ASCII domain can present a certificate for the IDNA-2003-derived ASCII
# name and have it validate). Found by trivy image scan against
# agentshroud/hermes:1.7.0 (anyio 4.12.1, no fixed version in that image).
# Fixed upstream in anyio 4.14.2 (2026-07-12); floor (>=), not exact pin, per
# the same "target the oldest fixed release, not registry latest" reasoning
# as the tornado bump above (PyPI's actual latest is 4.15.1 as of this run;
# 4.14.2 is the minimum that closes the advisory and carries far less
# unrelated churn). No known conflict: anyio is a transitive dep of
# starlette/httpx inside the hermes-agent stack, not something our own code
# calls directly.
RUN /usr/local/bin/uv pip install --python /opt/hermes/.venv/bin/python3 \
        'anyio>=4.14.2'

# 2026-10-04 Sunday upgrade: CVE-2026-102268 (PyJWT's is_pem_format in
# jwt/utils.py doesn't recognise every PEM representation the cryptography
# loader accepts; an app that mixes HMAC and asymmetric algorithms and is fed
# a mutated public-key PEM as raw key bytes gets it treated as an HMAC
# secret by HMACAlgorithm.prepare_key, letting an attacker who knows the
# public key forge authenticated HMAC tokens). Found by trivy image scan
# against agentshroud/hermes:1.7.0 (PyJWT 2.13.0, transitive dep, not called
# directly by our code). Fixed upstream in PyJWT 2.14.0; floor (>=), same
# reasoning as the tornado/anyio bumps above.
RUN /usr/local/bin/uv pip install --python /opt/hermes/.venv/bin/python3 \
        'PyJWT>=2.14.0'

# 2026-09-02: CVE-2026-59873 (node-tar DoS via crafted gzip bomb, fixed in tar 7.5.19)
# in the upstream image's global npm CLI (vendored tar 7.5.16 under npm's own
# node_modules, not an app dependency). npm 12.0.2 is the first npm release that
# requires tar>=7.5.19 itself, so bumping npm is the fix rather than patching tar
# directly underneath it (npm manages that tree). Global npm self-update only;
# no app code touches it.
# 2026-12-01: 12.0.2 -> 12.2.3 (npm dist-tag latest, published 2026-11-18).
# `npm install -g` here lands in the node toolchain's own prefix
# (/opt/hermes/tools/node-26.12.1-linux-arm64, `npm config get prefix`), so the
# stale 12.0.2 pin was REPLACING that node's bundled npm with an older copy
# whose own deps Trivy flags: undici 6.27.0 (CVE-2026-109383/-109869/-19534/
# -87018, fixed 6.29.1), brace-expansion 5.0.7 (CVE-2026-102276/-102278/-14257/
# -69152, fixed 5.0.11), ip-address 10.2.0 (CVE-2026-69192, fixed 10.3.1), tar
# 7.5.19 (CVE-2026-73566, fixed 7.5.21). npm 12.2.3 bundles undici 6.29.1,
# brace-expansion 5.0.12, ip-address 10.7.5 and tar 7.5.22 (verified from the
# `npm pack npm@12.2.3` tarball). The npm on PATH is the vendor's separate
# /opt/hermes/tools/npm-12.2.2-* copy and is not touched by this line.
RUN npm install -g npm@12.2.3

# 2026-12-01: the bundled python-build-standalone toolchain
# (/opt/hermes/tools/python-3.14.*) ships pip 26.2.2, whose vendored-deps SBOM
# (pip/_vendor/bom.cdx.json) lists msgpack 1.1.2 (CVE-2026-114613 fixed 1.2.3,
# GHSA-6v7p-g79w-8964 fixed 1.2.1) and urllib3 2.7.0 (CVE-2026-97687/-97689,
# fixed 2.8.0). pip 26.3 (PyPI latest, uploaded 2026-11-02) vendors msgpack
# 1.2.4 and urllib3 2.8.0. The venv itself has no pip (uv manages it); this only
# upgrades the toolchain interpreter's own pip. The glob must resolve to exactly
# one toolchain dir or the build fails, so a vendor rename cannot make this a
# silent no-op.
RUN set -eu; \
    set -- /opt/hermes/tools/python-3.*/bin/python3; \
    [ "$#" -eq 1 ] && [ -x "$1" ] || { echo "ERROR: expected exactly one /opt/hermes/tools/python-3.* toolchain, got: $*" >&2; exit 1; }; \
    "$1" -m pip install --no-cache-dir --root-user-action=ignore --upgrade "pip==26.3"; \
    "$1" -m pip --version

# 2026-09-08 (historical; superseded 2026-12-01 by the npm@12.2.3 bump above,
# which carries fixed copies of all three): npm@12.0.2 was then the latest npm release, but Trivy
# still flags its OWN bundled deps (tar 7.5.19, brace-expansion 5.0.7,
# ip-address 10.2.0) for CVEs with a fix in a newer patch version npm hasn't
# re-released with yet — genuinely upstream-blocked, no newer npm to bump to
# (verified via `npm view npm version`); tracked, not silently dropped.
#
# hermes-agent's own app-level node_modules DO have available fixes though —
# patch bumps only, applied directly since these are leaf/near-leaf deps with
# no API surface hermes-agent's own code touches beyond calling into them:
#   browserslist 4.28.6 -> 4.28.7  (CVE-2026-73088, CVE-2026-73089 — 4.28.7
#                                   already contains both fixes; see the
#                                   2026-09-21 correction below for why this
#                                   is 4.28.7, not npm's literal latest)
#   nanoid       3.3.17 -> 3.3.19  (CVE-2026-67213; transitive dep of both
#                                   sanitize-html and vite under /opt/hermes)
#
# 2026-09-21 correction: an earlier same-day pass bumped browserslist to
# 4.29.0 (npm's literal latest) instead of 4.28.7 (the oldest version that
# fixes both CVEs above) and it broke the build: the vendor's own
# /opt/hermes/.npmrc sets `min-release-age=14` (refuses any npm package
# published <14 days ago) with an explicit `min-release-age-exclude`
# allowlist — nanoid is on that allowlist (which is why the 3.3.19 bump above
# installs fine), browserslist is NOT, and 4.29.0 (published 2026-09-15, 6
# days before this build) fails the gate with `ETARGET ... no matching
# version found ... with a date before 9/7/2026`. 4.28.7 (published
# 2026-07-21) clears it easily and was always sufficient — CVE remediation
# should target the OLDEST version that closes the advisory, not registry
# latest: latest maximises unrelated churn and, here, gratuitously tripped a
# real supply-chain control for zero additional security benefit. Do NOT add
# browserslist to min-release-age-exclude — the fixed-and-old-enough version
# already exists, so there is no reason to punch a hole in the vendor's own
# freshness gate.
# 2026-09-21: nanoid's own latest is 6.0.1, a MAJOR jump (nanoid v4 dropped
# CommonJS support entirely — ESM-only) that would break these two `require()`-
# based CJS consumers outright. Staying on the 3.x line's latest patch (3.3.19,
# which already carries the CVE-2026-67213 fix) rather than bumping across that
# break — same "needs full upstream integration testing before a major jump"
# reasoning as starlette/cryptography below, not something skipped for
# convenience.
# 2026-09-14: hermes-agent v0.20.6 bumped its bundled vite to 8.3.0, which now
# peer-requires @vitejs/devtools@^0.7.1 — but the vendor still bundles
# @vitejs/devtools@0.4.12 (an internal mismatch in the vendor's own tree, not
# something our leaf patch touches or is responsible for reconciling). A plain
# `npm install` here does a full peer-dependency resolve of vite's directory
# and fails on that pre-existing conflict before it ever gets to installing
# nanoid. --legacy-peer-deps skips peer resolution for this single leaf-level
# override, matching the narrow "just bump nanoid, touch nothing else" intent
# below (vite/devtools' own compatibility is the vendor's concern, not ours).
# No-op against the currently pinned v0.20.1 (no such conflict there), so
# safe to leave in place regardless of which HERMES_IMAGE is pinned.
# 2026-11-15: REMOVED for hermes-agent 0.23.1. The vendor image no longer ships
# /opt/hermes/node_modules/{browserslist,sanitize-html,vite} (only typescript),
# and /opt/hermes/.npmrc now sets engine-strict=true with engines.npm refusing
# every npm install in that tree (vendor guard so npm cannot resolve past
# pnpm's overrides and release-age gate) — so the three installs above fail
# the build (EBADENGINE) and have nothing left to patch. Evidence: trivy scan of
# the vendor image sha256:276d4468... reports 0 findings for browserslist,
# nanoid, sanitize-html and vite; upstream pnpm-workspace.yaml overrides
# nanoid@^3 to 3.3.20 (>= the 3.3.19 fix). Do NOT bypass the vendor guard with
# --engine-strict=false. If a later release re-introduces these packages with
# a CVE, fix it through the vendor's pnpm tooling, not npm.

# Crash-loop fix (2026-07-17): the Telegram adapter's getUpdates health instrumentation
# does `request.do_request = _do_request` to wrap polling requests, but the vendored
# python-telegram-bot 22.6 makes HTTPXRequest __slots__-based (do_request is a class
# method, not an instance attribute) — the assignment raises "AttributeError:
# 'HTTPXRequest' object attribute 'do_request' is read-only" on EVERY boot. Telegram is
# Hermes's only enabled platform (docker/config/hermes/config.yaml.tmpl `telegram.enabled:
# true`), so the failed connect drops the gateway to 0 connected platforms and it exits;
# `restart: unless-stopped` then crash-loops it forever (observed: 175 restarts in prod).
#
# 2026-07-22: this used to be an inline `RUN <<'PATCH' ... PATCH` Dockerfile heredoc.
# That syntax is BuildKit-only — on a Docker Engine without the buildx component, the
# classic builder silently mishandled it (reported "Using cache" and never actually ran
# the patch), producing an image that looked built successfully but still crash-looped.
# Reproduced live on a real host lacking buildx. Moved to a real .py file + COPY + RUN,
# which is builder-agnostic and works identically either way.
COPY docker/bots/hermes/patch_telegram_do_request.py /tmp/patch_telegram_do_request.py
RUN /opt/hermes/.venv/bin/python3 /tmp/patch_telegram_do_request.py \
    && rm /tmp/patch_telegram_do_request.py

# Standalone/cron Telegram delivery silently ignored telegram.extra.base_url,
# defaulting to a direct api.telegram.org connection that Hermes's own
# NO_PROXY deliberately keeps un-proxied — see patch script header for the
# full root cause (every scheduled delivery failed silently for days).
COPY docker/bots/hermes/patch_telegram_send_base_url.py /tmp/patch_telegram_send_base_url.py
RUN /opt/hermes/.venv/bin/python3 /tmp/patch_telegram_send_base_url.py \
    && rm /tmp/patch_telegram_send_base_url.py

# slack_sdk's AsyncSocketModeClient reuses one aiohttp.ClientSession across
# every reconnect; close() (called on some non-final disconnects) permanently
# closes it, and every connect() retry after that raises "RuntimeError:
# Session is closed" forever -- see patch script header for the full trace
# (upstream slackapi/python-slack-sdk#1913). This patch is a partial
# mitigation, not a complete fix for the underlying race -- see the header.
COPY docker/bots/hermes/patch_slack_session_recreate.py /tmp/patch_slack_session_recreate.py
RUN /opt/hermes/.venv/bin/python3 /tmp/patch_slack_session_recreate.py \
    && rm /tmp/patch_slack_session_recreate.py

# edge_tts's websocket connect ignores HTTP_PROXY/HTTPS_PROXY (aiohttp
# ws_connect doesn't honor trust_env), so every Edge TTS call failed with a
# direct-connection DNS error on Hermes's no-egress isolated network -- see
# patch script header for the full trace (reproduced live via a minimal
# aiohttp repro before writing this patch).
COPY docker/bots/hermes/patch_edge_tts_proxy.py /tmp/patch_edge_tts_proxy.py
RUN /opt/hermes/.venv/bin/python3 /tmp/patch_edge_tts_proxy.py \
    && rm /tmp/patch_edge_tts_proxy.py

# python-telegram-bot's Message._de_json does a bare data["date"] subscript
# when parsing editMessageText's response. Telegram has returned edit-success
# payloads with no "date" key at all (not an InaccessibleMessage -- those use
# date=0), raising KeyError('date') after the edit already applied
# server-side -- see patch script header for the full trace (reproduced live
# 2026-10-16).
COPY docker/bots/hermes/patch_telegram_edit_message_date.py /tmp/patch_telegram_edit_message_date.py
RUN /opt/hermes/.venv/bin/python3 /tmp/patch_telegram_edit_message_date.py \
    && rm /tmp/patch_telegram_edit_message_date.py

# Give s6 15s grace before SIGKILL so the TERM trap can release the Telegram
# long-poll lock and wait up to 8s for the asyncio daemon to exit cleanly.
# Default is 5000ms which cuts the trap short before lock release completes.
ENV S6_KILL_GRACETIME=15000

# AgentShroud secrets injector — runs (as hermes, SCRUM-846) during s6 cont-init before any service starts.
# Reads Docker secret files and writes to /run/s6/container_environment/ so all supervised
# processes (dashboard, gateway run) inherit them via with-contenv.
COPY docker/bots/hermes/agentshroud-secrets.sh /etc/cont-init.d/00-agentshroud-secrets.sh
RUN chmod +x /etc/cont-init.d/00-agentshroud-secrets.sh

# Item 1 — Crash-rate alerting s6 longrun service
COPY docker/bots/hermes/s6/crashwatch /etc/s6-overlay/s6-rc.d/agentshroud-crashwatch
COPY docker/bots/hermes/crashwatch.sh /usr/local/bin/agentshroud-crashwatch.sh

# Item 2 — Healthchecks.io heartbeat s6 longrun service
COPY docker/bots/hermes/s6/heartbeat  /etc/s6-overlay/s6-rc.d/agentshroud-heartbeat
COPY docker/bots/hermes/heartbeat.sh  /usr/local/bin/agentshroud-heartbeat.sh

# Item 9 — Dashboard bridge: re-exposes Hermes's loopback-bound dashboard (127.0.0.1,
# required by the vendor's v0.15.1+ auth gate — see the HERMES_DASHBOARD_HOST comment
# in docker-compose.yml) on a network-reachable port so gateway's TCP forwarder
# (gateway/ingest_api/lifespan.py) can actually reach it. Without this, every dashboard
# request 502s — see gateway/tests/test_security_regressions_v1_2.py
# TestHermesDashboardBridgeReachability.
COPY docker/bots/hermes/s6/dashboard-bridge  /etc/s6-overlay/s6-rc.d/agentshroud-dashboard-bridge
COPY docker/bots/hermes/dashboard_bridge.py  /usr/local/bin/agentshroud-dashboard-bridge.py

# Docker relay — dumb TCP passthrough to docker-socket-proxy on a loopback port.
# Connecting the Docker CLI directly to docker-socket-proxy:2375 over TCP fails
# with a spurious 405 on the CLI's second request on the connection (the
# version GET that follows its _ping negotiation probe), which silently
# disabled the sandboxed terminal tool for every Hermes cron job
# (check_terminal_requirements returns False) — see docker_proxy_relay.py's
# docstring for the full investigation. DOCKER_HOST is pointed at this relay
# (127.0.0.1, same network namespace as the terminal tool) instead of
# docker-socket-proxy directly.
COPY docker/bots/hermes/s6/docker-relay      /etc/s6-overlay/s6-rc.d/agentshroud-docker-relay
COPY docker/bots/hermes/docker_proxy_relay.py /usr/local/bin/agentshroud-docker-relay.py

# Bake AgentShroud-managed config defaults into the image.
# init-config.sh merges these into /opt/data on first boot (idempotent).
COPY docker/config/hermes/ /app/config-defaults/hermes/
COPY docker/bots/hermes/start.sh /usr/local/bin/start-hermes.sh
COPY docker/bots/hermes/init-config.sh /usr/local/bin/init-hermes-config.sh

# SCRUM-70 (WS-C) — local-model parity resolver. Self-contained (no gateway deps)
# so it runs inside this vendored image. init-config.sh / start.sh call it to set
# model.default + model.provider from AGENTSHROUD_MODEL_MODE / HERMES_MAIN_MODEL,
# so Hermes runs fully local (or cloud) exactly as switch_model.sh selected.
COPY docker/bots/hermes/resolve_model.py /usr/local/lib/agentshroud/resolve_model.py

# Item 8 — Stand-alone email helper for cron use
COPY docker/bots/hermes/email_helper.sh /usr/local/bin/agentshroud-email-send.sh

# SSH-exec helper — wraps the internal gateway /ssh/exec control-plane call so the
# agent never puts a plain-http://gateway URL on its command line (which tirith
# flags as "[HIGH] Plain HTTP URL in execution context" and forces approval every
# call). Same shared script both bot images bake in. See the script header.
COPY docker/scripts/agentshroud-ssh-exec.sh /usr/local/bin/agentshroud-ssh-exec.sh

# SSH-write-file helper — same plain-HTTP-off-argv pattern as agentshroud-ssh-exec.sh,
# for the structured /ssh/write_file endpoint (writes file content, not shell commands).
COPY docker/scripts/agentshroud-ssh-write-file.sh /usr/local/bin/agentshroud-ssh-write-file.sh

# Pre-baked Markdown→HTML renderer for the competitive-intel email cron job.
# Placed outside /opt/data (which is a volume mount) so it survives volume resets.
COPY docker/bots/hermes/render_md_email.py /usr/local/lib/agentshroud/render_md_email.py

# Branding assets — logo for Telegram startup photo notifications
COPY branding/logos/png/logo.png /app/branding/logo.png
COPY branding/logos/svg/logo.svg /app/branding/logo.svg

RUN chmod +x /usr/local/bin/start-hermes.sh /usr/local/bin/init-hermes-config.sh \
             /usr/local/bin/agentshroud-crashwatch.sh /usr/local/bin/agentshroud-heartbeat.sh \
             /usr/local/bin/agentshroud-email-send.sh \
             /usr/local/bin/agentshroud-ssh-exec.sh \
             /usr/local/bin/agentshroud-ssh-write-file.sh \
             /usr/local/bin/agentshroud-dashboard-bridge.py \
             /usr/local/bin/agentshroud-docker-relay.py \
             /etc/s6-overlay/s6-rc.d/agentshroud-crashwatch/run \
             /etc/s6-overlay/s6-rc.d/agentshroud-heartbeat/run \
             /etc/s6-overlay/s6-rc.d/agentshroud-dashboard-bridge/run \
             /etc/s6-overlay/s6-rc.d/agentshroud-docker-relay/run \
 && mkdir -p /app/config-defaults /usr/local/lib/agentshroud \
 && chmod 755 /usr/local/lib/agentshroud/render_md_email.py \
 && chmod 755 /usr/local/lib/agentshroud/resolve_model.py \
 && chown -R 10000:10000 /app/config-defaults \
 && touch /etc/s6-overlay/s6-rc.d/user/contents.d/agentshroud-crashwatch \
 && touch /etc/s6-overlay/s6-rc.d/user/contents.d/agentshroud-heartbeat \
 && touch /etc/s6-overlay/s6-rc.d/user/contents.d/agentshroud-dashboard-bridge \
 && touch /etc/s6-overlay/s6-rc.d/user/contents.d/agentshroud-docker-relay

# OCI image label — AgentShroud's own product version wrapping this vendor
# image, NOT Hermes's upstream version (that's HERMES_VERSION in
# docker/versions.env, unrelated namespace). AGENTSHROUD_VERSION comes from
# docker/versions.env via docker-compose.yml's build.args, kept in sync with
# gateway/__init__.py's __version__ by scripts/sync-version.sh. This image
# previously had no AgentShroud version label at all — gateway/soc/services.py
# reads this for the SOC dashboard's service list.
ARG AGENTSHROUD_VERSION=dev
LABEL org.opencontainers.image.vendor="AgentShroud"
LABEL org.opencontainers.image.version="${AGENTSHROUD_VERSION}"
LABEL org.opencontainers.image.source="https://github.com/idallasjlabs/agentshroud"

# Port 9119: Hermes dashboard (served by s6 dashboard service when HERMES_DASHBOARD=1,
#            loopback-only — see HERMES_DASHBOARD_HOST in docker-compose.yml)
# Port 9120: Dashboard bridge — re-exposes 9119 for cross-container reachability
# Port 8642: OpenAI-compatible API server (enabled, requires API_SERVER_KEY)
EXPOSE 8642 9119 9120

# Healthcheck: probe the OpenAI-compatible API /health endpoint on 8642.
# v0.15.1 moved dashboard auth behind an auth gate; 9119 is no longer reliable.
# start_period=120s allows s6 init + skill sync + gateway startup to complete.
HEALTHCHECK --interval=30s --timeout=10s --start-period=120s --retries=3 \
  CMD curl -fsS http://127.0.0.1:8642/health || exit 1

# SCRUM-846: run as hermes (UID 10000) from PID 1, not root. s6-overlay keeps
# its whole runtime state under /run, so hand /run to hermes; /run/secrets is a
# Docker bind mount and is unaffected. Compose and run-standalone.sh pair this
# with cap_drop ALL + no-new-privileges. An existing hermes-config volume must
# be re-owned to 10000 once before the first non-root start (SCRUM-846).
RUN chown hermes:hermes /run
USER hermes

# Keep the image's own entrypoint (/init → main-wrapper.sh). CMD is passed as
# args to main-wrapper.sh, which runs it directly when already non-root.
CMD ["/usr/local/bin/start-hermes.sh"]

# Repo commit this image was built from (set by scripts/asb and
# sunday-upgrade-apply.sh via docker-compose.yml build args). Last so the
# per-commit ARG never invalidates cached layers above it.
ARG AGENTSHROUD_GIT_SHA=unknown
LABEL org.opencontainers.image.revision="${AGENTSHROUD_GIT_SHA}"
