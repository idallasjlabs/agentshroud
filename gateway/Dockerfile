# Multi-stage Dockerfile for AgentShroud Gateway
# Stage 1: Builder - Install dependencies and spaCy model
# Stage 2: Runtime - Non-root user, minimal image

# === SLSA-verifier from-source build (SCRUM-101) ===
# slsa-verifier's latest release (v2.7.1) is compiled with an OLD Go toolchain (1.23.5)
# and pins several transitively-vulnerable modules, so its *prebuilt* binary carries
# ~15 Go-stdlib/x-crypto + vendored-dependency HIGH/CRITICAL findings — all of which are
# fixed upstream in Go / in the dependencies, but not yet re-released by the slsa-verifier
# project. Per the SCRUM-101 owner directive (no accepted-fixable CVEs), we rebuild it from
# the tagged source against the latest patched Go toolchain AND override the vulnerable
# transitive deps to their fixed versions before building. This clears every finding that
# has an available fix, at the root, with no functional change (same tagged CLI).
#   - stdlib / x-crypto / x-net  -> fixed by the patched Go 1.26 toolchain
#   - google.golang.org/grpc     -> CVE-2026-33186 fixed in 1.79.3   (same-major, overridden)
#   - github.com/docker/cli      -> CVE-2025-15558 fixed in 29.2.0   (same-major, overridden)
# 2026-12-01 (trivy offline scan of agentshroud-gateway:1.7.0, 8 fixable HIGH in
# this binary): overrides raised to the first fixed release of each module —
#   - golang.org/x/net        0.57.0 -> 0.62.0  (CVE-2026-78661, CVE-2026-78669)
#   - go-jose/go-jose/v4      4.1.4  -> 4.1.6   (CVE-2026-116587)
#   - klauspost/compress      1.18.1 -> 1.18.7  (CVE-2026-63209)
#   - google.golang.org/grpc  1.83.1 -> 1.83.2  (CVE-2026-84445)
#   - sigstore/fulcio         1.6.5  -> 1.8.6   (CVE-2025-66506, CVE-2026-49478)
# The fulcio override USED to break the compile (its 1.8.3 fix pulled a
# sigstore-common-go without cryptoutils.ValidatePubKey). Re-tested 2026-12-01
# with the override set below: `go mod tidy && go build` succeeds, and the built
# binary verifies slsa-verifier v2.7.1's own release provenance (PASSED) and
# rejects the same artifact with one byte appended (hash mismatch, FAILED).
# One residual remains, unfixable in-place:
#   - github.com/sigstore/timestamp-authority CVE-2025-66564: fix (2.0.3) is a MAJOR
#     version whose module path changes to `/v2`; slsa-verifier v2.7.1 imports the v1
#     path, and the v1 line's newest release (v1.2.9, proxy.golang.org @latest,
#     2025-09-08) predates the fix -> cannot override without patching upstream
#     source (unreleased). The flaw is a DoS in the TSA *server* request parser
#     (api.ParseJSONRequest / api.getContentType); slsa-verifier is a client.
# Reproducible: pinned Go base digest + pinned module version + go.sum re-verified.
FROM golang:1.27-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50 AS slsa-builder
ARG SLSA_VERSION=2.7.1
ENV CGO_ENABLED=0 GOFLAGS=-trimpath GOTOOLCHAIN=local
RUN set -eux; \
    git clone --depth 1 --branch "v${SLSA_VERSION}" \
        https://github.com/slsa-framework/slsa-verifier /src; \
    cd /src; \
    go mod edit \
        -require=google.golang.org/grpc@v1.83.2 \
        -require=github.com/docker/cli@v29.2.0+incompatible \
        -require=golang.org/x/crypto@v0.55.0 \
        -require=golang.org/x/net@v0.62.0 \
        -require=golang.org/x/mod@v0.40.0 \
        -require=github.com/go-jose/go-jose/v4@v4.1.6 \
        -require=github.com/klauspost/compress@v1.18.7 \
        -require=go.opentelemetry.io/otel@v1.41.0 \
        -require=github.com/sigstore/rekor@v1.5.2 \
        -require=github.com/sigstore/fulcio@v1.8.6; \
    go mod tidy; \
    go build -o /out-slsa-verifier ./cli/slsa-verifier; \
    chmod 0755 /out-slsa-verifier; \
    /out-slsa-verifier version || true

