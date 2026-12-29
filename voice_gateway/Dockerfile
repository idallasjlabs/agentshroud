# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud Voice Gateway — STT + TTS bridge for ESP32-S3-BOX-3
# Base image pinned to SHA256 digest for supply-chain integrity (SCRUM-100).
# Update with: docker pull python:3.12-slim && docker inspect --format='{{index .RepoDigests 0}}' python:3.12-slim
# SCRUM-101: digest refreshed 2026-07-14 to latest patched python:3.12-slim.
# 2026-09-22 Sunday upgrade: digest refreshed again (same tag, same Debian
# release — no re-litigation of the 2026-09-06 bookworm/trixie decision above).
#
# 2026-09-06 (Sunday upgrade): TRIED rebasing to python:3.12-slim-bookworm to
# dodge trixie's 235 unfixed HIGH/CRITICAL ffmpeg/libav*/perl-base CVEs —
# REVERTED. Trivy showed bookworm is actually worse right now: 262
# HIGH/CRITICAL (11 CRITICAL vs trixie's 7), including 3 libmbedcrypto7 CVEs
# marked `end_of_life` (bookworm's bundled mbedtls is past upstream support
# entirely, so those will never be fixed on this Debian release). Trixie's
# equivalent findings are merely `affected`/`fix_deferred` — still eligible
# for a future fix. Do not re-attempt this swap without re-scanning both
# bases fresh; the right fix is probably not a Debian-release swap at all
# (see reports/upgrade-2026-09-06.md for options considered).
#
# 2026-09-24 Sunday upgrade: digest refreshed again (same tag, same Debian
# release — no re-litigation of the decision above).
# 2026-09-26 Sunday upgrade: digest refreshed again (same tag) — was
# 2f17fc04..., now f77ac9e4...
FROM python:3.12-slim@sha256:df5f432ededef71dda688441d1e57f631b2427541ac6cce5cf65da41745d3f76

LABEL maintainer="Isaiah Dallas Jefferson, Jr. <idallasj@gmail.com>"
LABEL org.agentshroud.component="voice-gateway"

# Non-root user (UID 1001) for least-privilege operation
RUN useradd -m -u 1001 -s /sbin/nologin vg

WORKDIR /app

# 2026-09-26 Sunday upgrade: python:3.12-slim's bundled pip/setuptools are
# vulnerable regardless of base-digest freshness (verified: the digest bump
# above still ships pip 25.0.1 / setuptools 78.1.0) — OSV: pip GHSA-4xh5-x5gv-
# qwph (fixed 25.3) + 5 more, setuptools GHSA-5rjg-fvgr-3xxf path traversal
# (fixed 78.1.1). Upgrade explicitly rather than waiting on upstream to
# rebuild the base image with a newer pip baked in.
RUN pip install --no-cache-dir --upgrade pip setuptools

