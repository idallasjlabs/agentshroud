# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
"""Application state container for the AgentShroud Gateway"""

from typing import Optional

from gateway.security.session_manager import UserSessionManager

from ..approval_queue.enhanced_queue import EnhancedApprovalQueue
from ..proxy.http_proxy import HTTPConnectProxy
from ..proxy.mcp_proxy import MCPProxy
from ..proxy.pipeline import SecurityPipeline
from ..security.egress_filter import EgressFilter
from ..security.prompt_guard import PromptGuard
from ..security.trust_manager import TrustManager
from ..ssh_proxy.proxy import SSHProxy
from .config import GatewayConfig
from .event_bus import EventBus
from .ledger import DataLedger
from .router import MultiAgentRouter
from .sanitizer import PIISanitizer

# SCRUM-876 (code review DEAD-P-001): modules that are constructed at startup
# but have no production call site. They are reported as "not_wired" by
# /manage/modules and earn no maturity score until a real call site exists.
# Remove a name from this set in the same change that wires it, with a test.
NOT_WIRED_MODULES = frozenset(
    {
        "token_validator",
        "consent_framework",
        "subagent_monitor",
        "approval_hardening",
        "drift_detector",
        "key_rotation",
        "encrypted_store",
    }
)


class AppState:
    """Container for application-wide state"""

    config: GatewayConfig
    # SCRUM-89 — resolved config file path + hot-reload watcher handles
    config_path: Optional[object]
    _config_watcher_task: Optional[object]
    _config_watcher_stop: Optional[object]
    sanitizer: PIISanitizer
    ledger: DataLedger
    router: MultiAgentRouter
    approval_queue: EnhancedApprovalQueue
    prompt_guard: PromptGuard
    trust_manager: TrustManager
    egress_filter: EgressFilter
    mcp_proxy: Optional[MCPProxy]
    pipeline: Optional[SecurityPipeline]
    session_manager: Optional[UserSessionManager]
    start_time: float
    event_bus: EventBus
    http_proxy: Optional[HTTPConnectProxy]
    llm_proxy: Optional[object]
    prompt_protection: Optional[object]
    heuristic_classifier: Optional[object]
    memory_integrity: Optional[object]
    memory_lifecycle: Optional[object]
    config_integrity: Optional[object]
    # v0.9.0 collaboration security modules
    delegation_manager: Optional[object]
    tool_acl_enforcer: Optional[object]
    privacy_enforcer: Optional[object]
    # Gateway-held credential vault (seeds outbound KeyLeakDetector)
    key_vault: Optional[object]
    # Security enforcement state (set by background tasks at startup)
    trivy_critical_count: int
    image_verification: Optional[object]
    group_registry: Optional[object]
    # Multi-bot shared report store (SCRUM-79)
    report_store: Optional[object]
    # SSH proxy for /ssh/exec and /ssh/write_file (set by lifespan.py at startup)
    ssh_proxy: Optional[SSHProxy]
    # SCRUM-203: the ONE app-wide ProgressiveLockdown (set by lifespan.py at startup);
    # shared by the Telegram proxy and FalcoAlertWatcher.
    progressive_lockdown: Optional[object]


# Global application state instance
app_state = AppState()