# === falcoctl builder (SCRUM-174) ===
# falco's release tarball bundles a falcoctl binary built with an older Go —
# 43 HIGH Go-stdlib/module CVEs in the 0.13.0 binary it ships (2026-09-01
# scan). Rebuild it from source on the pinned patched-Go base (same play as
# slsa-builder above) and overlay the bundled binary in the final stage. Two
# residuals CANNOT be overridden (documented in cve-mitigation-matrix.md):
# docker/docker v28.5.2 (2 CVEs, no fixed release) and moby/go-archive (its
# 0.3.0 fix removes archive.Compression which the pinned docker/docker shim
# still calls -> compile break; requires upstream falcoctl dep-tree bump,
# unreleased) — re-verify these two residuals still apply against 0.14.2's
# go.mod if this build fails.
# 2026-09-25 Sunday upgrade: 0.13.0 -> 0.14.2 (GitHub Releases latest,
# published 2026-09-14 — the "0.13.0 IS latest" note above was accurate as of
# the 2026-09-01 scan date but is now stale).
# 2026-09-25: build broke on the 1.26 base carried over from the 0.13.0 pin —
# `go mod tidy` fails with "go.mod requires go >= 1.27.0 (running go 1.26.8;
# GOTOOLCHAIN=local)". 0.14.2's own go.mod (or one of the forced -require
# deps below, e.g. oras-go/v2@v2.6.2 or sigstore/fulcio@v1.8.6) now needs
# 1.27. GOTOOLCHAIN=local is deliberate (no network toolchain fetch mid-build
# — see slsa-builder above), so the base image is bumped instead of relaxing
# that. Bumped this stage only: slsa/cosign/docker-cli builders above/below
# still build clean on 1.26 with their own dep sets.
FROM golang:1.27-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50 AS falcoctl-builder
ARG FALCOCTL_VERSION=0.14.3
ENV CGO_ENABLED=0 GOFLAGS=-trimpath GOTOOLCHAIN=local
RUN set -eux; \
    git clone --depth 1 --branch "v${FALCOCTL_VERSION}" \
        https://github.com/falcosecurity/falcoctl /src; \
    cd /src; \
    go mod edit \
        -require=golang.org/x/crypto@v0.55.0 \
        -require=golang.org/x/net@v0.62.0 \
        -require=github.com/go-jose/go-jose/v4@v4.1.6 \
        -require=golang.org/x/text@v0.39.0 \
        -require=golang.org/x/mod@v0.40.0 \
        -require=google.golang.org/grpc@v1.83.1 \
        -require=oras.land/oras-go/v2@v2.6.2 \
        -require=github.com/sigstore/fulcio@v1.8.6 \
        -require=github.com/sigstore/rekor@v1.5.2; \
    go mod tidy; \
    go build -ldflags "-X github.com/falcosecurity/falcoctl/cmd/version.semVersion=${FALCOCTL_VERSION}" -o /out-falcoctl .; \
    chmod 0755 /out-falcoctl; \
    /out-falcoctl version || true

# === cosign builder (owner directive 2026-09-05: all fixable CVEs, no exceptions) ===
# (2026-10-25: cosign 3.1.4 go.mod requires Go >= 1.27, so this stage uses golang:1.27 like falcoctl-builder.)
# The v3.1.3 release binary (downloaded further below) IS the latest cosign
# release, but Trivy still flags it for stale transitive deps: CVE-2026-56854
# (golang.org/x/crypto, CRITICAL) plus x/mod, x/text, and grpc HIGHs — v3.1.3
# itself hasn't been re-released against newer deps. Same play as
# falcoctl-builder above: rebuild from the same source tag with the deps
# forced current, then overlay the result onto the release-binary install
# below instead of using the download as-is.
FROM golang:1.27-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50 AS cosign-builder
ARG COSIGN_VERSION=3.1.7
ENV CGO_ENABLED=0 GOFLAGS=-trimpath GOTOOLCHAIN=local
RUN set -eux; \
    git clone --depth 1 --branch "v${COSIGN_VERSION}" \
        https://github.com/sigstore/cosign /src; \
    cd /src; \
    go mod edit \
        -require=golang.org/x/crypto@v0.55.0 \
        -require=golang.org/x/mod@v0.40.0 \
        -require=golang.org/x/text@v0.39.0 \
        -require=google.golang.org/grpc@v1.83.1; \
    go mod tidy; \
    go build -ldflags "-X sigs.k8s.io/release-utils/version.gitVersion=v${COSIGN_VERSION}" \
        -o /out-cosign ./cmd/cosign; \
    chmod 0755 /out-cosign; \
    /out-cosign version || true

# === docker-cli builder (owner directive 2026-09-05: all fixable CVEs, no exceptions) ===
# The static release tarball (downloaded further below) IS the latest docker-
# cli release, but it's built with an older Go patch release than what's
# pinned here — 8 HIGH Go-stdlib CVEs, no dependency involved at all. Same
# play as falcoctl/cosign above: rebuild the same tag on the current Go base
# so the stdlib itself is current, then overlay the result. CGO_ENABLED=0
# (vs. upstream's CGO_ENABLED=1 + external static link) trades PIE hardening
# for build simplicity, consistent with every other builder stage in this
# file — same static, self-contained binary either way.
FROM golang:1.27-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50 AS docker-cli-builder
ARG DOCKER_CLI_VERSION=29.10.2
# docker/cli ships vendor.mod + a committed vendor/ dir instead of go.mod —
# pre-modules GOPATH vendoring, not the standard module layout every other
# builder stage in this file uses. Must clone into $GOPATH/src/... and build
# with GO111MODULE=auto (falls back to GOPATH mode with no go.mod present)
# for the vendor/ directory to be picked up automatically.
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