# System deps: kokoro needs espeak-ng for phonemization; faster-whisper needs ffmpeg
RUN apt-get update -qq && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends \
        ffmpeg \
        libsndfile1 \
        espeak-ng \
        curl \
    && rm -rf /var/lib/apt/lists/*

COPY voice_gateway/requirements.lock .
# Dependencies come from the compiled, hash-pinned lock (SCRUM-845). It pins
# torch==<ver>+cpu from PyTorch's CPU index (--extra-index-url below), so the
# CUDA stack described next is never resolved; --require-hashes also covers the
# extra index, so a same-named package elsewhere cannot substitute. Regenerate:
#   uv pip compile voice_gateway/requirements.txt --universal --python-version 3.12 \
#     --generate-hashes --torch-backend cpu -o voice_gateway/requirements.lock
# NEVER add --emit-index-url (SCRUM-866): it writes "--index-url ..." into the
# lock, and pip treats an --index-url inside a requirements file as REPLACING
# its index list, so the --extra-index-url on the command line below is
# dropped, no +cpu wheel is visible, and the build fails with "No matching
# distribution found for torch==<ver>+cpu" (2026-12-29 promotion, rolled
# back). Both indexes are given on the command line instead, and CI's
# voice-lock-resolves job resolves this lock the same way on every PR.
# History: torch used to be installed FIRST from PyTorch's CPU index, before requirements.txt.
# kokoro declares a bare `torch` dependency, and on linux/aarch64 the default
# PyPI wheel drags in the CUDA stack even though this service runs CPU-only on
# Colima. Measured from the 2026-09-24 build log:
#     torch-2.14.0                   454.0 MB
#     nvidia_cusparselt_cu13         221.1 MB
#     nvidia_nccl_cu13               216.0 MB
#     nvidia_nvshmem_cu13             60.2 MB   (+ more cu13 wheels)
# That is roughly a gigabyte of GPU runtime downloaded onto a machine with no
# GPU. Pre-installing torch-2.14.0+cpu (which upstream publishes for
# manylinux_2_28_aarch64) satisfies kokoro's requirement, so the CUDA variant is
# never resolved. This attacks the retry loop's ROOT CAUSE rather than its
# symptom: the fewer bytes crossing the wire, the less often the TLS record
# layer failure below gets a chance to bite.
#
# --retries/--timeout: the multi-GB wheel downloads (torch chain) die on
# transient network faults from this host (PyPI read timeout + SSL record
# failure, two of three consecutive build failures on 2026-08-30); per-package
# retries let a blip cost seconds instead of the whole build.
#
# The surrounding loop retries the whole COMMAND, because pip's own --retries
# does not cover every fault: on 2026-09-24 the build died 225s in with
#   ssl.SSLError: [SSL] record layer failure (_ssl.c:2580)
# raised mid-stream, which aborts the pip process outright rather than being
# retried per package. That single blip failed the upgrade and triggered a
# rollback. Three attempts with backoff; if all three fail the build still
# fails loudly — a transient fault must not become a silent pass.
RUN set -e; \
    ok=0; \
    for attempt in 1 2 3; do \
        if pip install --no-cache-dir --retries 10 --timeout 60 --require-hashes \
               --index-url https://pypi.org/simple \
               --extra-index-url https://download.pytorch.org/whl/cpu -r requirements.lock; then \
            ok=1; break; \
        fi; \
        echo "[voice-gateway] pip install attempt ${attempt}/3 failed — retrying in $((attempt * 15))s"; \
        sleep $((attempt * 15)); \
    done; \
    if [ "$ok" != "1" ]; then \
        echo "[voice-gateway] pip install FAILED after 3 attempts — not a transient fault" >&2; \
        exit 1; \
    fi

# misaki[en] (kokoro's G2P) declares spacy-curated-transformers. Against spacy
# 3.8 / thinc 10 the resolver can only pick spacy-curated-transformers 0.3.1 ->
# curated-transformers 0.1.1, which runs `@torch.jit.script` at import; torch
# 2.16 removed torch.jit.script, so the kokoro preload below died and the
# 2026-12-20 Sunday upgrade rolled back. tts.py uses KPipeline(lang_code="a"),
# i.e. misaki with en_core_web_sm (trf=False), which never loads that stack.
# Remove it so torch can stay on latest, and fail the build if it is still there.
RUN pip uninstall -y spacy-curated-transformers curated-transformers curated-tokenizers && \
    python -c "import importlib.util, sys; sys.exit(0 if importlib.util.find_spec('curated_transformers') is None and importlib.util.find_spec('spacy_curated_transformers') is None else 1)"

# Pre-bake the Kokoro TTS model weights so runtime needs ZERO egress.
# voice-gateway runs on agentshroud-isolated; HF_HUB_OFFLINE=1 blocks all
# outbound at runtime.  We download here at build time while internet is available.
ENV HF_HOME=/opt/hf-cache
RUN python -c "from kokoro import KPipeline; pipe = KPipeline(lang_code='a'); pipe.load_voice('af_heart'); pipe.load_voice('af_bella')" && \
    chmod -R a+rX /opt/hf-cache

# Pre-bake the faster-whisper STT model so runtime needs ZERO egress.
# voice-gateway runs on agentshroud-isolated; all outbound is blocked by the
# gateway egress proxy (default-deny enforce mode, huggingface.co not allowlisted).
# Mirrors the Piper voice-model bake above — build time has full internet.
ARG WHISPER_MODEL_SIZE=small.en
ENV WHISPER_MODEL_DIR=/opt/whisper/${WHISPER_MODEL_SIZE}
RUN python -c "from faster_whisper import download_model; \
    download_model('${WHISPER_MODEL_SIZE}', output_dir='/opt/whisper/${WHISPER_MODEL_SIZE}')" && \
    chmod -R a+rX /opt/whisper
# Belt-and-suspenders: never reach out to HF at runtime even for metadata checks.
ENV HF_HUB_OFFLINE=1

COPY voice_gateway/ /app/voice_gateway/

ENV KOKORO_VOICE=af_heart
ENV KOKORO_SPEED=1.0
ENV VG_HOST=0.0.0.0
ENV VG_PORT=8765

USER vg
EXPOSE 8765

HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:8765/health || exit 1

CMD ["python", "-m", "voice_gateway"]

# Repo commit this image was built from (set by scripts/asb and
# sunday-upgrade-apply.sh via docker-compose.yml build args). Last so the
# per-commit ARG never invalidates cached layers above it.
ARG AGENTSHROUD_GIT_SHA=unknown
LABEL org.opencontainers.image.revision="${AGENTSHROUD_GIT_SHA}"
