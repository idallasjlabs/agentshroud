# AgentShroud Container - Powered by OpenClaw
# Goal: Full OpenClaw features (agents, skills, MCP) with bot identity
# Base: Node.js 22 (required by OpenClaw)
# OpenClaw source: https://github.com/openclaw/openclaw

# === docker-cli builder (2026-09-08 CVE triage) ===
# The apt docker-ce-cli package (installed below) IS the latest available
# release, but it's built with an older Go toolchain than what's pinned here —
# 8+ HIGH Go-stdlib CVEs with no dependency involved at all. Same fix already
# applied in gateway/Dockerfile: rebuild the same tagged source against the
# current patched Go base instead of using the release .deb.
FROM golang:1.27-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50 AS docker-cli-builder
ARG DOCKER_CLI_VERSION=29.10.2
# docker/cli ships vendor.mod + a committed vendor/ dir instead of go.mod —
# pre-modules GOPATH vendoring. Must clone into $GOPATH/src/... and build with
# GO111MODULE=auto (falls back to GOPATH mode with no go.mod present).
ENV CGO_ENABLED=0 GOFLAGS=-trimpath GOTOOLCHAIN=local GO111MODULE=auto
RUN set -eux; \
    mkdir -p /go/src/github.com/docker; \
    git clone --depth 1 --branch "v${DOCKER_CLI_VERSION}" \
        https://github.com/docker/cli /go/src/github.com/docker/cli; \
    cd /go/src/github.com/docker/cli; \
    go build -tags grpcnotrace \
        -ldflags "-X github.com/docker/cli/cli/version.Version=${DOCKER_CLI_VERSION}" \
        -o /out-docker ./cmd/docker; \
    chmod 0755 /out-docker; \
    /out-docker --version || true

