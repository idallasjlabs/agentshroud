#!/bin/bash
# Backup AgentShroud bot memory from the running OpenClaw container.
# Runs every 4 hours via launchd (com.agentshroud.memory-backup).
#
# Keeps (SCRUM-848):
#   - the newest MAX_BACKUPS 4-hourly archives in MEMORY_BACKUP_DIR
#   - one daily archive per day for DAILY_KEEP days in MEMORY_BACKUP_DIR/daily
#   - the same dailies off the working disk in MEMORY_BACKUP_OFFSITE (NAS)
# Each run logs what the archive holds (entries, uncompressed bytes, and the
# biggest top-level items), so a size change can be explained from the log.
#
# Exit codes: 0 archive written and the daily is off the disk (or the
# container is not running: SKIP), 1 the archive failed, 3 the archive and
# local daily were written but the off-disk copy failed (OFFSITE FAILED).
set -euo pipefail

CONTAINER="${MEMORY_BACKUP_CONTAINER:-agentshroud-openclaw}"
BACKUP_DIR="${MEMORY_BACKUP_DIR:-/Users/ijefferson.admin/Development/agentshroud/memory-backups}"
OFFSITE_DIR="${MEMORY_BACKUP_OFFSITE:-/Volumes/Backups/container-backups/agentshroud-memory}"
MAX_BACKUPS="${MEMORY_BACKUP_KEEP:-6}"
DAILY_KEEP="${MEMORY_BACKUP_DAILY_KEEP:-14}"
TODAY="${MEMORY_BACKUP_TODAY:-$(date +%Y%m%d)}"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_FILE="$BACKUP_DIR/memory-$TIMESTAMP.tar.gz"
DAILY_DIR="$BACKUP_DIR/daily"
DAILY_FILE="$DAILY_DIR/memory-$TODAY.tar.gz"

mkdir -p "$BACKUP_DIR" "$DAILY_DIR"

if [ "$(docker inspect "$CONTAINER" --format '{{.State.Running}}' 2>/dev/null || true)" != true ]; then
  echo "[$(date)] SKIP: $CONTAINER not running" >&2
  exit 0
fi

TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/agentshroud-memory.XXXXXX")"
trap 'rm -rf "$TMP_DIR"' EXIT

# Workspace (MEMORY.md, USER.md, TOOLS.md, HEARTBEAT.md, memory/ daily logs)
docker cp "$CONTAINER:/home/node/.openclaw/workspace/." "$TMP_DIR/"
# The collaborator workspace when it exists
docker cp "$CONTAINER:/home/node/.openclaw/workspace-collaborator" "$TMP_DIR/workspace-collaborator" 2>/dev/null || true

# What this archive holds: entry count, uncompressed bytes, biggest top-level
# items in KiB. Archive sizes flip between ~1.1 MB and ~2.0 MB; this line is
# what tells the two apart.
ENTRIES="$(find "$TMP_DIR" | wc -l | tr -d ' ')"
BYTES="$(find "$TMP_DIR" -type f -exec cat {} + 2>/dev/null | wc -c | tr -d ' ')"
TOP="$(cd "$TMP_DIR" && shopt -s nullglob dotglob && { du -sk -- * 2>/dev/null || true; } | sort -rn | head -6 | awk '{printf "%s%s:%sK", (NR>1?",":""), $2, $1}')"

tar czf "$BACKUP_FILE" -C "$TMP_DIR" .
tar tzf "$BACKUP_FILE" >/dev/null || { echo "[$(date)] FAILED: $BACKUP_FILE does not read back" >&2; rm -f "$BACKUP_FILE"; exit 1; }

# Rotate the 4-hourly archives
ls -1t "$BACKUP_DIR"/memory-*.tar.gz 2>/dev/null | tail -n +$((MAX_BACKUPS + 1)) | while IFS= read -r f; do rm -f -- "$f"; done

# First archive of the day becomes the daily; keep DAILY_KEEP of them
[ -f "$DAILY_FILE" ] || cp -p "$BACKUP_FILE" "$DAILY_FILE"
ls -1 "$DAILY_DIR"/memory-*.tar.gz 2>/dev/null | sort -r | tail -n +$((DAILY_KEEP + 1)) | while IFS= read -r f; do rm -f -- "$f"; done

echo "[$(date)] Backup OK: $BACKUP_FILE ($(du -h "$BACKUP_FILE" | cut -f1)) entries=$ENTRIES bytes=$BYTES top=$TOP"

# Off the working disk: copy the daily to the NAS and keep DAILY_KEEP there.
# Only the parent must already exist (a mounted share), so an unmounted NAS
# fails loudly instead of filling a stray local folder under /Volumes.
# Each step logs its own name and error text (SCRUM-862): "folder missing",
# "permission denied" and a macOS privacy refusal ("Operation not permitted")
# must not read the same in the log.
OFFSITE_NAME="$(basename "$DAILY_FILE")"
offsite_failed() {
  echo "[$(date)] OFFSITE FAILED at $1: $DAILY_FILE did not reach $OFFSITE_DIR: ${2:-no error text}; the only copies are on the working disk" >&2
  exit 3
}
OFFSITE_PARENT="$(dirname "$OFFSITE_DIR")"
if [ ! -d "$OFFSITE_PARENT" ]; then
  offsite_failed "parent check" "$OFFSITE_PARENT is not a reachable directory (is the NAS share mounted?): $(ls -ld "$OFFSITE_PARENT" 2>&1 | tr '\n' ' ')"
fi
err="$(mkdir -p "$OFFSITE_DIR" 2>&1)" || offsite_failed "mkdir" "$err"
if [ ! -f "$OFFSITE_DIR/$OFFSITE_NAME" ]; then
  err="$(cp "$DAILY_FILE" "$OFFSITE_DIR/" 2>&1)" || offsite_failed "cp" "$err"
fi
cmp -s "$DAILY_FILE" "$OFFSITE_DIR/$OFFSITE_NAME" \
  || offsite_failed "verify" "$OFFSITE_DIR/$OFFSITE_NAME differs from $DAILY_FILE or cannot be read"
ls -1 "$OFFSITE_DIR"/memory-*.tar.gz 2>/dev/null | sort -r | tail -n +$((DAILY_KEEP + 1)) | while IFS= read -r f; do rm -f -- "$f"; done
echo "[$(date)] Offsite OK: $OFFSITE_DIR/$OFFSITE_NAME ($(ls -1 "$OFFSITE_DIR"/memory-*.tar.gz | wc -l | tr -d ' ') dailies)"
