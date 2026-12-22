# Project map: gaps, conflicts and surprises

Snapshot 2026-12-18, commit `ea94d602e8` (main). Facts are in `inventory.json`; this file lists what
could not be reached or confirmed and where the repo disagrees with itself. Rebuild with `./refresh`.

## Could not reach or confirm

| Item | Why | How to fix |
|------|-----|-----------|
| Dev stack (`agentshroud-bot` account) | Runs under another macOS account; its containers are not visible from the owner account's `docker ps`. Recorded as *Not reachable*. | Run `collect.py` from that account, or add a read-only `docker ps --format` export it writes. |
| Lab hosts (trillian, raspberrypi) | Only the compose override files were read; no login attempted. | Out of scope for a read-only pass. |
| `docker/.env.example` variable names | A local permission rule blocks reading any `.env*` file. Variable names were taken from `${VAR}` references in `docker/docker-compose.yml` instead. | Allow reading the example file, or keep the compose-derived list. |
| Live `agentshroud.yaml` | Gitignored in prod; only `agentshroud.yaml.example` was read. Bot ports and paths may differ live. | None needed unless the live file drifts. |
| Outside services (Anthropic, Telegram, GitHub, ...) | Not contacted (read-only rule). Shown as *Status unknown*. | — |
| Obsidian Local REST API | Host app; not probed. | — |
| ClamAV and OpenSCAP versions | Installed from Debian packages, no pin in the Dockerfile. | Pin, or record the version from the image's SBOM. |
| Local model server versions | Only the listening ports were checked (`lsof`). `mlx-lm` (:8234) was **not listening**. | — |
| Hermes and Telegram replay stores, edge store | File location inferred from code, not seen on disk. | — |
| PyYAML | `collect.py` needs it; the system `python3` lacks it, so `refresh` finds another Python that has it. | Add PyYAML to the dev shell (`flake.nix`). |
| Purpose lines not in the repo: "Related repositories" | The only declared link is the `lvgl_kawaii_face` submodule. SearXNG, LibreChat and Home Assistant containers on marvin belong to other projects and are shown only where AgentShroud calls them (SearXNG). | — |

## Docs that disagree with the code

1. **Version.** `CLAUDE.md` says *Current Version v1.6.0*; `docker/versions.env`, `gateway/pyproject.toml`, the live images and tag `v1.7.0` say **1.7.0**. `CHANGELOG.md`'s newest section is **1.6.0** (no 1.6.1 or 1.7.0 entry). `README.md` headlines **v1.3.0**.
2. **Number of security modules.** `CLAUDE.md` says 75 (lines 226, 395, 429); compose comments say 76; `gateway/security/` holds **94** module files.
3. **Python version.** `CLAUDE.md` says Python 3.9+; `gateway/pyproject.toml` requires >=3.10; images use 3.13 (voice gateway 3.12).
4. **Coverage.** `CLAUDE.md` gives the CI gate as 84% but its Definition of Done and section 4 require 94%; `gateway/pyproject.toml` says 85.
5. **How to start the gateway.** `CLAUDE.md` says `docker-compose -f docker-compose.secure.yml up`; production uses `docker/docker-compose.yml` through `scripts/asb`. The root `docker-compose.secure.yml` / `docker-compose.sidecar.yml` are not used by the live stack.
6. **ADR-004 "API keys never in agent container".** Compose mounts `anthropic_oauth_token`, `openai_api_key` and `google_api_key` into **OpenClaw**, and `anthropic_oauth_token`, `openai_api_key`, `github_pat` into **Hermes**.
7. **ADR-003 "two-network isolation".** Compose defines **six** networks (internal, isolated, dmz, edge-ingress, edge-egress, console).
8. **Terminal dashboard.** `CLAUDE.md` lists `dashboard/` as "Terminal control center (TUI + chat console)"; the folder holds only a README of components "to be implemented".
9. **Approval queue.** `gateway/approval_queue/queue.py` docstring says "In-memory queue"; `lifespan.py` wires a SQLite `ApprovalStore` (`agentshroud_approvals.db`).
10. **Shortcuts contract line numbers.** `shortcuts/README.md` cites `forward.py:326` for `POST /forward`; it is now at line 586.

## Problems and surprises

1. **Public root path.** Tailscale Funnel on marvin :443 publishes `/` and `/hermes` to the Hermes dashboard (via the gateway's `/hermes-dashboard` route) and `/voice`, `/health` to the voice gateway. The MCP edge is the only path *designed* to be public; check this is intended.
2. **Floating image tag in production.** Two `openclaw-mcp-github-*` containers run `ghcr.io/github/github-mcp-server:latest`, are not declared in compose, and so escape the version pins and the Sunday upgrade gates.
3. **Release workflow does not publish images.** `.github/workflows/release.yml` builds on a version tag but the registry push is commented out; production images are built locally on marvin by `scripts/asb`.
4. **Undeclared secret.** `OP_SERVICE_ACCOUNT_TOKEN_FILE=/run/secrets/1password_service_account` is set for OpenClaw and Hermes, but no `1password_service_account` entry exists under compose `secrets:`; the tracked placeholder `docker/1password_service_account` is empty.
5. **Version differences between environments.** Tailscale client 1.106.7 vs daemon 1.106.4 on marvin, edge-funnel container pinned to 1.106.6. Voice gateway image has no version tag (`agentshroud-voice-gateway`) while every other AgentShroud image is tagged 1.7.0.
6. **Duplicated agent role files.** The same 74 role files are copied into `.github/agents`, `.agents/agents`, `.cursor/agents`, `.omp/agents` and `.opencode/agents` (370 files).
7. **`.mcp.json` points at files not in the repo** (`.llm_settings/mcp-servers/...` wrappers).
8. **Dead or unused code.** `chatbot/` (Phase 3 MVP, not in compose), `dashboard/` (README only), root `docker-compose.secure.yml` and `docker-compose.sidecar.yml`.
9. **Two STUBs by design.** `gateway/inbound_edge/profiles.py:130` and `:141` (static bearer fallback, Slack/Teams bridge) refuse with a `STUB ... NOT PRODUCTION READY` comment, as the repo rules require.
10. **Prod checkout carries untracked reports.** `reports/` in the production checkout has ~30 untracked upgrade reports and sentinel files (seen in `git status`), so the "handoff" record lives partly outside git.

## Inventory lines that do not apply

- Databases are SQLite files inside the gateway data volume; there is no external database, queue or bucket.
- Cloud accounts: no AWS/GCP project is used by the stack; external services are API providers only.