# M8: Base image pinned to SHA256 digest for supply chain integrity
# Update with: docker pull node:24-trixie-slim && docker inspect --format='{{index .RepoDigests 0}}' node:24-trixie-slim
#
# Node 24 is REQUIRED, not merely current (2026-09-15). OpenClaw refuses every
# `openclaw config set` on Node 22 with:
#   "Node 22.23.2: node:sqlite truncates TEXT at embedded NUL
#    (nodejs/node#61954); use 24.16+/26.1+ or a build with the fix"
# Once OpenClaw migrates its cron store to SQLite it depends on node:sqlite, and
# on Node 22 that data-corruption bug makes it refuse to write at all. On the dev
# host this presented as an OpenClaw crash-loop (exit 1, 14 restarts) with no log
# line explaining it, because init-openclaw-config.sh discarded the stderr that
# carried this exact message — see the _oc_config_set fix in that script.
#
# Do NOT drop back to node:22 to "reduce churn": it silently disables agent
# sandbox configuration, which is a security control, and re-arms the crash-loop.
# digest for node:24-trixie-slim, pinned 2026-09-24 (moved off bookworm: all 17
# CRITICAL CVEs in this image were Debian 12 packages with no fix available)
# (previous pin from 2026-09-15 was stale — Docker Hub had rebuilt the tag).
# Re-pinned 2026-10-24 to Node v24.22.1: OpenClaw 2026.10.6 refuses to run on
# the old pin's Node 24.21.0 ("openclaw requires Node >=24.22.1 <25, or
# >=26.12.1"), which failed its compat check before Sunday's upgrade.
FROM node:24-trixie-slim@sha256:fc3d17e5f2086c620cceb5410af6a7b1e44e6e3079865fbd991101784c896fe6
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies
# Repository signature verification is ENABLED. The previous `Trusted: yes`
# workaround existed because apt 2.6 on ARM64/bookworm failed gpgv clearsign
# verification, and it disabled signature checking to get around it — the
# upstream note here said to remove it once apt was fixed. Moving to trixie
# does that: apt 3.0.3 verifies correctly on arm64 (tested 2026-09-24,
# `apt-get update` succeeding with Signed-By intact), so the flag is gone from
# the Debian, Wazuh and 1Password entries alike. Do not reintroduce it: an
# image that installs packages without verifying repo signatures is a
# supply-chain exposure, not a convenience.
#
# ClamAV comes from forky (Debian testing): trixie's 1.4.6 is still vulnerable to the
# CVE-2026-76xxx batch; fixed in 1.4.7 (forky 1.4.7+dfsg-1). Pin clamav* plus libpcre2-8-0
# (libclamav12 needs >= 10.47); everything else stays on stable. Drop once trixie ships >= 1.4.7.
RUN printf 'Types: deb\nURIs: http://deb.debian.org/debian\nSuites: forky\nComponents: main\nSigned-By: /usr/share/keyrings/debian-archive-keyring.gpg\n' \
        > /etc/apt/sources.list.d/debian-forky.sources \
    && printf 'Package: *\nPin: release n=forky\nPin-Priority: 1\n\nPackage: clamav* clamdscan libclamav* libpcre2-8-0\nPin: release n=forky\nPin-Priority: 990\n' \
        > /etc/apt/preferences.d/clamav-forky \
    && apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends \
        openssh-client \
        netcat-openbsd \
        git \
        curl \
        ca-certificates \
        unzip \
        gosu \
        gnupg \
        python3 \
        clamav clamav-daemon clamav-freshclam \
    && rm -rf /var/cache/apt/archives/*.deb /var/lib/apt/lists/*

# Docker CLI only (no daemon) — required for agents.defaults.sandbox.backend=docker.
# OpenClaw shells out to the `docker` binary itself (dockerode/DOCKER_HOST alone is
# not enough — confirmed 2026-08-17: "Sandbox mode requires Docker, but the 'docker'
# command was not found in PATH"). This container never gets a docker.sock mount;
# DOCKER_HOST points at the scoped docker-socket-proxy service instead (see
# docker-compose.yml). Built from source via docker-cli-builder above (2026-09-08)
# instead of the docker-ce-cli apt package — same version, current Go toolchain.
COPY --from=docker-cli-builder /out-docker /usr/local/bin/docker
RUN chmod +x /usr/local/bin/docker

# Trivy vulnerability scanner — pinned version with checksum verification (M7 fix)
# 2026-09-21 Sunday upgrade: 0.72.0 -> 0.74.0, GitHub's current latest release
# (verified: `gh`/GitHub API `releases/latest` for aquasecurity/trivy, matches
# the Homebrew trivy already running on the host for this same run's scans).
ARG TRIVY_VERSION=0.77.0  # SCRUM-100: patched Go; 2026-12-01 latest (GitHub Releases)
# R2-M1: Download Trivy with checksum verification for supply chain integrity
RUN DPKG_ARCH=$(dpkg --print-architecture) && \
    case "$DPKG_ARCH" in \
      arm64) TRIVY_ARCH="ARM64" ;; \
      amd64) TRIVY_ARCH="64bit" ;; \
      armhf) TRIVY_ARCH="ARM" ;; \
      *) TRIVY_ARCH="$DPKG_ARCH" ;; \
    esac &&     curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o "/tmp/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb"         "https://github.com/aquasecurity/trivy/releases/download/v${TRIVY_VERSION}/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" &&     curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o /tmp/trivy_checksums.txt         "https://github.com/aquasecurity/trivy/releases/download/v${TRIVY_VERSION}/trivy_${TRIVY_VERSION}_checksums.txt" &&     cd /tmp && grep "trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" trivy_checksums.txt | sha256sum -c - &&     dpkg -i "/tmp/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" &&     rm "/tmp/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" /tmp/trivy_checksums.txt

# ClamAV DB directory — pre-download virus signatures at build time
RUN mkdir -p /var/lib/clamav \
    && (freshclam --quiet 2>/dev/null || echo "freshclam: virus DB download deferred to runtime")

# clamd.conf for bot — socket and state in /tmp (compatible with read_only rootfs)
RUN printf '%s\n' \
    'LocalSocket /tmp/clamd.ctl' \
    'LocalSocketMode 666' \
    'PidFile /tmp/clamd.pid' \
    'DatabaseDirectory /var/lib/clamav' \
    'TemporaryDirectory /tmp' \
    'LogFile /tmp/clamav.log' \
    'LogFileMaxSize 10M' \
    > /etc/clamav/clamd.conf

# Wazuh agent — HIDS / FIM for bot workspace monitoring
# ARM64-native since Wazuh 4.3; chown to node so it runs without root.
# SCRUM-101: 4.9.2 → 4.14.5 (latest 4.x; ships underscore >= 1.13, retiring the
# CVE-2021-23358 .trivyignore suppression, and clears accumulated agent-lib CVEs).
# 2026-09-21 Sunday upgrade: 4.14.5 -> 4.14.7, the current latest 4.x tag
# (verified via Docker Hub wazuh/wazuh-manager tags — same upstream release
# train the wazuh-manager sidecar already pins at 4.14.7; this keeps the
# in-image agent version aligned with it).
# 2026-09-27 Sunday upgrade: 4.14.7 -> 4.14.8. The 2026-09-26 run bumped the
# wazuh-agent sidecar (docker/wazuh-agent/Dockerfile) and wazuh-manager tag in
# docker-compose.yml to 4.14.8 but missed this second, separate in-image agent
# copy inside OpenClaw's own container — caught by this run's full-repo
# WAZUH_VERSION grep. Verified 4.14.8 is latest stable 4.x via GitHub releases
# (v4.14.8, 2026-09-25; v5.0.0 line is still beta).
ARG WAZUH_VERSION=4.14.12
RUN curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors https://packages.wazuh.com/key/GPG-KEY-WAZUH \
        | gpg --dearmor -o /usr/share/keyrings/wazuh.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" \
        > /etc/apt/sources.list.d/wazuh.list \
    && apt-get update \
    && WAZUH_MANAGER=127.0.0.1 apt-get install -y --no-install-recommends \
        wazuh-agent=${WAZUH_VERSION}-1 \
    && rm -rf /var/cache/apt/archives/*.deb /var/lib/apt/lists/* \
    && chown -R node:node /var/ossec

# 2026-09-02: CVE-2026-59873 (node-tar DoS via crafted gzip bomb, fixed in tar 7.5.19)
# in the base image's global npm CLI (vendored tar 7.5.11 under npm's own
# node_modules, not an OpenClaw/app dependency). npm 12.0.2 is the first npm
# release that requires tar>=7.5.19 itself, so bumping npm is the fix rather than
# patching tar directly underneath it (npm manages that tree). Done before any
# other global npm install so every subsequent one uses the patched npm/tar.
# 2026-09-25 Sunday upgrade: 12.0.2 -> 12.1.0, latest stable per `npm view npm
# version` (verified against the npm registry same day) — no CVE motivating
# this one, routine latest-stable-release bump per the no-exceptions directive.
# 2026-12-01: 12.1.0 -> 12.2.3 (npm dist-tag latest, published 2026-11-18). Trivy
# flagged 12.1.0's bundled undici 6.28.0 (CVE-2026-109383/-109869/-19534/-87018,
# fixed 6.29.1) and brace-expansion 5.0.9 (CVE-2026-102276/-102278, fixed
# 5.0.11); 12.2.3 bundles undici 6.29.1 and brace-expansion 5.0.12 (verified
# from the `npm pack npm@12.2.3` tarball).
RUN npm install -g npm@12.2.3

# Install bun via npm (avoids curl|bash supply chain risk)
# M8: Pin bun to specific version for reproducible builds
# 2026-09-25 Sunday upgrade: 1.2.4 -> 1.4.2, latest stable per GitHub Releases
# (oven-sh/bun, verified same day) — routine latest-stable bump.
# 2026-12-01: 1.4.2 -> 1.4.5, `npm view bun version` same day.
RUN npm install -g bun@1.4.5

# Enable pnpm (OpenClaw uses pnpm for package management)
RUN corepack enable

# Set working directory
WORKDIR /app

# Install OpenClaw from npm registry, pinned to an explicit version. Pin lives in
# docker/versions.env (OPENCLAW_VERSION) — the single source of truth shared with
# scripts/update-agentshroud.sh and CI's CVE tracking. To bump: run
# `scripts/update-agentshroud.sh --bot openclaw --openclaw-latest` (runs a
# compatibility check against the candidate before it ever touches this file), or
# `npm view openclaw version` + edit OPENCLAW_VERSION in docker/versions.env directly.
#
# (Superseded 2026-06-13 owner decision to float @latest — every rebuild silently
# picking up whatever's newest on npm made updates unreviewable and undetectable.)
#
# An ARG referenced in a RUN command silently substitutes an empty string if unset
# (unlike a FROM-line ARG, which hard-fails) — `openclaw@` with nothing after the @
# is ambiguous across npm versions, so assert non-empty explicitly rather than rely
# on npm's behavior for a malformed version spec.
ARG OPENCLAW_VERSION
RUN test -n "$OPENCLAW_VERSION" || { echo "ERROR: OPENCLAW_VERSION build arg is required — see docker/versions.env" >&2; exit 1; } \
 && npm install -g openclaw@${OPENCLAW_VERSION} \
 && cat "$(npm root -g)/openclaw/package.json" | node -e "process.stdout.write(JSON.parse(require('fs').readFileSync(0)).version)" > /app/.openclaw-image-version \
 && ACTUAL_VERSION="$(cat /app/.openclaw-image-version)" \
 && [ "$ACTUAL_VERSION" = "$OPENCLAW_VERSION" ] || { echo "ERROR: installed openclaw version ($ACTUAL_VERSION) does not match pinned OPENCLAW_VERSION ($OPENCLAW_VERSION)" >&2; exit 1; } \
 && npm cache clean --force
# 2026-12-01: openclaw pins its own `npm` dependency to an exact version
# (2026.11.13 -> npm 12.2.1), and npm ships its node_modules as
# bundleDependencies, so an `overrides` entry cannot reach them. npm 12.2.1
# bundles undici 6.29.0 (CVE-2026-109383/-109869/-87018, fixed 6.29.1). undici
# 6.29.1 has zero dependencies, is a patch release on the same line, and its
# only dependent in that tree (node-gyp) declares ^6.25.0 — so the fix is a
# drop-in of the registry tarball (`npm pack` verifies it against the
# registry's sha512 integrity). Guarded with semver so it only ever moves a
# copy FORWARD: once openclaw's pinned npm bundles >= 6.29.1 this is a no-op,
# and it fails the build if a dependent's declared range would not accept it.
ARG OPENCLAW_NPM_UNDICI_FLOOR=6.29.1
RUN set -eu; \
    SEMVER="$(npm root -g)/npm/node_modules/semver"; \
    cd /tmp; \
    for pj in $(find "$(npm root -g)/openclaw/node_modules" -path '*/node_modules/npm/node_modules/undici/package.json'); do \
      d="$(dirname "$pj")"; cur="$(node -p "require('$pj').version")"; \
      if node -e "process.exit(require('$SEMVER').lt('$cur','$OPENCLAW_NPM_UNDICI_FLOOR')?0:1)"; then \
        for dep in "$(dirname "$d")"/*/package.json; do \
          node -e "const p=require('$dep'),r=(p.dependencies||{}).undici; if(r&&!require('$SEMVER').satisfies('$OPENCLAW_NPM_UNDICI_FLOOR',r)){console.error('undici range '+r+' in '+'$dep'+' rejects $OPENCLAW_NPM_UNDICI_FLOOR');process.exit(1)}"; \
        done; \
        tgz="$(npm pack "undici@$OPENCLAW_NPM_UNDICI_FLOOR" --silent)"; \
        rm -rf "$d"; mkdir -p "$d"; tar -xzf "$tgz" -C "$d" --strip-components=1; rm -f "$tgz"; \
        echo "openclaw bundled undici: $cur -> $(node -p "require('$pj').version") ($d)"; \
      else \
        echo "openclaw bundled undici: $cur already >= $OPENCLAW_NPM_UNDICI_FLOOR, unchanged ($d)"; \
      fi; \
    done; \
    npm cache clean --force
