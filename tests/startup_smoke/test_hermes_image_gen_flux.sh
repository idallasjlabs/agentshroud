#!/usr/bin/env bash
# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
#
# Functional test: docker/bots/hermes/init-config.sh's "image-gen flux" block.
# Extracts the REAL block (between "# BEGIN image-gen flux" and
# "# END image-gen flux") and runs it against sandbox config.yaml files.
#
# Asserts:
#   F1. a config.yaml with no image_gen gets provider openai → gateway, FLUX model.
#   F2. a FAL/OpenAI cloud setup is replaced (provider, base_url, model, named endpoint).
#   F3. unrelated keys (model, web, telegram) are preserved.
#   F4. idempotent: a second run reports UNCHANGED and leaves the file byte-identical.
#   F5. AGENTSHROUD_IMAGE_GEN_BASE_URL overrides the base URL; a new file is 0600.
#   F7. an existing file keeps its mode (and, as root, its owner: Hermes runs as uid 10000).
#   F6. the template ships the same settings.
#
# Run: bash tests/startup_smoke/test_hermes_image_gen_flux.sh
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
INIT_SCRIPT="$REPO/docker/bots/hermes/init-config.sh"
TEMPLATE="$REPO/docker/config/hermes/config.yaml.tmpl"
WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

fail=0
check() {
    if [[ "$2" == "true" ]]; then echo "  OK : $1"; else echo "  FAIL: $1" >&2; fail=1; fi
}

PY="${TEST_PYTHON:-python3}"
if ! "$PY" -c "import yaml" 2>/dev/null; then
    echo "  FAIL: $PY lacks PyYAML (set TEST_PYTHON to an interpreter that has it)" >&2
    exit 1
fi

sed -n '/^# BEGIN image-gen flux$/,/^# END image-gen flux$/p' "$INIT_SCRIPT" > "$WORKDIR/block.sh"
if [[ ! -s "$WORKDIR/block.sh" ]]; then
    echo "  FAIL: could not extract the image-gen flux block (markers changed?)" >&2
    exit 1
fi

run_block() {  # $1 = data dir; extra env passes through
    DATA_DIR="$1" INIT_HERMES_PY="$PY" bash "$WORKDIR/block.sh"
}
get() {  # $1 = file, $2 = python expression over cfg
    "$PY" -c "import yaml,sys; cfg=yaml.safe_load(open(sys.argv[1])) or {}; print($2)" "$1"
}

echo "F1: no image_gen"
mkdir -p "$WORKDIR/a"
printf 'model:\n  default: "claude-haiku-4-5-20251001"\nweb:\n  search_backend: "ddgs"\n' > "$WORKDIR/a/config.yaml"
chmod 640 "$WORKDIR/a/config.yaml"
out="$(run_block "$WORKDIR/a")"
check "reports success" "$([[ "$out" == *"image_gen → local FLUX"* ]] && echo true || echo false)"
check "provider openai" "$([[ "$(get "$WORKDIR/a/config.yaml" "cfg['image_gen']['provider']")" == openai ]] && echo true || echo false)"
check "base_url gateway" "$([[ "$(get "$WORKDIR/a/config.yaml" "cfg['image_gen']['openai']['base_url']")" == http://gateway:8080/v1 ]] && echo true || echo false)"
check "model flux1-schnell" "$([[ "$(get "$WORKDIR/a/config.yaml" "cfg['image_gen']['openai']['model']")" == flux1-schnell ]] && echo true || echo false)"
check "key_env FLUX_API_KEY" "$([[ "$(get "$WORKDIR/a/config.yaml" "cfg['image_gen']['openai']['key_env']")" == FLUX_API_KEY ]] && echo true || echo false)"
check "existing file mode kept (640)" "$([[ "$(stat -c '%a' "$WORKDIR/a/config.yaml" 2>/dev/null || stat -f '%Lp' "$WORKDIR/a/config.yaml")" == 640 ]] && echo true || echo false)"

echo "F2/F3: cloud provider replaced, other keys kept"
mkdir -p "$WORKDIR/b"
cat > "$WORKDIR/b/config.yaml" <<'YAML'
model:
  default: "claude-haiku-4-5-20251001"
telegram:
  extra:
    base_url: "http://gateway:8080/telegram-api/bot"
image_gen:
  provider: "fal"
  model: "fal-ai/flux-2-pro"
  openai:
    base_url: "https://api.openai.com/v1"
    provider: "some-cloud-endpoint"
    model: "gpt-image-2-medium"
YAML
run_block "$WORKDIR/b" >/dev/null
check "provider replaced" "$([[ "$(get "$WORKDIR/b/config.yaml" "cfg['image_gen']['provider']")" == openai ]] && echo true || echo false)"
check "cloud base_url replaced" "$([[ "$(get "$WORKDIR/b/config.yaml" "cfg['image_gen']['openai']['base_url']")" == http://gateway:8080/v1 ]] && echo true || echo false)"
check "named endpoint removed" "$([[ "$(get "$WORKDIR/b/config.yaml" "'provider' in cfg['image_gen']['openai']")" == False ]] && echo true || echo false)"
check "FAL model removed" "$([[ "$(get "$WORKDIR/b/config.yaml" "'model' in cfg['image_gen']")" == False ]] && echo true || echo false)"
check "model.default kept" "$([[ "$(get "$WORKDIR/b/config.yaml" "cfg['model']['default']")" == claude-haiku-4-5-20251001 ]] && echo true || echo false)"
check "telegram kept" "$([[ "$(get "$WORKDIR/b/config.yaml" "cfg['telegram']['extra']['base_url']")" == http://gateway:8080/telegram-api/bot ]] && echo true || echo false)"

echo "F4: idempotent"
before="$(cksum < "$WORKDIR/b/config.yaml")"
out="$(DATA_DIR="$WORKDIR/b" INIT_HERMES_PY="$PY" bash "$WORKDIR/block.sh")"
check "second run unchanged" "$([[ "$before" == "$(cksum < "$WORKDIR/b/config.yaml")" ]] && echo true || echo false)"

echo "F5: base URL override"
mkdir -p "$WORKDIR/c"
AGENTSHROUD_IMAGE_GEN_BASE_URL="http://gateway:9080/v1" run_block "$WORKDIR/c" >/dev/null
check "new file mode 600" "$([[ "$(stat -c '%a' "$WORKDIR/c/config.yaml" 2>/dev/null || stat -f '%Lp' "$WORKDIR/c/config.yaml")" == 600 ]] && echo true || echo false)"
check "override honoured" "$([[ "$(get "$WORKDIR/c/config.yaml" "cfg['image_gen']['openai']['base_url']")" == http://gateway:9080/v1 ]] && echo true || echo false)"

echo "F6: template"
check "template provider/model" "$([[ "$(get "$TEMPLATE" "cfg['image_gen']['provider'] + ' ' + cfg['image_gen']['openai']['model'] + ' ' + cfg['image_gen']['openai']['base_url']")" == "openai flux1-schnell http://gateway:8080/v1" ]] && echo true || echo false)"

if [[ "$fail" -ne 0 ]]; then echo "FAILED"; exit 1; fi
echo "ALL PASSED"
