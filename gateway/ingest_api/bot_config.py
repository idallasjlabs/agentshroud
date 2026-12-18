# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
from __future__ import annotations

# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""BotConfig — per-bot protocol and container specification.

Defines the minimal contract any bot must implement to be encapsulated by
AgentShroud. Gateway code resolves all bot-specific values (hostnames,
ports, workspace paths, etc.) from this config rather than from hardcoded
OpenClaw-specific constants.
"""

import re
from typing import Optional

from pydantic import BaseModel, Field, field_validator

# Docker secret names only: no paths, so a config value can never point the
# router at an arbitrary file.
_SECRET_NAME_RE = re.compile(r"^[a-z0-9][a-z0-9_]{0,63}$")


class BotConfig(BaseModel):
    """Declaration for a single bot encapsulated by AgentShroud.

    Required bot HTTP endpoints (must be implemented by every encapsulated bot):
      GET  {health_path}   — liveness probe; must return 200 {"status": "ok"}
      POST {chat_path}     — receive forwarded messages from the gateway
      POST {webhook_path}  — receive sanitized Telegram/channel webhooks

    Required env vars set by AgentShroud on the bot container:
      ANTHROPIC_BASE_URL          — LLM proxy (http://gateway:8080)
      HTTP_PROXY / HTTPS_PROXY    — egress proxy (http://gateway:8181)
      AGENTSHROUD_GATEWAY_PASSWORD — gateway auth token
      AGENTSHROUD_BOT_ID          — this bot's unique identifier
      AGENTSHROUD_WORKSPACE       — workspace directory inside the container
    """

    id: str = Field(..., description="Unique bot identifier, e.g. 'openclaw'")
    name: str = Field(..., description="Human-readable name, e.g. 'OpenClaw'")
    runtime: str = Field(default="node", description="Container runtime: node, python")
    hostname: str = Field(..., description="Docker service hostname on the isolated network")
    port: int = Field(..., description="Bot HTTP port inside the container")
    health_path: str = Field(default="/health", description="Health check endpoint path")
    chat_path: str = Field(default="/chat", description="Chat forwarding endpoint path")
    webhook_path: str = Field(default="/webhook", description="Webhook forwarding endpoint path")
    workspace_path: str = Field(..., description="Workspace directory inside the container")
    config_dir: str = Field(..., description="Bot config directory inside the container")
    dockerfile: str = Field(default="", description="Relative path to the bot Dockerfile")
    env_prefix: str = Field(
        default="", description="Env var prefix for bot-specific vars, e.g. 'OPENCLAW_'"
    )
    egress_domains: list[str] = Field(
        default_factory=list,
        description="Additional egress domains this bot requires beyond the global allowlist",
    )
    image: str = Field(
        default="",
        description="Full Docker image tag, e.g. 'agentshroud/hermes:latest'. Used by web/api.py rollback flows.",
    )
    telegram_token_secret: str = Field(
        default="",
        description="Docker secret name holding this bot's Telegram bot token, e.g. 'telegram_bot_token_hermes'. "
        "When empty, falls back to the legacy 'telegram_bot_token' secret (OpenClaw default).",
    )
    default: bool = Field(default=False, description="Whether this is the default bot for routing")
    image: str = Field(
        default="",
        description="Docker image name:tag used by this bot, e.g. 'agentshroud-openclaw:latest'",
    )
    container_name: str = Field(
        default="",
        description="Actual `docker-compose.yml` container_name: for this bot. Empty (default) "
        "derives 'agentshroud-{id}'. Set explicitly when the real container name diverges from "
        "that convention (e.g. hermes's container is 'agentshroud-hermes-v2', not "
        "'agentshroud-hermes', after the 2026-07-18 rename).",
    )

    api_key_secret: Optional[str] = Field(
        default=None,
        description="Docker secret (under /run/secrets) holding the bearer token the gateway "
        "sends on chat_path. Default: '<id>_api_key'. OpenClaw's chat API uses its gateway "
        "token, so its config sets 'gateway_password'.",
    )
    chat_model: Optional[str] = Field(
        default=None,
        description="'model' value for OpenAI-compatible chat_path payloads. OpenClaw treats it "
        "as an agent target ('openclaw/<agentId>', e.g. 'openclaw/main'). Default: GATEWAY_CHAT_MODEL.",
    )

    @field_validator("api_key_secret")
    @classmethod
    def _secret_name_only(cls, v: Optional[str]) -> Optional[str]:
        if v is not None and not _SECRET_NAME_RE.match(v):
            raise ValueError(f"api_key_secret must be a Docker secret name, got {v!r}")
        return v

    @property
    def base_url(self) -> str:
        """Compute the bot's internal base URL from hostname and port."""
        return f"http://{self.hostname}:{self.port}"

    @property
    def resolved_container_name(self) -> str:
        """The real docker container name for this bot — see container_name field."""
        return self.container_name or f"agentshroud-{self.id}"