# 2026.9.6+ defers part of its own npm postinstall lifecycle to first CLI
# invocation (writes/clears a `.openclaw-lifecycle-pending` marker inside its
# own package directory — see scripts/lib/package-lifecycle-marker.mjs in the
# openclaw npm package). Our image installs this package as root at build
# time but always RUNS it as the non-root `node` user, so if that first
# invocation happens at runtime, `node` can't write the root-owned marker and
# every invocation fails: "package lifecycle is incomplete ... EACCES".
# Completing it once here, as root, at build time avoids that entirely —
# confirmed 2026-09-24 (Sunday upgrade compat check on the 2026.9.6 candidate).
RUN openclaw --version
# SECURITY: Route LLM API through AgentShroud gateway
COPY docker/scripts/patch-anthropic-sdk.sh /usr/local/bin/patch-anthropic-sdk.sh
RUN sh /usr/local/bin/patch-anthropic-sdk.sh

# Install Playwright for browser automation (browser-fetch skill)
# SCRUM-101: 1.50.1 → 1.55.1 (clears playwright CVE-2025-59288 HIGH; fixed floor).
# 2026-09-25 Sunday upgrade: 1.55.1 → 1.63.0 — this pin had gone stale for a
# full year (last touched 2025-09-23) despite eight intervening minor releases;
# latest stable per `npm view playwright version` / GitHub Releases, verified
# same day. No CVE fix motivating this one specifically; routine latest-stable
# bump per the no-exceptions directive. `npx playwright install --with-deps
# chromium` re-downloads the matching browser build for 1.63.0, so no stale
# browser/driver mismatch.
# 2026-12-01: 1.63.0 -> 1.65.1, `npm view playwright version` same day.
RUN npm install -g playwright@1.65.1 && \
    npx playwright install --with-deps chromium