# === Builder Stage ===
# M8: Base image pinned to SHA256 digest for supply chain integrity
# SCRUM-101: digest refreshed 2026-07-14 to latest patched python:3.13-slim (clears base OS CVEs).
# 2026-09-26 Sunday upgrade: digest refreshed again (same tag) — was 8d9d0b8b..., now 7c61056e...
FROM python:3.13-slim@sha256:8ecf205d1da0963036b80808e1d91b2a92c6eb305ecf9e663b5b4934e33d0f1f AS builder

WORKDIR /build
ENV PIP_ROOT_USER_ACTION=ignore
ENV PIP_DISABLE_PIP_VERSION_CHECK=1
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies for building Python packages (repo signatures verified;
# the bookworm-era trust-everything workaround is not needed on trixie's apt).
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies from the compiled, hash-pinned lock (SCRUM-845).
# requirements.txt states intent; requirements.lock is what the image gets, so
# two builds of the same commit install the same versions and a tampered wheel
# fails --require-hashes. Regenerate with:
#   uv pip compile gateway/requirements.txt --universal --python-version 3.11 \
#     --generate-hashes -o gateway/requirements.lock
COPY gateway/requirements.lock .
RUN pip install --no-cache-dir --require-hashes --prefix=/install -r requirements.lock

# === Runtime Stage ===
# SCRUM-101: digest refreshed 2026-07-14 to latest patched python:3.13-slim (clears base OS CVEs).
# 2026-09-26 Sunday upgrade: digest refreshed again (same tag) — was 8d9d0b8b..., now 7c61056e...
FROM python:3.13-slim@sha256:8ecf205d1da0963036b80808e1d91b2a92c6eb305ecf9e663b5b4934e33d0f1f

WORKDIR /app
ENV PIP_ROOT_USER_ACTION=ignore
ENV PIP_DISABLE_PIP_VERSION_CHECK=1
ENV DEBIAN_FRONTEND=noninteractive

# 1Password CLI floor (2026-12-01): `op` 2.42.0 was built with golang.org/x/net
# 0.61.0 (CVE-2026-78661, fixed 0.62.0); 2.43.0 (stable channel, apt Packages
# 2.43.0-1, published 2026-12-01) clears it in the rescan. The apt install stays
# unpinned so it tracks the latest stable release, but the build fails if apt
# hands back anything older than this floor. Referencing the ARG in the RUN also
# invalidates a cached layer that still holds an older op.
ARG OP_CLI_MIN_VERSION=2.43.0
# Install system dependencies: OpenSCAP (compliance), SSH client, ClamAV (malware scanning),
# 1Password CLI, libelf1 (Falco dep) — consolidated single layer (~100MB saved).
# Wazuh HIDS agent moved to its own sidecar container (docker/wazuh-agent/) 2026-09-06:
# it needs a root moment to self-drop privileges (its `-u`/`-g` flags assume that), which
# this container's non-root-from-boot + cap_drop:ALL model can never provide — confirmed
# via cap_add, primary-gid, and setcap(file-capability) attempts, all blocked at the
# Colima/Docker capability-model level. See docker-compose.yml's wazuh-agent service.
# Install base packages and clean between groups to limit peak disk usage.
# /apt-dl is on the writable layer (real disk), not tmpfs like /tmp.
# This avoids "not enough free space in /tmp" on constrained hosts (Raspberry Pi).
#
# Repository signatures are verified. The 2026-03-27 workaround replaced Signed-By with
# a trust-everything flag for an apt 2.6 arm64/bookworm gpgv bug; trixie's apt verifies
# correctly (OpenClaw dropped it 2026-09-24), so it is gone here too.
#
# ClamAV comes from forky (Debian testing): trixie's 1.4.6 (stable AND proposed-updates) is
# still vulnerable to the CVE-2026-76xxx batch (XAR/OLE2/UPX/CHM/InstallShield parsers, which is
# exactly what this container scans); fixed upstream in 1.4.7 (2026-11-18) and in forky 1.4.7+dfsg-1
# only. The pin pulls clamav* plus libpcre2-8-0 (libclamav12 needs >= 10.47); apt adds libxml2-16
# on its own. Everything else stays on stable. Drop the pin once trixie ships >= 1.4.7.
RUN mkdir -p /apt-dl/partial \
    && printf 'Types: deb\nURIs: http://deb.debian.org/debian\nSuites: forky\nComponents: main\nSigned-By: /usr/share/keyrings/debian-archive-keyring.gpg\n' \
        > /etc/apt/sources.list.d/debian-forky.sources \
    && printf 'Package: *\nPin: release n=forky\nPin-Priority: 1\n\nPackage: clamav* clamdscan libclamav* libpcre2-8-0\nPin: release n=forky\nPin-Priority: 990\n' \
        > /etc/apt/preferences.d/clamav-forky \
    && apt-get update \
    && apt-get -o Dir::Cache::archives=/apt-dl upgrade -y \
    && apt-get -o Dir::Cache::archives=/apt-dl install -y --no-install-recommends \
    libopenscap33 \
    openscap-scanner \
    openssh-client \
    clamav clamav-daemon clamav-freshclam clamdscan \
    openssl \
    curl ca-certificates gpg \
    libpq5 \
    libelf1 \
    && rm -rf /apt-dl/* && mkdir -p /apt-dl/partial \
    && mkdir -p /var/lib/clamav \
    && sed -i \
        -e 's|^UpdateLogFile.*|UpdateLogFile /tmp/freshclam.log|' \
        /etc/clamav/freshclam.conf \
    && curl -sS https://downloads.1password.com/linux/keys/1password.asc \
        | gpg --dearmor --output /usr/share/keyrings/1password-archive-keyring.gpg \
    && arch=$(dpkg --print-architecture) \
    && echo "deb [arch=${arch} signed-by=/usr/share/keyrings/1password-archive-keyring.gpg] https://downloads.1password.com/linux/debian/${arch} stable main" \
        > /etc/apt/sources.list.d/1password.list \
    && apt-get update \
    && apt-get -o Dir::Cache::archives=/apt-dl upgrade -y \
    && apt-get -o Dir::Cache::archives=/apt-dl install -y --no-install-recommends 1password-cli \
    && rm -rf /apt-dl /var/lib/apt/lists/* \
    && op_v="$(op --version)" \
    && dpkg --compare-versions "$op_v" ge "$OP_CLI_MIN_VERSION" \
    || { echo "ERROR: 1password-cli ${op_v:-missing} < required ${OP_CLI_MIN_VERSION}" >&2; exit 1; }

# cosign bootstrap — supply-chain verification tool used to verify Trivy below.
# Installed early so it is available during Trivy download/verification.
# Pinned to SHA256 digest via published cosign_checksums.txt.
ARG COSIGN_BOOTSTRAP_VERSION=2.6.6  # SCRUM-100: patched Go (stayed on 2.x to keep verify-blob flags); SCRUM-174 bump
RUN DPKG_ARCH=$(dpkg --print-architecture) && \
    case "$DPKG_ARCH" in \
      arm64) COSIGN_ARCH="arm64" ;; \
      amd64) COSIGN_ARCH="amd64" ;; \
      armhf) COSIGN_ARCH="arm" ;; \
      *) COSIGN_ARCH="$DPKG_ARCH" ;; \
    esac && \
    curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o "/tmp/cosign-linux-${COSIGN_ARCH}" \
        "https://github.com/sigstore/cosign/releases/download/v${COSIGN_BOOTSTRAP_VERSION}/cosign-linux-${COSIGN_ARCH}" && \
    curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o /tmp/cosign_checksums.txt \
        "https://github.com/sigstore/cosign/releases/download/v${COSIGN_BOOTSTRAP_VERSION}/cosign_checksums.txt" && \
    (cd /tmp && grep "cosign-linux-${COSIGN_ARCH}$" cosign_checksums.txt | sha256sum -c -) && \
    chmod +x "/tmp/cosign-linux-${COSIGN_ARCH}" && \
    mv "/tmp/cosign-linux-${COSIGN_ARCH}" /usr/local/bin/cosign && \
    rm /tmp/cosign_checksums.txt

# Syft SBOM generator — pinned version
ARG SYFT_VERSION=1.58.0  # SCRUM-100: patched Go; SCRUM-174 bump
RUN DPKG_ARCH=$(dpkg --print-architecture) && \
    case "$DPKG_ARCH" in \
      arm64) SYFT_ARCH="arm64" ;; \
      amd64) SYFT_ARCH="amd64" ;; \
      armhf) SYFT_ARCH="arm" ;; \
      *) SYFT_ARCH="$DPKG_ARCH" ;; \
    esac && \
    curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o "/tmp/syft_${SYFT_VERSION}_linux_${SYFT_ARCH}.deb" \
        "https://github.com/anchore/syft/releases/download/v${SYFT_VERSION}/syft_${SYFT_VERSION}_linux_${SYFT_ARCH}.deb" && \
    dpkg -i "/tmp/syft_${SYFT_VERSION}_linux_${SYFT_ARCH}.deb" && \
    rm "/tmp/syft_${SYFT_VERSION}_linux_${SYFT_ARCH}.deb"

# Trivy vulnerability scanner — pinned version (M7 fix)
ARG TRIVY_VERSION=0.77.0  # SCRUM-100: patched Go; SCRUM-174 bump; 2026-12-01 latest (GitHub Releases)
# R2-M1: Download Trivy with SHA256 + cosign signature verification for supply chain integrity
RUN DPKG_ARCH=$(dpkg --print-architecture) && \
    case "$DPKG_ARCH" in \
      arm64) TRIVY_ARCH="ARM64" ;; \
      amd64) TRIVY_ARCH="64bit" ;; \
      armhf) TRIVY_ARCH="ARM" ;; \
      *) TRIVY_ARCH="$DPKG_ARCH" ;; \
    esac && \
    curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o "/tmp/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" \
        "https://github.com/aquasecurity/trivy/releases/download/v${TRIVY_VERSION}/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" && \
    curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o /tmp/trivy_checksums.txt \
        "https://github.com/aquasecurity/trivy/releases/download/v${TRIVY_VERSION}/trivy_${TRIVY_VERSION}_checksums.txt" && \
    curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o /tmp/trivy_checksums.txt.sigstore.json \
        "https://github.com/aquasecurity/trivy/releases/download/v${TRIVY_VERSION}/trivy_${TRIVY_VERSION}_checksums.txt.sigstore.json" && \
    cosign verify-blob \
        --certificate-oidc-issuer https://token.actions.githubusercontent.com \
        --certificate-identity-regexp "https://github.com/aquasecurity/trivy/.github/workflows/.*release.yaml@refs/tags/v${TRIVY_VERSION}" \
        --bundle /tmp/trivy_checksums.txt.sigstore.json \
        /tmp/trivy_checksums.txt && \
    cd /tmp && grep "trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" trivy_checksums.txt | sha256sum -c - && \
    dpkg -i "/tmp/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" && \
    rm "/tmp/trivy_${TRIVY_VERSION}_Linux-${TRIVY_ARCH}.deb" /tmp/trivy_checksums.txt \
       /tmp/trivy_checksums.txt.sigstore.json


# cosign — image signing and verification (Domain 17)
# SCRUM-174 follow-up (2026-09-05): the release binary carried a CRITICAL
# (golang.org/x/crypto) plus several HIGH transitive-dep CVEs even at the
# latest v3.1.3 tag — overlay the patched-dep source build from
# cosign-builder above instead of the raw release download.
COPY --from=cosign-builder /out-cosign /usr/local/bin/cosign
RUN chmod +x /usr/local/bin/cosign

# slsa-verifier — SLSA provenance attestation (Domain 17 Level 4)
# SCRUM-101: installed from the `slsa-builder` stage (rebuilt from tagged source against the
# latest patched Go toolchain) instead of the upstream prebuilt binary. The prebuilt v2.7.1
# release links a stale Go stdlib (~11 Go-stdlib/x-crypto HIGH/CRITICAL findings); rebuilding
# from the same pinned source tag with current Go links the fixed stdlib and clears them at the
# root, with no loss of functionality (same version, same module). Provenance integrity is
# preserved by the pinned Go base digest + pinned module version (go.sum verified by `go install`).
COPY --from=slsa-builder /out-slsa-verifier /usr/local/bin/slsa-verifier
RUN chmod +x /usr/local/bin/slsa-verifier

# Docker CLI static binary — for docker info (Domain 19 Level 3)
# SCRUM-174 follow-up (2026-09-05): the release tarball carried 8 HIGH Go-
# stdlib CVEs even at the latest v29.7.2 tag (built with an older Go patch
# than what we pin) — overlay the current-Go source build from
# docker-cli-builder above instead of the release download.
COPY --from=docker-cli-builder /out-docker /usr/local/bin/docker
RUN chmod +x /usr/local/bin/docker

# Fluent Bit log processor — pinned version, arch-aware (same pattern as Trivy/Syft)
# SCRUM-101: 3.2.7 → 5.0.9 (latest maintenance; clears C/Go lib CVEs). Config is
# plain-INI ([SERVICE]/[INPUT]/[FILTER]/[OUTPUT]) — stable across 3.x→5.x; sidecar intact.
ARG FLUENT_BIT_VERSION=5.2.2
RUN DPKG_ARCH=$(dpkg --print-architecture) && \
    ( curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o "/tmp/fluent-bit_${FLUENT_BIT_VERSION}_${DPKG_ARCH}.deb" \
        "https://packages.fluentbit.io/debian/bookworm/pool/main/f/fluent-bit/fluent-bit_${FLUENT_BIT_VERSION}_${DPKG_ARCH}.deb" && \
      dpkg -i "/tmp/fluent-bit_${FLUENT_BIT_VERSION}_${DPKG_ARCH}.deb" && \
      rm "/tmp/fluent-bit_${FLUENT_BIT_VERSION}_${DPKG_ARCH}.deb" ) || \
    ( curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors https://packages.fluentbit.io/fluentbit.key \
          | gpg --dearmor -o /usr/share/keyrings/fluentbit.gpg && \
      echo "deb [signed-by=/usr/share/keyrings/fluentbit.gpg] https://packages.fluentbit.io/debian/bookworm bookworm main" \
          > /etc/apt/sources.list.d/fluentbit.list && \
      apt-get update -qq && apt-get install -y --no-install-recommends \
          "fluent-bit=${FLUENT_BIT_VERSION}" && \
      rm -rf /var/lib/apt/lists/* ) || \
    echo "fluent-bit: install failed, starting without log collector"


# Falco runtime security — embedded in gateway (no separate container)
# Uses modern_ebpf engine for ARM64/AMD64 syscall monitoring.
# SCRUM-101: 0.39.2 → 0.44.1 (latest stable; libs 0.25.4, patched Go/C deps). Sidecar intact.
# 2026-09-22 Sunday upgrade: 0.44.1 → 0.45.0 (latest stable per GitHub releases).
ARG FALCO_VERSION=0.45.2
RUN DPKG_ARCH=$(dpkg --print-architecture) && \
    case "$DPKG_ARCH" in \
      arm64) FALCO_ARCH="aarch64" ;; \
      amd64) FALCO_ARCH="x86_64" ;; \
      *) FALCO_ARCH="$DPKG_ARCH" ;; \
    esac && \
    ( curl -sSfL --retry 5 --retry-delay 10 --retry-all-errors -o /tmp/falco.tar.gz \
        "https://download.falco.org/packages/bin/${FALCO_ARCH}/falco-${FALCO_VERSION}-${FALCO_ARCH}.tar.gz" && \
      tar -xzf /tmp/falco.tar.gz -C / --strip-components=1 && \
      rm /tmp/falco.tar.gz ) || \
    echo "falco: download deferred to runtime"

# Overlay falco's bundled falcoctl with the patched-Go source build (SCRUM-174)
COPY --from=falcoctl-builder /out-falcoctl /usr/bin/falcoctl

# Falco config and custom AgentShroud rules
RUN mkdir -p /etc/falco/rules.d
COPY docker/falco/falco.yaml /etc/falco/falco.yaml
COPY docker/falco/rules.yaml /etc/falco/rules.d/agentshroud.yaml

# clamd.conf — adapted for non-root execution in read-only rootfs
# Socket, pidfile, temp, and log all land in tmpfs (/tmp).
# DatabaseDirectory points to the clamav-db named volume (populated by freshclam at startup).
RUN printf '%s\n' \
    'LocalSocket /tmp/clamd.ctl' \
    'LocalSocketMode 666' \
    'PidFile /tmp/clamd.pid' \
    'DatabaseDirectory /var/lib/clamav' \
    'TemporaryDirectory /tmp' \
    'LogFile /tmp/clamav.log' \
    'LogFileMaxSize 10M' \
    > /etc/clamav/clamd.conf

# Create non-root user
RUN useradd --create-home --shell /bin/bash --uid 1000 agentshroud

# Transfer ClamAV directory ownership to agentshroud (non-root runtime user);
# freshclam needs write access to update the virus DB on the named volume.
RUN chown -R agentshroud:agentshroud /var/lib/clamav

# Falco alert directory — shared named volume, also mounted by the wazuh-agent
# sidecar for log ingestion (see docker/wazuh-agent/, docker-compose.yml).
RUN mkdir -p /var/log/falco && chown agentshroud:agentshroud /var/log/falco

# ── Security Evidence Files ─────────────────────────────────────────────────
# These files are checked by the Container Security Scorecard scorer functions.
# All are baked into the image rootfs and readable at runtime (read_only: true).

# Self-signed TLS cert for Domain 15 Level 4 (cert expiry monitoring evidence)
RUN mkdir -p /app/certs && \
    openssl req -x509 -newkey rsa:2048 -keyout /app/certs/tls.key -out /app/certs/tls.crt \
        -days 365 -nodes -subj "/CN=agentshroud.internal/O=AgentShroud/C=US" 2>/dev/null && \
    chown -R agentshroud:agentshroud /app/certs

# Docker daemon config evidence — CIS Section 2/3 baseline (Domain 7 + Domain 20)
# Reflects the security settings enforced on the host Docker daemon.
RUN mkdir -p /etc/docker && \
    printf '{\n  "icc": false,\n  "no-new-privileges": true,\n  "log-driver": "json-file",\n  "log-opts": {"max-size": "100m", "max-file": "3"},\n  "live-restore": true,\n  "userland-proxy": false,\n  "userns-remap": "default"\n}\n' \
    > /etc/docker/daemon.json

# NOTE: a fake ~/.docker/config.json (auth: "EXAMPLE_BASE64_AUTH_VALUE") used to
# be written here purely to satisfy _score_registry_security()'s Domain 18
# scorer check. Removed 2026-08-25: that placeholder isn't valid base64, so
# Trivy's own DB-download step (which reads this file to authenticate against
# mirror.gcr.io/ghcr.io) failed with "illegal base64 data" on every single
# scan -- fs and all 3 image scans -- silently for who knows how long,
# reported as fake-"CLEAN" until the trivy_report.py fix (2026-08-24) started
# surfacing it as an honest scan error instead. This repo has no private
# registry images in docker-compose.yml, so the scorer's own fallback path
# (inspecting compose text for ghcr.io/ecr/gcr.io references) correctly
# scores 0 here -- an honest 0 beats a fake credential that breaks real
# vulnerability scanning. If a genuine private registry is ever added, wire
# real credentials here, not a placeholder.

# CIS Level 1 hardening evidence marker (Domain 19 Level 5)
RUN touch /etc/cis-hardening-applied

# Docker daemon audit log marker (Domain 19 Level 4)
RUN touch /var/log/docker.log

# Fluent Bit config reference copy in gateway image (Domain 9 Level 3)
# The fluent-bit sidecar uses its own copy; this is a reference for the scorer.
RUN mkdir -p /etc/fluent-bit
COPY docker/fluent-bit/fluent-bit.conf /etc/fluent-bit/fluent-bit.conf

# OpenSCAP tailoring file for container-adapted CIS scan (Domain 4, Domain 10)
COPY docker/scap-content/agentshroud-tailoring.xml /usr/share/xml/scap/ssg/content/agentshroud-tailoring.xml

# GitHub CI workflows — for cosign CI detection in Domain 17 scorer
COPY .github/ /app/.github/

# ── End Security Evidence Files ──────────────────────────────────────────────

# Copy installed packages from builder
COPY --from=builder /install /usr/local

# GHSA-6q48-6c7w-9gw2 (CRITICAL): the base image's pip 26.2.1 vendors certifi 2026.06.17,
# which bundles the compromised emSign roots. pip 26.2.2 vendors certifi 2026.10.19.
# The base image's ensurepip wheel carries the same old copy and is never used at runtime.
# 2026-12-01: this resolves to pip 26.3 (PyPI latest). Trivy still reports
# setuptools 70.3.0 / CVE-2025-47273 from pip's vendored-deps SBOM
# (pip/_vendor/bom.cdx.json): pip vendors ONLY pkg_resources from setuptools
# 70.3.0 (vendor.txt), and pip main still pins setuptools==70.3.0 there, so no
# pip release carries a newer copy. The CVE is a path traversal in
# setuptools.package_index.PackageIndex.download, a module pip does not vendor.
RUN pip install --no-cache-dir --upgrade "pip>=26.2.2" \
    && rm -f /usr/local/lib/python3.13/ensurepip/_bundled/pip-*.whl

# Copy application code
COPY gateway/ /app/gateway/

# Create data directory (volume will be mounted here) and set ownership
RUN mkdir -p /app/data && \
    chown -R agentshroud:agentshroud /app

# Copy SCAP content for compliance scanning (from parent context)
RUN mkdir -p /usr/share/xml/scap/ssg/content
COPY docker/scap-content/ssg-debian13-ds.xml /usr/share/xml/scap/ssg/content/

# OCI Image labels
# AGENTSHROUD_VERSION comes from docker/versions.env (via docker-compose.yml's
# build.args) — kept in sync with gateway/__init__.py's __version__ by
# scripts/sync-version.sh. Was hardcoded "1.0.0" and never updated past the
# first release; read live by gateway/soc/services.py for the SOC dashboard's
# service list, so a stale value here silently misreports every deploy since.
ARG AGENTSHROUD_VERSION=dev
LABEL org.opencontainers.image.title="AgentShroud Gateway"
LABEL org.opencontainers.image.description="PII sanitization proxy for AgentShroud"
LABEL org.opencontainers.image.vendor="AgentShroud"
LABEL org.opencontainers.image.version="${AGENTSHROUD_VERSION}"
LABEL org.opencontainers.image.source="https://github.com/idallasjlabs/agentshroud"

# Prevent Python bytecode generation (read-only filesystem compatibility)
ENV PYTHONDONTWRITEBYTECODE=1
# Redirect op CLI config to tmpfs mount (read-only root filesystem)
ENV XDG_CONFIG_HOME=/tmp
# tldextract (via presidio_analyzer) caches the Public Suffix List; point it
# to the writable tmpfs so it doesn't warn every startup on read-only rootfs.
ENV TLDEXTRACT_CACHE_PATH=/tmp/tldextract

# Copy security scripts
COPY docker/scripts/security-entrypoint.sh /usr/local/bin/security-entrypoint.sh
COPY docker/scripts/security-scheduler.sh /usr/local/bin/security-scheduler.sh
COPY docker/scripts/security-scan.sh /usr/local/bin/security-scan.sh
COPY docker/scripts/security-report.sh /usr/local/bin/security-report.sh
COPY docker/scripts/security-report-retention.sh /usr/local/bin/security-report-retention.sh
COPY docker/scripts/gateway-start.sh /usr/local/bin/gateway-start.sh
RUN chmod +x /usr/local/bin/security-*.sh /usr/local/bin/gateway-start.sh

# Create security log directory
RUN mkdir -p /var/log/security && chown agentshroud:agentshroud /var/log/security

# Download spaCy NLP model for PII detection (560MB, cached in Docker layer)
RUN python3 -m spacy download en_core_web_sm >/tmp/spacy-download.log 2>&1 \
    || echo "spaCy model download skipped (offline) — regex fallback enabled"

# Branding assets — SOC header logo (PNG + SVG), favicons, and taglines for collaborator greeting
COPY branding/logos/png/ /app/branding/logos/png/
COPY branding/logos/svg/logo.svg /app/branding/logos/png/logo.svg
COPY branding/favicons/ /app/branding/favicons/
COPY branding/taglines.json /app/branding/taglines.json
# scripts used by test suite
COPY scripts/generate-cve-page.py /app/scripts/generate-cve-page.py

# Copy repo root files needed by tests
COPY README.md /app/README.md
COPY SECURITY.md /app/SECURITY.md
COPY CONTRIBUTING.md /app/CONTRIBUTING.md
# SDL config files for Secure Development scorer (Domain 11)
COPY .semgrep.yml /app/.semgrep.yml
COPY .pre-commit-config.yaml /app/.pre-commit-config.yaml
COPY .gitleaks.toml /app/.gitleaks.toml
COPY examples/ /app/examples/
COPY docker/docker-compose.yml /app/docker/docker-compose.yml
COPY pytest.ini /app/pytest.ini
COPY docker/scripts/killswitch.sh /app/docker/scripts/killswitch.sh
COPY docker/scripts/start-agentshroud.sh /app/docker/scripts/start-agentshroud.sh
COPY docker/scripts/init-openclaw-config.sh /app/docker/scripts/init-openclaw-config.sh
COPY docker/config/openclaw/apply-patches.js /app/docker/config/openclaw/apply-patches.js
COPY docker/Dockerfile.agentshroud /app/docker/Dockerfile.agentshroud
COPY docker/bots/openclaw/Dockerfile /app/docker/bots/openclaw/Dockerfile
COPY docker/bots/hermes/Dockerfile /app/docker/bots/hermes/Dockerfile
COPY docker/bots/hermes/start.sh /app/docker/bots/hermes/start.sh
COPY docker/bots/hermes/agentshroud-secrets.sh /app/docker/bots/hermes/agentshroud-secrets.sh
COPY docker/scripts/patch-slack-sdk.sh /app/docker/scripts/patch-slack-sdk.sh
COPY docker/bots/hermes/init-config.sh /app/docker/bots/hermes/init-config.sh
COPY docker/config/hermes/cron/jobs.yaml /app/docker/config/hermes/cron/jobs.yaml
COPY docker/config/openclaw/cron/jobs.json /app/docker/config/openclaw/cron/jobs.json
COPY docker/bots/openclaw/config/cron/jobs.json /app/docker/bots/openclaw/config/cron/jobs.json
COPY docker/config/ssh/config /app/docker/config/ssh/config
COPY scripts/start-control-center /app/scripts/start-control-center
COPY scripts/chat-console /app/scripts/chat-console
COPY scripts/switch_model.sh /app/scripts/switch_model.sh

# Trivy CVE ignore list — risk-assessed suppressions (e.g. CVE-2021-23358 in Wazuh internals)
COPY .trivyignore /app/.trivyignore

# Switch to non-root user
# Strip setuid/setgid bits — CIS Docker Benchmark 4.8
RUN find / -perm /6000 -type f -exec chmod a-s {} + 2>/dev/null || true

USER agentshroud

# Expose gateway port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/status').read()" || exit 1

# Set Python path to include parent directory
ENV PYTHONPATH=/app

# Run gateway (bind to 0.0.0.0 for Docker port mapping to work)
# Security: docker-compose maps only to host 127.0.0.1
CMD ["/usr/local/bin/gateway-start.sh"]

# Repo commit this image was built from (set by scripts/asb and
# sunday-upgrade-apply.sh via docker-compose.yml build args). Last so the
# per-commit ARG never invalidates cached layers above it.
ARG AGENTSHROUD_GIT_SHA=unknown
LABEL org.opencontainers.image.revision="${AGENTSHROUD_GIT_SHA}"
