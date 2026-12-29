# Backup & Restore Runbook — AgentShroud

> Last updated: 2026-12-28

## What to Back Up

| Data | Location | Frequency | Priority |
|------|----------|-----------|----------|
| Audit ledger | `data/audit_ledger.jsonl` | Daily | **Critical** |
| Configuration | `docker-compose.yml`, `.env` | On change | High |
| Source code | GitHub repo | Every push | High (already in git) |
| Secrets | 1Password | On rotation | **Critical** (managed by 1Password) |
| Database (if any) | `data/*.db` | Daily | High |
| OpenClaw bot memory (workspace) | `memory-backups/` (prod) | Every 4 hours, automated | High |

## Backup Procedure

### Daily Automated Backup

Add to crontab (`crontab -e`):

```cron
# Daily backup at 02:00 UTC (create scripts/backup.sh from the manual procedure below)
0 2 * * * /home/agentshroud-bot/Development/agentshroud/scripts/backup.sh
```

### Bot memory (automated, prod)

`scripts/backup-bot-memory.sh` archives the OpenClaw workspace (MEMORY.md,
USER.md, TOOLS.md, HEARTBEAT.md, `memory/` daily logs, and the collaborator
workspace) from the running `agentshroud-openclaw` container.

- **Schedule:** launchd job `com.agentshroud.memory-backup` at 00, 04, 08, 12,
  16 and 20 h (`scripts/launchd/com.agentshroud.memory-backup.plist`, installed
  by `scripts/launchd/install.sh`). It runs by the wall clock, so a login
  reload or sleep does not skip a run (SCRUM-854).
- **Keeps (SCRUM-848):** the newest 6 four-hourly archives in
  `memory-backups/`, one daily for 14 days in `memory-backups/daily/`, and the
  same dailies on the NAS at `/Volumes/Backups/container-backups/agentshroud-memory`.
- **Log:** `memory-backups/backup.log`, one `Backup OK` line per run.
- **Exit codes:** 0 written (or `SKIP` when the container is not running),
  1 archive failed, 3 archive written but the NAS copy failed (`OFFSITE FAILED`).

### Manual Backup

```bash
cd ~/Development/agentshroud

# Create timestamped backup
BACKUP_DIR="backups/$(date +%Y-%m-%d)"
mkdir -p "$BACKUP_DIR"

# Audit ledger
cp data/audit_ledger.jsonl "$BACKUP_DIR/"

# Config files (no secrets!)
cp docker-compose.yml "$BACKUP_DIR/"

# Database files
cp data/*.db "$BACKUP_DIR/" 2>/dev/null || true

# Compress
tar -czf "backups/agentshroud-$(date +%Y-%m-%d).tar.gz" "$BACKUP_DIR"
rm -rf "$BACKUP_DIR"

echo "Backup saved to backups/agentshroud-$(date +%Y-%m-%d).tar.gz"
```

### Off-Site Backup

```bash
# Copy to another Tailscale device
scp backups/agentshroud-$(date +%Y-%m-%d).tar.gz \
    user@other-device.tail240ea8.ts.net:/backups/agentshroud/
```

---

## Restore Procedure

### Restore from Backup

```bash
cd ~/Development/agentshroud

# Stop services
docker compose down

# Extract backup
tar -xzf backups/agentshroud-YYYY-MM-DD.tar.gz

# Restore data
cp YYYY-MM-DD/audit_ledger.jsonl data/
cp YYYY-MM-DD/*.db data/ 2>/dev/null || true

# Restart services
docker compose up -d

# Verify
curl -s http://localhost:8080/health
```

### Disaster Recovery (Full Rebuild)

If the Pi is completely lost:

1. **New Pi setup:** Follow [Raspberry Pi Setup Guide](../operations/raspberry-pi.md)

2. **Restore code:**
   ```bash
   git clone https://github.com/idallasjlabs/agentshroud.git ~/Development/agentshroud
   ```

3. **Restore conda env:**
   ```bash
   conda create -n agentshroud python=3.13
   conda activate agentshroud
   pip install -r requirements.txt
   ```

4. **Restore secrets from 1Password:**
   ```bash
   # Re-create Docker Secrets from 1Password
   op item get "AgentShroud Bot" --fields "telegram_token" | docker secret create telegram_token -
   # ... repeat for other secrets
   ```

5. **Restore data from backup:**
   ```bash
   scp user@backup-host:/backups/agentshroud/latest.tar.gz /tmp/
   tar -xzf /tmp/latest.tar.gz -C data/
   ```

6. **Start services:**
   ```bash
   docker compose up -d
   sudo ./scripts/tailscale-serve.sh start
   ```

7. **Verify everything:**
   ```bash
   ./scripts/tailscale-check.sh
   curl http://localhost:8080/health
   ~/miniforge3/envs/agentshroud/bin/python -m pytest gateway/tests/ -v
   ```

---

## Backup Retention

| Type | Retention | Storage |
|------|-----------|---------|
| Daily backups | 7 days | Local `backups/` |
| Weekly backups | 4 weeks | Off-site |
| Monthly backups | 6 months | Off-site |
| Bot memory, 4-hourly | newest 6 | Local `memory-backups/` |
| Bot memory, daily | 14 days | Local `memory-backups/daily/` and NAS |

Clean up old backups:
```bash
# Remove local backups older than 7 days
find backups/ -name "*.tar.gz" -mtime +7 -delete
```