# SECURITY: Route Telegram API through AgentShroud gateway
# NOTE: placed after Playwright to preserve the expensive Playwright cache layer
COPY docker/scripts/patch-telegram-sdk.sh /usr/local/bin/patch-telegram-sdk.sh
RUN sh /usr/local/bin/patch-telegram-sdk.sh
# NOISE REDUCTION: Demote Slack pong timeout warnings to debug level
COPY docker/scripts/patch-slack-sdk.sh /usr/local/bin/patch-slack-sdk.sh
RUN sh /usr/local/bin/patch-slack-sdk.sh
# NETWORK: Route ws wss:// connections through HTTPS_PROXY CONNECT tunnel.
# Required because openclaw uses Node.js Compile Cache (module.enableCompileCache),
# which bypasses the runtime require.cache patch in setup-https-proxy.js.
# Disk-level patch ensures the proxy routing is baked into the compiled bytecode.
COPY docker/scripts/patch-ws-proxy.sh /usr/local/bin/patch-ws-proxy.sh
RUN sh /usr/local/bin/patch-ws-proxy.sh
# LOCAL-ONLY MEDIA (SCRUM-851): no automatic cloud fallback after the configured
# image model (local FLUX) fails. `openclaw infer image generate` otherwise adds
# google/openai even with mediaModels.image.fallbacks: []. Fails the build on drift.
COPY docker/scripts/patch-openclaw-media-fallback.sh /usr/local/bin/patch-openclaw-media-fallback.sh
RUN sh /usr/local/bin/patch-openclaw-media-fallback.sh
# 1Password CLI floor (2026-12-01): `op` 2.42.0 was built with golang.org/x/net
# 0.61.0 (CVE-2026-78661, fixed 0.62.0); 2.43.0 (stable channel, apt Packages
# 2.43.0-1, published 2026-12-01) clears it in the rescan. The apt install stays
# unpinned so it tracks the latest stable release, but the build fails if apt
# hands back anything older than this floor. Referencing the ARG in the RUN also
# invalidates a cached layer that still holds an older op.
ARG OP_CLI_MIN_VERSION=2.43.0
# Install 1Password CLI for secure secret management (multi-arch)
# R2-H1: GPG signature verification for supply chain integrity
RUN curl -sS https://downloads.1password.com/linux/keys/1password.asc | \
    gpg --dearmor --output /usr/share/keyrings/1password-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/1password-archive-keyring.gpg] https://downloads.1password.com/linux/debian/$(dpkg --print-architecture) stable main" | \
    tee /etc/apt/sources.list.d/1password.list && \
    apt-get update \
    && apt-get install -y --no-install-recommends 1password-cli \
    && rm -rf /var/cache/apt/archives/*.deb /var/lib/apt/lists/* \
    && op_v="$(op --version)" \
    && dpkg --compare-versions "$op_v" ge "$OP_CLI_MIN_VERSION" \
    || { echo "ERROR: 1password-cli ${op_v:-missing} < required ${OP_CLI_MIN_VERSION}" >&2; exit 1; }
# Create directories for AgentShroud configuration and workspace.
# .openclaw is OpenClaw's canonical config dir; agentshroud-config volume mounts directly
# here at runtime so there must be NO symlink — OpenClaw refuses exec approvals on symlink paths.
RUN mkdir -p /home/node/.openclaw && \
    mkdir -p /home/node/.agentshroud && \
    mkdir -p /home/node/agentshroud/workspace && \
    mkdir -p /home/node/.ssh && \
    mkdir -p /home/node/.npm-global/bin && \
    chown -R node:node /home/node

# Copy SCAP content for compliance scanning.
# NOTE: openscap-scanner is intentionally NOT installed in this image (ARM64/bookworm
# build failures — see commit 7128946). oscap runs on the GATEWAY via oscap-docker
# which reads these files from inside the bot container at scan time. Do not remove.
RUN mkdir -p /usr/share/xml/scap/ssg/content
COPY docker/scap-content/ssg-debian13-ds.xml /usr/share/xml/scap/ssg/content/
COPY docker/scap-content/agentshroud-tailoring.xml /usr/share/xml/scap/ssg/content/agentshroud-tailoring.xml

# Wazuh ossec.conf for bot — FIM on workspace, rootcheck disabled (non-root)
RUN printf '%s\n' \
    '<!-- Wazuh agent — AgentShroud Bot container -->' \
    '<ossec_config>' \
    '  <client><server><address>127.0.0.1</address><port>1514</port><protocol>tcp</protocol></server><auto_restart>no</auto_restart></client>' \
    '  <syscheck>' \
    '    <disabled>no</disabled><frequency>900</frequency><scan_on_start>yes</scan_on_start>' \
    '    <alert_new_files>yes</alert_new_files><auto_ignore>no</auto_ignore>' \
    '    <directories check_all="yes" realtime="yes" report_changes="yes">/home/node/agentshroud/workspace</directories>' \
    '    <ignore>/home/node/agentshroud/workspace/.git</ignore>' \
    '    <ignore>/home/node/agentshroud/workspace/node_modules</ignore>' \
    '    <ignore>/home/node/agentshroud/workspace/__pycache__</ignore>' \
    '    <ignore type="sregex">.pyc$</ignore>' \
    '  </syscheck>' \
    '  <rootcheck><disabled>yes</disabled></rootcheck>' \
    '  <alerts><log_alert_level>3</log_alert_level></alerts>' \
    '  <active-response><disabled>yes</disabled></active-response>' \
    '</ossec_config>' \
    > /var/ossec/etc/ossec.conf

# Copy startup and utility scripts
COPY docker/scripts/security-entrypoint.sh /usr/local/bin/security-entrypoint.sh
COPY docker/scripts/security-scheduler.sh /usr/local/bin/security-scheduler.sh
COPY docker/scripts/security-scan.sh /usr/local/bin/security-scan.sh
COPY docker/scripts/security-report.sh /usr/local/bin/security-report.sh
COPY docker/scripts/op-auth-common.sh /usr/local/bin/op-auth-common.sh
COPY docker/scripts/start-agentshroud.sh /usr/local/bin/start-agentshroud.sh
COPY docker/scripts/op-wrapper.sh /usr/local/bin/op-wrapper.sh
COPY docker/scripts/get-credential.sh /usr/local/bin/get-credential
COPY docker/scripts/1password-skill.sh /usr/local/bin/1password-skill
COPY docker/scripts/entrypoint-agentshroud.sh /usr/local/bin/entrypoint-agentshroud.sh
COPY docker/scripts/init-openclaw-config.sh /usr/local/bin/init-openclaw-config.sh
COPY docker/scripts/mcp-proxy-wrapper.js /usr/local/bin/mcp-proxy-wrapper.js
COPY docker/scripts/container-net-diag.sh /app/scripts/container-net-diag.sh
# SSH-exec helper — wraps the internal gateway /ssh/exec control-plane call so the
# agent never puts a plain-http://gateway URL on its command line (OpenClaw's
# command-safety scanner flags that as "[HIGH] Plain HTTP URL in execution context"
# and forces a Command-Approval prompt every call). Same shared script both bot
# images bake in. See the script header for the full rationale.
COPY docker/scripts/agentshroud-ssh-exec.sh /usr/local/bin/agentshroud-ssh-exec.sh

# SSH-write-file helper — same plain-HTTP-off-argv pattern as agentshroud-ssh-exec.sh,
# for the structured /ssh/write_file endpoint (writes file content, not shell commands).
COPY docker/scripts/agentshroud-ssh-write-file.sh /usr/local/bin/agentshroud-ssh-write-file.sh

# Bake in OpenClaw config defaults (cron jobs, agent patches)
# Applied to the volume on every startup by init-openclaw-config.sh
COPY docker/config/openclaw/ /app/config-defaults/openclaw/

# Bake in collaborator workspace defaults (anti-hallucination rules, public info)
# Applied to the collaborator workspace on every startup by init-openclaw-config.sh
COPY docker/bots/openclaw/workspace/collaborator-workspace/ /app/config-defaults/openclaw/collaborator-workspace/

# Bake in SSH allowlist config (approved hosts, key-only auth)
# Applied to /home/node/.ssh/config on every startup by init-openclaw-config.sh
COPY docker/config/ssh/ /app/config-defaults/ssh/


RUN chmod +x /usr/local/bin/security-entrypoint.sh \
    /usr/local/bin/security-scheduler.sh \
    /usr/local/bin/security-scan.sh \
    /usr/local/bin/security-report.sh \
    /usr/local/bin/op-auth-common.sh \
    /usr/local/bin/start-agentshroud.sh \
    /usr/local/bin/op-wrapper.sh \
    /usr/local/bin/get-credential \
    /usr/local/bin/1password-skill \
    /usr/local/bin/entrypoint-agentshroud.sh \
    /usr/local/bin/init-openclaw-config.sh \
    /usr/local/bin/agentshroud-ssh-exec.sh \
    /usr/local/bin/agentshroud-ssh-write-file.sh \
    /usr/local/bin/mcp-proxy-wrapper.js \
    /usr/local/bin/patch-anthropic-sdk.sh \
    /usr/local/bin/patch-telegram-sdk.sh \
    /usr/local/bin/patch-slack-sdk.sh

# Branding assets — logo for Telegram startup photo notifications
COPY branding/logos/png/logo.png /app/branding/logo.png
COPY branding/logos/svg/logo.svg /app/branding/logo.svg
COPY branding/social/telegram-avatar-512x512.png /app/branding/telegram-avatar.png

# Copy documentation
COPY docker/bot-capabilities.md /app/bot-capabilities.md
COPY docker/SYSTEM-INSTRUCTIONS-SECURITY.md /app/SYSTEM-INSTRUCTIONS-SECURITY.md

# OCI Image labels
# AGENTSHROUD_VERSION comes from docker/versions.env (via docker-compose.yml's
# build.args) — kept in sync with gateway/__init__.py's __version__ by
# scripts/sync-version.sh. Was hardcoded "1.0.0" and never updated past the
# first release; read live by gateway/soc/services.py for the SOC dashboard's
# service list, so a stale value here silently misreports every deploy since.
ARG AGENTSHROUD_VERSION=dev
LABEL org.opencontainers.image.title="AgentShroud Bot"
LABEL org.opencontainers.image.description="AgentShroud platform for agentshroud bot"
LABEL org.opencontainers.image.vendor="AgentShroud"
LABEL org.opencontainers.image.version="${AGENTSHROUD_VERSION}"
LABEL org.opencontainers.image.source="https://github.com/idallasjlabs/agentshroud"

# SECURITY (M2): Remove unnecessary interpreter entrypoints from PATH.
# Avoid purging essential base packages to keep image builds warning-free.
RUN rm -f /usr/bin/perl /usr/bin/perl5* 2>/dev/null || true

# Strip setuid/setgid bits — CIS Docker Benchmark 4.8 (R2-H2 fix)
RUN find / -perm /6000 -type f -exec chmod a-s {} + 2>/dev/null || true

# NPM_CONFIG_PREFIX: writable volume path for runtime `npm install -g` (Update Now button)
# PATH: prioritise runtime-volume bin over /usr/local/bin so updates take effect immediately
ENV NPM_CONFIG_PREFIX=/home/node/.npm-global
ENV PATH="/home/node/.npm-global/bin:${PATH}"

# Create memory-backups directory as node:node so Docker named volumes
# are initialized with correct ownership (prevents root:root write failures).
# Must run as root (before USER node) since /app is root-owned.
RUN mkdir -p /app/memory-backups && chown node:node /app/memory-backups

# Switch to non-root user (node user has UID 1000)
USER node
ENV HOME=/home/node
WORKDIR /home/node

# Expose AgentShroud gateway port
EXPOSE 18789

# Healthcheck
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -sf http://localhost:18789/ -o /dev/null || exit 1

# Start AgentShroud gateway via wrapper script
CMD ["/usr/local/bin/start-agentshroud.sh"]

# Repo commit this image was built from (set by scripts/asb and
# sunday-upgrade-apply.sh via docker-compose.yml build args). Last so the
# per-commit ARG never invalidates cached layers above it.
ARG AGENTSHROUD_GIT_SHA=unknown
LABEL org.opencontainers.image.revision="${AGENTSHROUD_GIT_SHA}"
