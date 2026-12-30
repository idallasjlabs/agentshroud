# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
from __future__ import annotations

# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Configuration loader for AgentShroud Gateway


Loads configuration from agentshroud.yaml and provides typed access via Pydantic models.
"""


import logging
import os
import secrets
from pathlib import Path
from typing import Optional
from urllib.parse import urlparse

import yaml
from pydantic import BaseModel, Field, field_validator

from ..security.group_config import TeamsConfig
from .bot_config import BotConfig
from .ssh_config import SSHConfig

logger = logging.getLogger("agentshroud.gateway.config")


class PIIConfig(BaseModel):
    """PII detection and redaction configuration"""

    engine: str = "presidio"
    entities: list[str] = Field(
        default_factory=lambda: ["US_SSN", "CREDIT_CARD", "PHONE_NUMBER", "EMAIL_ADDRESS"]
    )
    enabled: bool = True
    # 0.9 floor mandated by CLAUDE.md §7.8 — do not lower
    min_confidence: float = 0.9


class LedgerConfig(BaseModel):
    """Data ledger configuration"""

    backend: str = "sqlite"
    path: Path = Field(default=Path("./gateway/data/ledger.db"))
    retention_days: int = 90


class RouterConfig(BaseModel):
    """Multi-agent router configuration"""

    enabled: bool = True
    default_target: str = "general"
    # Computed from the default BotConfig in load_config(); localhost fallback for direct model construction.
    default_url: str = "http://localhost:18789"
    targets: dict[str, str] = Field(default_factory=dict)

    @field_validator("default_url")
    @classmethod
    def validate_default_url(cls, v: str) -> str:
        """Validate that default_url uses http/https and targets an internal Docker host.

        Accepts: localhost, IPv4 loopback, and single-label Docker service names (no dots).
        Rejects: external hostnames (containing dots) and non-http(s) schemes.
        """
        if not v.startswith(("http://", "https://")):
            raise ValueError("default_url must start with http:// or https://")

        parsed = urlparse(v)
        hostname = parsed.hostname or ""

        # Allow localhost, IPv4 loopback, or single-label Docker service names (no dots).
        # External hostnames (attacker.com, evil.example.org) always contain dots.
        if hostname not in ("localhost", "127.0.0.1") and "." in hostname:
            raise ValueError(
                f"default_url host must be localhost, 127.0.0.1, or a Docker service name "
                f"(single-label, no dots); got: {hostname}"
            )

        return v

    @field_validator("targets")
    @classmethod
    def validate_targets(cls, v: dict[str, str]) -> dict[str, str]:
        """Validate that each target URL uses http/https and targets an internal Docker host."""
        for name, url in v.items():
            if not url.startswith(("http://", "https://")):
                raise ValueError(f"Target '{name}' URL must start with http:// or https://")

            parsed = urlparse(url)
            hostname = parsed.hostname or ""
            if hostname not in ("localhost", "127.0.0.1") and "." in hostname:
                raise ValueError(
                    f"Target '{name}' URL host must be localhost, 127.0.0.1, or a Docker service name "
                    f"(single-label, no dots); got: {hostname}"
                )

        return v


class ApprovalQueueConfig(BaseModel):
    """Approval queue configuration"""

    enabled: bool = True
    actions: list[str] = Field(default_factory=list)
    timeout_seconds: int = 86400  # 24 hours
    db_path: str = ""  # Set dynamically in __init__ if empty


class ChannelsConfig(BaseModel):
    """Channel ownership configuration (P3: Telegram + email oversight, P5: iMessage)"""

    email_enabled: bool = True
    email_allowed_recipients: list[str] = Field(default_factory=list)
    email_rate_limit_per_hour: int = 10
    email_require_approval_for_new: bool = True
    telegram_enabled: bool = True
    imessage_enabled: bool = True
    imessage_allowed_recipients: list[str] = Field(default_factory=list)
    imessage_rate_limit_per_hour: int = 30
    imessage_require_approval_for_new: bool = True
    slack_enabled: bool = False
    slack_channel_id: str = ""  # Primary Slack channel for gateway-originated notifications


class SecurityModuleConfig(BaseModel):
    """Security module configuration"""

    mode: str = "enforce"  # enforce, monitor
    action: Optional[str] = None  # For PII: redact, block


class SecurityConfig(BaseModel):
    """Complete security configuration"""

    pii_sanitizer: SecurityModuleConfig = Field(
        default_factory=lambda: SecurityModuleConfig(action="redact")
    )
    prompt_guard: SecurityModuleConfig = Field(default_factory=SecurityModuleConfig)
    egress_filter: SecurityModuleConfig = Field(default_factory=SecurityModuleConfig)
    mcp_proxy: SecurityModuleConfig = Field(default_factory=SecurityModuleConfig)
    dns_filter: SecurityModuleConfig = Field(default_factory=SecurityModuleConfig)
    subagent_monitor: SecurityModuleConfig = Field(default_factory=SecurityModuleConfig)
    egress_monitor: SecurityModuleConfig = Field(default_factory=SecurityModuleConfig)
    killswitch: SecurityModuleConfig = Field(default_factory=SecurityModuleConfig)


def get_module_mode(config: "GatewayConfig", module_name: str) -> str:
    """Return module mode, respecting the global permissive override."""
    import os

    # Check for global override
    permissive = os.getenv("AGENTSHROUD_MODE", "enforce") == "monitor"
    if permissive:
        return "monitor"

    # Get module-specific config
    module_config = getattr(config.security, module_name, None)
    if module_config:
        return module_config.mode

    # Default to enforce
    return "enforce"


def check_monitor_mode_warnings(config: "GatewayConfig", logger):
    """Log warnings for any core modules running in monitor mode."""
    core_modules = [
        "pii_sanitizer",
        "prompt_guard",
        "egress_filter",
        "mcp_proxy",
        "dns_filter",
        "subagent_monitor",
        "egress_monitor",
        "killswitch",
    ]

    for module_name in core_modules:
        mode = get_module_mode(config, module_name)
        if mode == "monitor":
            logger.warning(
                f"SECURITY: Module {module_name} is in MONITOR mode. "
                f"Threats will be logged but NOT blocked. "
                f"Set mode: enforce or remove AGENTSHROUD_MODE=monitor for production."
            )


class ToolRiskPolicy(BaseModel):
    """Risk policy configuration for a tool tier"""

    require_approval: bool = False
    timeout_seconds: int = 86400  # 24 hours default
    timeout_action: str = "deny"  # deny or allow
    notify_channels: list[str] = Field(default_factory=lambda: ["websocket"])
    owner_bypass: bool = False


class ToolRiskConfig(BaseModel):
    """Tool risk tier configuration"""

    critical: ToolRiskPolicy = Field(
        default_factory=lambda: ToolRiskPolicy(
            require_approval=True,
            timeout_seconds=86400,
            timeout_action="deny",
            notify_channels=["websocket", "telegram_admin"],
            owner_bypass=False,
        )
    )

    high: ToolRiskPolicy = Field(
        default_factory=lambda: ToolRiskPolicy(
            require_approval=True,
            timeout_seconds=86400,
            timeout_action="deny",
            notify_channels=["websocket"],
            owner_bypass=True,
        )
    )

    medium: ToolRiskPolicy = Field(
        default_factory=lambda: ToolRiskPolicy(
            require_approval=False,
            timeout_seconds=86400,
            timeout_action="deny",
            notify_channels=["websocket"],
            owner_bypass=True,
        )
    )

    low: ToolRiskPolicy = Field(
        default_factory=lambda: ToolRiskPolicy(
            require_approval=False,
            timeout_seconds=86400,
            timeout_action="deny",
            notify_channels=["websocket"],
            owner_bypass=True,
        )
    )

    # Tool classifications
    tool_classifications: dict[str, str] = Field(
        default_factory=lambda: {
            # Critical: irreversible external impact
            "exec": "critical",
            "cron": "critical",
            "sessions_send": "critical",
            # High: sensitive resource access
            "nodes": "high",
            "browser": "high",
            "apply_patch": "high",
            "subagents": "high",
            # Medium: read potentially sensitive data
            "grep": "medium",
            "find": "medium",
            "sessions_list": "medium",
            "sessions_history": "medium",
            "session_status": "medium",
            # Low: safe read-only operations
            "ls": "low",
            "canvas": "low",
            "process": "low",
        }
    )

    # Global enforcement settings
    enforce_mode: bool = True
    monitor_only_mode: bool = False
    owner_user_id: str = ""  # Telegram user ID for owner bypass


class AuditExportConfig(BaseModel):
    """Configuration for compliance audit export functionality."""

    enabled: bool = True
    default_format: str = "json"
    cef_vendor: str = "AgentShroud"
    cef_product: str = "Gateway"
    cef_version: str = "0.7.0"
    include_hash_verification: bool = True
    db_path: str = ""  # Set dynamically if empty
    max_export_records: int = 10000

    def model_post_init(self, __context):
        if not self.db_path:
            import tempfile

            data_dir = Path(os.environ.get("AGENTSHROUD_DATA_DIR", tempfile.gettempdir()))
            data_dir.mkdir(parents=True, exist_ok=True)
            self.db_path = str(data_dir / "agentshroud_audit.db")


class GatewayConfig(BaseModel):
    """Complete gateway configuration"""

    bind: str = "127.0.0.1"
    port: int = 8080
    auth_method: str = "shared_secret"
    auth_token: str = ""
    # SCRUM-869: agent-scoped credential (Docker secret gateway_agent_token).
    # Empty = agent authentication disabled; there is no fallback to auth_token.
    agent_token: str = ""
    cors_origins: list[str] = Field(default_factory=list)
    ledger: LedgerConfig = Field(default_factory=LedgerConfig)
    router: RouterConfig = Field(default_factory=RouterConfig)
    pii: PIIConfig = Field(default_factory=PIIConfig)
    approval_queue: ApprovalQueueConfig = Field(default_factory=ApprovalQueueConfig)
    log_level: str = "INFO"
    channels: ChannelsConfig = Field(default_factory=ChannelsConfig)
    ssh: SSHConfig = Field(default_factory=SSHConfig)
    # Domains permitted through the HTTP CONNECT proxy (proxy.allowed_domains in YAML)
    proxy_allowed_domains: list[str] = Field(default_factory=list)
    # Raw mcp_proxy section from YAML — passed to MCPProxyConfig.from_dict() at startup
    mcp_proxy_data: dict = Field(default_factory=dict)
    # Raw mcp_policy section from YAML (SCRUM-84) — passed to
    # MCPPolicyConfig.from_dict() at startup for the MCP security policy engine.
    mcp_policy_data: dict = Field(default_factory=dict)
    # Security modules configuration
    security: SecurityConfig = Field(default_factory=SecurityConfig)
    # Tool result PII configuration
    # All per-tool min_confidence values sit at the 0.9 floor mandated by
    # CLAUDE.md §7.8 — do not lower (test_tool_result_pii.py enforces this).
    tool_result_pii: dict = Field(
        default_factory=lambda: {
            "enabled": True,
            "tool_overrides": {
                "icloud": {
                    "entities": [
                        "US_SSN",
                        "CREDIT_CARD",
                        "PHONE_NUMBER",
                        "EMAIL_ADDRESS",
                        "LOCATION",
                    ],
                    "min_confidence": 0.9,
                },
                "email": {
                    "entities": ["US_SSN", "CREDIT_CARD", "PHONE_NUMBER", "EMAIL_ADDRESS"],
                    "min_confidence": 0.9,
                },
                "contacts": {
                    "entities": ["PHONE_NUMBER", "EMAIL_ADDRESS", "LOCATION"],
                    "min_confidence": 0.9,
                },
                "web_search": {
                    "entities": ["US_SSN", "CREDIT_CARD", "PHONE_NUMBER"],
                    "min_confidence": 0.9,
                },
                "web_fetch": {
                    "entities": ["US_SSN", "CREDIT_CARD", "PHONE_NUMBER", "EMAIL_ADDRESS"],
                    "min_confidence": 0.9,
                },
                "browser": {"entities": ["US_SSN", "CREDIT_CARD"], "min_confidence": 0.9},
            },
        }
    )
    # Tool risk tier configuration
    tool_risk: ToolRiskConfig = Field(default_factory=ToolRiskConfig)
    # Compliance audit export configuration
    audit_export: AuditExportConfig = Field(default_factory=AuditExportConfig)
    # Per-bot declarations — keyed by bot ID. Populated from agentshroud.yaml bots: section.
    # When bots: is absent, load_config() auto-generates a default OpenClaw entry.
    bots: dict[str, BotConfig] = Field(default_factory=dict)
    # Team groups + projects configuration (optional — absent = v0.8.0 behavior preserved).
    teams: Optional[TeamsConfig] = None


def _entity_type_mapping(yaml_type: str) -> str:
    """Map agentshroud.yaml entity names to Presidio/internal entity names"""
    mapping = {
        "SSN": "US_SSN",
        "CREDIT_CARD": "CREDIT_CARD",
        "PHONE_NUMBER": "PHONE_NUMBER",
        "EMAIL_ADDRESS": "EMAIL_ADDRESS",
        "STREET_ADDRESS": "LOCATION",
    }
    return mapping.get(yaml_type, yaml_type)


def resolve_config_path(config_path: Optional[Path] = None) -> Path:
    """Resolve the config file path using the same search order as load_config().

    Search order:
      1. Explicit path argument
      2. AGENTSHROUD_CONFIG environment variable
      3. ./agentshroud.yaml (relative to CWD)
      4. ../agentshroud.yaml (for when running from gateway/)

    Raises FileNotFoundError if none is found. Exposed so the hot-reload watcher
    can poll exactly the file load_config() reads.
    """
    if config_path:
        return config_path
    if env_path := os.getenv("AGENTSHROUD_CONFIG"):
        return Path(env_path)
    if Path("agentshroud.yaml").exists():
        return Path("agentshroud.yaml")
    if Path("../agentshroud.yaml").exists():
        return Path("../agentshroud.yaml")
    raise FileNotFoundError(
        "No agentshroud.yaml found. Searched: "
        "./agentshroud.yaml, ../agentshroud.yaml, $AGENTSHROUD_CONFIG"
    )


AGENT_TOKEN_SECRET_NAME = "gateway_agent_token"
_DEFAULT_AGENT_TOKEN_FILE = os.path.join("/run/secrets", AGENT_TOKEN_SECRET_NAME)


def _load_agent_token(owner_token: str) -> str:
    """Read the agent-scoped bearer token (SCRUM-869, SEC-001).

    Source: the file named by GATEWAY_AGENT_TOKEN_FILE (default: the Docker
    secret gateway_agent_token). Never generated here and never derived from
    the owner token: a missing, empty or owner-identical secret DISABLES agent
    authentication (agents get 401) and logs an error naming the secret.
    """
    path = os.environ.get("GATEWAY_AGENT_TOKEN_FILE", "") or _DEFAULT_AGENT_TOKEN_FILE
    token = ""
    try:
        # Operator-set path to a Docker secret file (same trust as
        # GATEWAY_AUTH_TOKEN_FILE); the value is never logged.
        token = Path(path).read_text().strip()
    except OSError as e:
        logger.debug(f"Agent credential file {path} not readable: {e}")
    name = AGENT_TOKEN_SECRET_NAME
    if not token:
        msg = (
            f"Agent credential secret '{name}' is missing or empty "
            f"(GATEWAY_AGENT_TOKEN_FILE={path}). Agent-principal authentication is DISABLED: "
            f"agent containers will get 401 until the secret exists "
            f"(docker/setup-secrets.sh agent-token-ensure). There is no fallback to "
            f"gateway_password."
        )
        logger.error(msg)
        return ""
    if owner_token and token == owner_token:
        msg = (
            f"Agent credential secret '{name}' must differ from gateway_password. "
            f"Agent-principal authentication is DISABLED until a distinct value is created."
        )
        logger.error(msg)
        return ""
    logger.info("Loaded agent_token from secret file.")
    return token


def load_config(config_path: Optional[Path] = None) -> GatewayConfig:
    """Load and validate configuration from agentshroud.yaml

    Search order:
    1. Explicit path argument
    2. AGENTSHROUD_CONFIG environment variable
    3. ./agentshroud.yaml (relative to CWD)
    4. ../agentshroud.yaml (for when running from gateway/)

    If auth_token is empty, generates a cryptographically random 32-byte
    hex token and logs it to stdout (once) so the user can configure their
    shortcuts and browser extension.

    Args:
        config_path: Optional explicit path to config file

    Returns:
        GatewayConfig: Validated configuration

    Raises:
        FileNotFoundError: If no config file found
        ValueError: If YAML is malformed or missing required fields
    """
    # Determine config file path (shared with the hot-reload watcher).
    path = resolve_config_path(config_path)

    logger.info(f"Loading configuration from {path.absolute()}")

    # Load YAML
    with open(path, "r") as f:
        raw_config = yaml.safe_load(f)

    if not isinstance(raw_config, dict):
        raise ValueError(f"Invalid YAML structure in {path}")

    # Extract sections
    security = raw_config.get("security", {})
    gateway = raw_config.get("gateway", {})

    # Map PII configuration
    pii_enabled = security.get("pii_redaction", True)
    pii_min_confidence = security.get("pii_min_confidence", 0.9)
    pii_engine = security.get("pii_detection_engine", "presidio")
    redaction_rules = security.get("redaction_rules", [])

    # Filter to enabled entities and map names
    enabled_entities = [
        _entity_type_mapping(rule["type"]) for rule in redaction_rules if rule.get("enabled", True)
    ]

    pii_config = PIIConfig(
        engine=pii_engine,
        entities=enabled_entities,
        enabled=pii_enabled,
        min_confidence=pii_min_confidence,
    )

    # Map ledger configuration
    ledger_db = gateway.get("ledger_database", "sqlite:///data/ledger.db")
    # Strip sqlite:/// prefix if present
    if ledger_db.startswith("sqlite:///"):
        ledger_path = Path(ledger_db.replace("sqlite:///", ""))
    else:
        ledger_path = Path(ledger_db)

    ledger_config = LedgerConfig(
        backend="sqlite",
        path=ledger_path,
        retention_days=gateway.get("retention_days", 90),
    )

    # Parse bots configuration — must happen before router_config so we can compute default_url.
    bots_raw = raw_config.get("bots", {})
    bot_configs: dict[str, BotConfig] = {}
    if bots_raw and isinstance(bots_raw, dict):
        for bot_id, bot_data in bots_raw.items():
            if isinstance(bot_data, dict):
                bot_configs[bot_id] = BotConfig(id=bot_id, **bot_data)
    else:
        # Backward compat: auto-generate default OpenClaw entry when bots: is absent.
        # hostname changed to agentshroud-openclaw (clean break rename, 2026-05-30).
        bot_configs["openclaw"] = BotConfig(
            id="openclaw",
            name="OpenClaw",
            runtime="node",
            hostname="agentshroud-openclaw",
            port=18789,
            workspace_path="/home/node/.openclaw/workspace",
            config_dir="/home/node/.openclaw",
            dockerfile="docker/bots/openclaw/Dockerfile",
            env_prefix="OPENCLAW_",
            default=True,
        )

    # Determine the default bot and compute router default_url from it.
    _default_bot = next(
        (b for b in bot_configs.values() if b.default),
        next(iter(bot_configs.values()), None),
    )
    _default_url = _default_bot.base_url if _default_bot else "http://localhost:18789"

    # Map router configuration
    router_config = RouterConfig(
        enabled=gateway.get("router_enabled", True),
        default_target=gateway.get("default_agent", "general"),
        default_url=_default_url,
        targets={},  # Future: populate from bot_configs for multi-bot routing
    )

    # Map approval queue configuration
    approval_config = ApprovalQueueConfig(
        enabled=security.get("approval_queue", True),
        actions=security.get("require_approval_for", []),
        timeout_seconds=86400,  # 24 hours — matches ApprovalQueueConfig default
    )

    # Get or generate auth token
    # Priority: 1) Docker secret file, 2) YAML config, 3) generate random
    auth_token = ""
    secret_file = os.environ.get("GATEWAY_AUTH_TOKEN_FILE", "")
    if secret_file:
        try:
            with open(secret_file) as f:
                auth_token = f.read().strip()
            logger.info("Loaded auth_token from secret file.")
        except OSError as e:
            logger.warning(f"Could not read GATEWAY_AUTH_TOKEN_FILE ({secret_file}): {e}")
    if not auth_token:
        auth_token = gateway.get("auth_token", "")
    if not auth_token:
        auth_token = secrets.token_hex(32)
        logger.warning(
            "\n" + "=" * 80 + "\n"
            "No auth_token found in secret file or agentshroud.yaml. Generated new token (first 8 chars): "
            f"    {auth_token[:8]}...(redacted)\n\n"
            "Set GATEWAY_AUTH_TOKEN_FILE env var or add auth_token to agentshroud.yaml.\n"
            + "=" * 80
        )

    agent_token = _load_agent_token(auth_token)

    # Map channels configuration
    channels_raw = raw_config.get("channels", {})
    email_raw = channels_raw.get("email", {}) if isinstance(channels_raw, dict) else {}
    telegram_raw = channels_raw.get("telegram", {}) if isinstance(channels_raw, dict) else {}
    imessage_raw = channels_raw.get("imessage", {}) if isinstance(channels_raw, dict) else {}
    slack_raw = channels_raw.get("slack", {}) if isinstance(channels_raw, dict) else {}
    channels_config = ChannelsConfig(
        email_enabled=email_raw.get("enabled", True),
        email_allowed_recipients=email_raw.get("allowed_recipients", []),
        email_rate_limit_per_hour=email_raw.get("rate_limit_per_hour", 10),
        email_require_approval_for_new=email_raw.get("require_approval_for_new", True),
        telegram_enabled=telegram_raw.get("enabled", True),
        imessage_enabled=imessage_raw.get("enabled", True),
        imessage_allowed_recipients=imessage_raw.get("allowed_recipients", []),
        imessage_rate_limit_per_hour=imessage_raw.get("rate_limit_per_hour", 30),
        imessage_require_approval_for_new=imessage_raw.get("require_approval_for_new", True),
        slack_enabled=slack_raw.get("enabled", False),
        slack_channel_id=slack_raw.get("channel_id", ""),
    )

    # Build final config
    # Map SSH configuration — use Pydantic model parsing directly
    ssh_section = raw_config.get("ssh", {})
    ssh_config = SSHConfig(**ssh_section) if ssh_section else SSHConfig()

    # HTTP CONNECT proxy domain allowlist (proxy.allowed_domains in YAML)
    proxy_section = raw_config.get("proxy", {})
    proxy_allowed_domains = proxy_section.get("allowed_domains", [])

    # MCP proxy config (raw dict — converted to MCPProxyConfig in main.py at startup)
    mcp_proxy_data = raw_config.get("mcp_proxy", {})

    # MCP security policy config (SCRUM-84) — raw dict, converted to
    # MCPPolicyConfig in lifespan.py at startup. Deny-by-default governance gate.
    #
    # RT-11 (WS-E, HIGH-deploy): historically this defaulted to {} when the YAML
    # omitted an ``mcp_policy:`` section, which left the engine DORMANT
    # (policy_engine=None) — a stock deploy ran MCP tool calls with the gate
    # DISABLED. We now synthesise a conservative, fail-closed default so a fresh
    # deployment is default-deny for UNKNOWN MCP servers, while the servers the
    # operator has actually configured under ``mcp_proxy.servers`` stay
    # allowlisted (no breakage for existing bots). An operator-authored
    # ``mcp_policy:`` section is honoured verbatim and never overridden.
    mcp_policy_data = raw_config.get("mcp_policy") or {}
    if not mcp_policy_data:
        _configured_mcp_servers = list((mcp_proxy_data.get("servers", {}) or {}).keys())
        mcp_policy_data = {
            # Unknown servers are denied. High-risk tools route through approval.
            "default_action": "deny",
            "allowed_servers": _configured_mcp_servers,
        }

    # Map security configuration
    security_raw = raw_config.get("security_modules", {})
    security_config = SecurityConfig()

    # Override defaults with YAML values if present
    for module in ["pii_sanitizer", "prompt_guard", "egress_filter", "mcp_proxy"]:
        if module in security_raw:
            module_data = security_raw[module]
            if hasattr(security_config, module):
                current_config = getattr(security_config, module)
                if "mode" in module_data:
                    current_config.mode = module_data["mode"]
                if "action" in module_data:
                    current_config.action = module_data["action"]
    # Tool risk tier config
    tool_risk_section = raw_config.get("tool_risk", {})
    # Audit export configuration
    audit_export_section = raw_config.get("audit_export", {})
    audit_export_config = (
        AuditExportConfig(**audit_export_section) if audit_export_section else AuditExportConfig()
    )

    tool_risk_config = (
        ToolRiskConfig(**tool_risk_section) if tool_risk_section else ToolRiskConfig()
    )

    _port = gateway.get("port", 8080)
    _cors_origins = [
        f"http://localhost:{_port}",
        f"http://127.0.0.1:{_port}",
        "http://localhost:18790",
        "http://127.0.0.1:18790",
    ]

    # Parse teams configuration (optional section).
    # Always create a TeamsConfig (even empty) so per-user collab mode overrides
    # persisted in group_overrides.json are loaded into memory at startup.
    teams_raw = raw_config.get("teams", {})
    teams_config: Optional[TeamsConfig] = None
    try:
        teams_config = TeamsConfig(**(teams_raw if isinstance(teams_raw, dict) else {}))
        if teams_raw:
            logger.info(
                f"Teams config loaded: {len(teams_config.groups)} groups, "
                f"{len(teams_config.projects)} projects"
            )
        else:
            logger.debug("Teams config initialized (empty — no AGENTSHROUD_TEAMS_JSON)")
    except Exception as exc:
        logger.warning(f"Failed to parse teams config — falling back to no teams: {exc}")

    config = GatewayConfig(
        bind=gateway.get("bind", "127.0.0.1"),
        port=_port,
        auth_method=gateway.get("auth_method", "shared_secret"),
        auth_token=auth_token,
        agent_token=agent_token,
        cors_origins=_cors_origins,
        ledger=ledger_config,
        router=router_config,
        pii=pii_config,
        approval_queue=approval_config,
        log_level=raw_config.get("logging", {}).get("level", "INFO"),
        channels=channels_config,
        ssh=ssh_config,
        security=security_config,
        proxy_allowed_domains=proxy_allowed_domains,
        audit_export=audit_export_config,
        mcp_proxy_data=mcp_proxy_data,
        mcp_policy_data=mcp_policy_data,
        tool_risk=tool_risk_config,
        bots=bot_configs,
        teams=teams_config,
    )

    logger.info(
        f"Configuration loaded: bind={config.bind}:{config.port}, "
        f"PII engine={config.pii.engine}, "
        f"ledger={config.ledger.path}, "
        f"router_enabled={config.router.enabled}"
    )

    return config


# ─────────────────────────────────────────────────────────────────────────────
# SCRUM-89 — Config hot-reload
#
# Only a subset of GatewayConfig can be safely swapped on a live gateway.
# Startup-only settings bind sockets, open DB connections, or wire container
# registries exactly once at boot; changing them at runtime would require a
# re-bind / re-init and is therefore intentionally NOT hot-reloaded. They stay
# at their last-good (boot-time) value.
#
# NOTE: This branch ships hot-reload of the config FILE only. The web config
# editor and setup wizards are a larger follow-up (tracked separately) — not
# built here.
# ─────────────────────────────────────────────────────────────────────────────

# Fields safe to hot-swap: policy, thresholds, allowlists, and routing tables
# that every consumer reads fresh from app_state.config on each request.
RELOADABLE_FIELDS: tuple[str, ...] = (
    "log_level",
    "cors_origins",
    "pii",
    "security",
    "channels",
    "proxy_allowed_domains",
    "tool_result_pii",
    "tool_risk",
    "approval_queue",
    "router",
    "audit_export",
)

# Fields that MUST NOT change at runtime (bind/auth/DB/container wiring).
STARTUP_ONLY_FIELDS: tuple[str, ...] = (
    "bind",
    "port",
    "auth_method",
    "auth_token",
    "agent_token",
    "ledger",
    "ssh",
    "mcp_proxy_data",
    "mcp_policy_data",
    "bots",
    "teams",
)


def apply_reloadable_config(current: GatewayConfig, new: GatewayConfig) -> list[str]:
    """Copy only the reloadable-field subset from ``new`` onto ``current`` in place.

    Startup-only fields on ``current`` are left untouched, so a config file that
    also changes (e.g.) the bind address or auth token cannot hot-swap those
    values. Pure and side-effect-free apart from mutating ``current``.

    Returns the list of field names whose value actually changed.
    """
    changed: list[str] = []
    for field in RELOADABLE_FIELDS:
        new_value = getattr(new, field)
        if getattr(current, field) != new_value:
            changed.append(field)
        setattr(current, field, new_value)
    return changed


def reload_config(
    current: GatewayConfig,
    config_path: Path,
) -> tuple[bool, str]:
    """Re-parse and validate ``config_path``; atomically swap in reloadable fields.

    Fail-safe: on ANY parse/validation error the current config is left
    completely untouched (last-good is kept) and ``(False, error_message)`` is
    returned — the caller never crashes on a broken config. On success the
    reloadable subset is applied to ``current`` and ``(True, summary)`` is
    returned. Startup-only fields are never modified.
    """
    try:
        new_config = load_config(config_path)
    except Exception as exc:  # noqa: BLE001 — fail-safe: any error keeps last-good
        logger.error(
            "Config hot-reload REJECTED (keeping last-good config): %s: %s",
            type(exc).__name__,
            exc,
        )
        return False, f"reload rejected — {type(exc).__name__}: {exc}"

    changed = apply_reloadable_config(current, new_config)
    if changed:
        logger.info("Config hot-reload applied — changed fields: %s", ", ".join(changed))
    else:
        logger.debug("Config hot-reload: file changed but no reloadable field differed")
    return True, f"reload applied — {len(changed)} field(s) changed: {', '.join(changed) or 'none'}"


def _default_mtime(path: Path) -> float:
    """Return the file mtime, or -1.0 if the file is missing (treated as no-op)."""
    try:
        return path.stat().st_mtime
    except OSError:
        return -1.0


async def config_watcher(
    current: GatewayConfig,
    config_path: Path,
    *,
    interval_seconds: float = 5.0,
    stop_event: Optional["object"] = None,
    mtime_fn=_default_mtime,
    on_reload=None,
    max_iterations: Optional[int] = None,
) -> None:
    """Background mtime-poll watcher: reload the config when the file changes.

    Polls ``config_path``'s mtime every ``interval_seconds``. When the mtime
    changes it calls :func:`reload_config` (validated, fail-safe). Injectable for
    tests: ``mtime_fn`` supplies the mtime, ``stop_event`` (an asyncio.Event-like
    with ``.is_set()``) requests shutdown, ``max_iterations`` bounds the loop, and
    ``on_reload(ok, msg)`` is invoked after each reload attempt.

    A missing file (mtime -1.0) is ignored rather than triggering a reject storm.
    """
    import asyncio

    last_mtime = mtime_fn(config_path)
    iterations = 0
    while True:
        if stop_event is not None and stop_event.is_set():
            return
        if max_iterations is not None and iterations >= max_iterations:
            return
        iterations += 1

        await asyncio.sleep(interval_seconds)

        current_mtime = mtime_fn(config_path)
        if current_mtime < 0 or current_mtime == last_mtime:
            continue

        last_mtime = current_mtime
        logger.info("Config file change detected (mtime=%s) — reloading", current_mtime)
        ok, msg = reload_config(current, config_path)
        if on_reload is not None:
            on_reload(ok, msg)
