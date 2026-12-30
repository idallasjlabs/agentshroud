# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
from __future__ import annotations

import os

# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Enhanced Approval Queue for AgentShroud Gateway

Enforce-mode approval queue with SQLite persistence and tool risk tier support.
"""

import asyncio
import logging
import uuid
from datetime import datetime, timedelta, timezone
from typing import Any, Optional

import httpx
from fastapi import WebSocket

from gateway.approval_queue.store import ApprovalStore
from gateway.ingest_api.config import (
    ApprovalQueueConfig,
    ToolRiskConfig,
    ToolRiskPolicy,
)
from gateway.ingest_api.models import ApprovalQueueItem, ApprovalRequest
from gateway.security.mfa_guard import MFAGuard

logger = logging.getLogger("agentshroud.gateway.approval_queue.enhanced")


class EnhancedApprovalQueue:
    """Enhanced approval queue with enforce mode and tool risk tiers.

    Features:
    - SQLite persistence via ApprovalStore
    - Tool risk tier-based policies
    - Timeout with auto-deny/auto-approve
    - WebSocket notifications
    - Telegram notifications for critical tier
    - Owner bypass support
    """

    def __init__(
        self,
        config: ApprovalQueueConfig,
        tool_risk_config: ToolRiskConfig,
        store: Optional[ApprovalStore] = None,
        bot_token: Optional[str] = None,
        admin_chat_id: Optional[str] = None,
        mfa_guard: Optional[MFAGuard] = None,
    ):
        """Initialize enhanced approval queue.

        Args:
            config: Basic approval queue configuration
            tool_risk_config: Tool risk tier configuration
            store: Optional ApprovalStore instance (auto-created if None)
            bot_token: Telegram bot token for operator notifications
            admin_chat_id: Telegram chat ID to send approval notifications to
            mfa_guard: Optional MFAGuard for second-factor enforcement on
                high-risk approvals (IEC 62443 FR1). Defaults to one built from
                the environment (disabled unless AGENTSHROUD_MFA_ENABLED is set).
        """
        self.config = config
        self.tool_risk_config = tool_risk_config
        self.mfa_guard = mfa_guard if mfa_guard is not None else MFAGuard.from_env()
        import tempfile as _tf

        self.store = store or ApprovalStore(
            os.path.join(os.environ.get("AGENTSHROUD_DATA_DIR", _tf.gettempdir()), "approvals.db")
        )
        self.bot_token = bot_token
        self.admin_chat_id = admin_chat_id
        self.connected_clients: set[WebSocket] = set()
        self._lock = asyncio.Lock()
        self._pending_futures: dict[str, asyncio.Future] = {}
        self._timeout_tasks: dict[str, asyncio.Task] = {}

        logger.info(
            f"Enhanced approval queue initialized "
            f"(enforce_mode={tool_risk_config.enforce_mode})"
        )

    async def initialize(self):
        """Initialize the store and restore pending items."""
        await self.store.initialize()

        # Restore pending items and recreate timeout tasks
        pending_items = await self.store.load_pending()
        for item in pending_items:
            self._pending_futures[item.request_id] = asyncio.Future()
            # Recover the original timeout_action from persisted details
            recovered_action = (item.details or {}).get("_timeout_action", "deny")
            self._schedule_timeout(
                item.request_id,
                item.expires_at,
                _override_timeout_action=recovered_action,
            )

        logger.info(f"Restored {len(pending_items)} pending approval items")

    async def close(self):
        """Close the store and cancel timeout tasks."""
        # Cancel all pending timeout tasks
        for task in self._timeout_tasks.values():
            if not task.done():
                task.cancel()

        await self.store.close()

    def get_tool_risk_tier(self, tool_name: str) -> str:
        """Get the risk tier for a tool."""
        return self.tool_risk_config.tool_classifications.get(tool_name, "low")

    def get_policy_for_tier(self, tier: str) -> ToolRiskPolicy:
        """Get the policy for a risk tier."""
        return getattr(self.tool_risk_config, tier, self.tool_risk_config.low)

    def requires_approval(self, tool_name: str, agent_id: str = "default") -> bool:
        """Check if a tool requires approval based on risk tier and policy."""
        if not self.tool_risk_config.enforce_mode:
            return False

        tier = self.get_tool_risk_tier(tool_name)
        policy = self.get_policy_for_tier(tier)

        # Check owner bypass
        if (
            policy.owner_bypass
            and self.tool_risk_config.owner_user_id
            and agent_id == self.tool_risk_config.owner_user_id
        ):
            return False

        return policy.require_approval

    async def submit_tool_request(
        self,
        tool_name: str,
        parameters: dict[str, Any],
        agent_id: str = "default",
        force_tier: Optional[str] = None,
    ) -> tuple[str, bool]:
        """Submit a tool call request for approval.

        Args:
            tool_name: The (possibly qualified) tool name.
            parameters: Tool call parameters.
            agent_id: Requesting agent identity.
            force_tier: When set, the caller (e.g. the MCP policy engine) has
                *already* classified this call as high-risk and mandates human
                approval. The queue MUST honour that verdict and enqueue a
                blocking approval request, bypassing its own independent
                per-name risk re-derivation. This closes the fail-open where an
                unknown qualified ``server:tool`` name defaults to the "low"
                tier and is auto-allowed. ``force_tier`` still respects owner
                bypass and monitor/enforce mode.

        Returns:
            (request_id, requires_wait) - If requires_wait is False, tool can proceed immediately
        """
        if force_tier is not None:
            # Caller-mandated risk tier: enqueue a blocking approval unless the
            # tier's policy genuinely does not require approval (e.g. owner
            # bypass for that tier). Never silently downgrade to "low".
            tier = str(force_tier).lower()
            policy = self.get_policy_for_tier(tier)
            if not self.tool_risk_config.enforce_mode:
                return "", False
            owner_bypassed = (
                policy.owner_bypass
                and self.tool_risk_config.owner_user_id
                and agent_id == self.tool_risk_config.owner_user_id
            )
            if owner_bypassed or not policy.require_approval:
                return "", False
            request = ApprovalRequest(
                action_type=f"tool_call_{tier}",
                description=f"Execute {tier}-tier tool: {tool_name}",
                details={
                    "tool_name": tool_name,
                    "parameters": parameters,
                    "risk_tier": tier,
                },
                agent_id=agent_id,
            )
            item = await self.submit(request, policy)
            return item.request_id, True

        if not self.requires_approval(tool_name, agent_id):
            return "", False

        tier = self.get_tool_risk_tier(tool_name)
        policy = self.get_policy_for_tier(tier)

        # Create approval request
        request = ApprovalRequest(
            action_type=f"tool_call_{tier}",
            description=f"Execute {tier}-tier tool: {tool_name}",
            details={
                "tool_name": tool_name,
                "parameters": parameters,
                "risk_tier": tier,
            },
            agent_id=agent_id,
        )

        item = await self.submit(request, policy)
        return item.request_id, True

    async def submit(
        self, request: ApprovalRequest, policy: Optional[ToolRiskPolicy] = None
    ) -> ApprovalQueueItem:
        """Add an action to the approval queue with policy-based timeout."""
        async with self._lock:
            # Generate ID and timestamps
            request_id = str(uuid.uuid4())
            now = datetime.now(timezone.utc)
            submitted_at = now.isoformat().replace("+00:00", "Z")

            # Use policy timeout if provided, otherwise use default config
            timeout_seconds = policy.timeout_seconds if policy else self.config.timeout_seconds
            expires_at = (
                (now + timedelta(seconds=timeout_seconds)).isoformat().replace("+00:00", "Z")
            )

            # Create queue item
            item = ApprovalQueueItem(
                request_id=request_id,
                action_type=request.action_type,
                description=request.description,
                details=request.details,
                agent_id=request.agent_id,
                submitted_at=submitted_at,
                expires_at=expires_at,
                status="pending",
            )

            # Persist timeout_action in details so it survives restart recovery
            if policy and policy.timeout_action:
                item.details["_timeout_action"] = policy.timeout_action

            # Save to store
            await self.store.save(item)

            # Create future for waiting
            self._pending_futures[request_id] = asyncio.Future()

            # Schedule timeout
            self._schedule_timeout(request_id, expires_at, policy)

            logger.info(
                f"Approval request submitted: {request_id} "
                f"({request.action_type} from {request.agent_id}) "
                f"timeout={timeout_seconds}s"
            )

            # Broadcast to WebSocket clients. SCRUM-154: fire-and-forget via
            # create_task (not await) — we're still holding self._lock here,
            # and a dead client's send() must never wedge every future
            # submit()/decide()/_timeout_request() call.
            asyncio.create_task(
                self.broadcast(
                    {
                        "type": "new_request",
                        "data": {
                            **item.model_dump(),
                            "risk_tier": request.details.get("risk_tier", "unknown"),
                            "tool_name": request.details.get("tool_name", "unknown"),
                        },
                    }
                )
            )

            # Send Telegram notification for critical tier
            if policy and "telegram_admin" in policy.notify_channels:
                await self._notify_telegram(item, request.details.get("risk_tier", "unknown"))

            return item

    def _schedule_timeout(
        self,
        request_id: str,
        expires_at: str,
        policy: Optional[ToolRiskPolicy] = None,
        _override_timeout_action: Optional[str] = None,
    ):
        """Schedule a timeout task for a request."""
        expires_dt = datetime.fromisoformat(expires_at.replace("Z", "+00:00"))
        now = datetime.now(timezone.utc)
        delay = max(0, (expires_dt - now).total_seconds())

        if _override_timeout_action is not None:
            timeout_action = _override_timeout_action
        else:
            timeout_action = policy.timeout_action if policy else "deny"

        async def timeout_handler():
            await asyncio.sleep(delay)
            await self._timeout_request(request_id, timeout_action)

        self._timeout_tasks[request_id] = asyncio.create_task(timeout_handler())

    async def _timeout_request(self, request_id: str, action: str = "deny"):
        """Handle timeout for a pending request."""
        async with self._lock:
            if request_id not in self._pending_futures:
                return  # Already resolved

            # Update status in store
            await self.store.update_status(request_id, "expired", f"timeout (action: {action})")

            # Resolve future
            future = self._pending_futures.pop(request_id, None)
            if future and not future.done():
                future.set_result(action == "approve")

            # Clean up timeout task
            self._timeout_tasks.pop(request_id, None)

            logger.info(f"Approval request {request_id} timed out (action: {action})")

            # Broadcast timeout. SCRUM-154: create_task, not await — see
            # submit()'s broadcast for why (still holding self._lock here).
            asyncio.create_task(
                self.broadcast(
                    {
                        "type": "request_expired",
                        "data": {
                            "request_id": request_id,
                            "timeout_action": action,
                        },
                    }
                )
            )

    async def wait_for_decision(self, request_id: str, timeout: float = 300) -> bool:
        """Wait for an approval decision.

        Returns:
            True if approved, False if denied/timed out
        """
        future = self._pending_futures.get(request_id)
        if not future:
            # Request doesn't exist or already resolved
            return False

        try:
            return await asyncio.wait_for(asyncio.shield(future), timeout=timeout)
        except asyncio.TimeoutError:
            return False

    async def decide(
        self,
        request_id: str,
        approved: bool,
        reason: str = "",
        # SCRUM-869 (SEC-006): callers pass the authenticated principal; the
        # default no longer claims "admin" for a decision nobody attributed.
        decided_by: str = "unattributed",
        mfa_code: Optional[str] = None,
    ) -> ApprovalQueueItem:
        """Process an approval decision.

        IEC 62443 FR1: approving a high-risk action requires a valid second
        factor when MFA is enabled (fail-closed). Rejections never require MFA.
        Raises PermissionError when the second factor is missing/invalid.
        """
        async with self._lock:
            # Check if we have this request
            future = self._pending_futures.get(request_id)
            if not future:
                raise KeyError(f"Approval request {request_id} not found or already decided")

            # IEC 62443 FR1 — second factor for high-risk APPROVALS (fail-closed).
            # Aligned with the base queue: a single is_required() check gates
            # (is_required already short-circuits when MFA is disabled).
            if approved:
                item = await self.get_item(request_id)
                if item is None:
                    # The pending future exists but the item is missing from the
                    # store (e.g. a store race). We cannot classify the action's
                    # risk, so FAIL CLOSED rather than degrade to action_type ""
                    # and skip MFA — but only when MFA could actually gate it.
                    if self.mfa_guard.enabled:
                        logger.error(
                            "Approval %s: item missing on approve with MFA enabled — "
                            "failing closed",
                            request_id,
                        )
                        raise PermissionError(
                            "MFA required to approve: approval item unavailable (fail-closed)"
                        )
                elif self.mfa_guard.is_required(item.action_type):
                    mfa = self.mfa_guard.verify(action_type=item.action_type, code=mfa_code)
                    if not mfa.allowed:
                        logger.warning(
                            "Approval %s DENIED second factor (%s) action_type=%s",
                            request_id,
                            mfa.reason,
                            item.action_type,
                        )
                        raise PermissionError(f"MFA required to approve: {mfa.reason}")

            # Update status in store
            status = "approved" if approved else "rejected"
            await self.store.update_status(request_id, status, reason)

            # Resolve future
            if not future.done():
                future.set_result(approved)

            # Clean up
            self._pending_futures.pop(request_id, None)
            timeout_task = self._timeout_tasks.pop(request_id, None)
            if timeout_task and not timeout_task.done():
                timeout_task.cancel()

            logger.info(
                f"Approval request {request_id} {status} by {decided_by} "
                f"(reason: {reason or 'none'})"
            )

            # Broadcast decision. SCRUM-154: create_task, not await — see
            # submit()'s broadcast for why (still holding self._lock here).
            asyncio.create_task(
                self.broadcast(
                    {
                        "type": "decision",
                        "data": {
                            "request_id": request_id,
                            "status": status,
                            "reason": reason,
                            "decided_by": decided_by,
                        },
                    }
                )
            )

            # Load the updated item to return
            items = await self.store.load_all()
            for item in items:
                if item.request_id == request_id:
                    return item

            raise ValueError(f"Failed to load updated item {request_id}")

    async def get_pending(self) -> list[ApprovalQueueItem]:
        """Get all pending approval items."""
        return await self.store.load_pending()

    async def get_item(self, request_id: str) -> ApprovalQueueItem | None:
        """Fetch a single queue item by ID."""
        items = await self.store.load_all()
        for item in items:
            if item.request_id == request_id:
                return item
        return None

    async def _notify_telegram(self, item: ApprovalQueueItem, risk_tier: str):
        """Send Telegram notification for approval requests.

        Sends a formatted message to the configured admin chat. If no bot_token
        is configured, logs a warning and skips (graceful degradation).
        """
        if not self.bot_token or not self.admin_chat_id:
            logger.warning(
                "Telegram approval notification skipped — bot_token or admin_chat_id not configured. "
                "Set bot_token and admin_chat_id in EnhancedApprovalQueue to enable notifications."
            )
            return

        message = (
            f"[APPROVAL REQUIRED] Risk: {risk_tier.upper()}\n"
            f"Action: {item.action_type}\n"
            f"Description: {item.description}\n"
            f"Request ID: {item.request_id}\n"
            f"Expires: {item.expires_at}"
        )

        try:
            async with httpx.AsyncClient(timeout=10.0) as client:
                resp = await client.post(
                    f"https://api.telegram.org/bot{self.bot_token}/sendMessage",
                    json={"chat_id": self.admin_chat_id, "text": message},
                )
                resp.raise_for_status()
                logger.info(
                    f"Telegram notification sent for {risk_tier} approval: {item.request_id}"
                )
        except Exception as e:
            logger.error(f"Failed to send Telegram approval notification: {e}")

    # === WebSocket Management ===

    async def connect(self, websocket: WebSocket) -> None:
        """Accept a WebSocket connection and add to connected set."""
        await websocket.accept()
        self.connected_clients.add(websocket)
        logger.info(f"WebSocket client connected (total: {len(self.connected_clients)})")

    async def disconnect(self, websocket: WebSocket) -> None:
        """Remove a WebSocket connection from connected set."""
        self.connected_clients.discard(websocket)
        logger.info(f"WebSocket client disconnected (remaining: {len(self.connected_clients)})")

    async def broadcast(self, message: dict[str, Any]) -> None:
        """Send a JSON message to all connected WebSocket clients.

        SCRUM-154: bounds each client's send with a timeout so a single dead
        client (closed laptop, VPN blip, backgrounded tab — anything that
        stops reading without a clean TCP close) can never hang this call
        indefinitely. Callers that invoke broadcast() while holding
        self._lock (submit/decide/_timeout_request use asyncio.create_task
        for exactly that reason) still depend on this method eventually
        returning; without a bound, a stalled send() would leave that
        fire-and-forget task running forever.
        """
        disconnected = set()

        for client in list(self.connected_clients):
            try:
                await asyncio.wait_for(client.send_json(message), timeout=5.0)
            except (Exception, asyncio.TimeoutError) as e:
                logger.warning(f"Failed to send to WebSocket client: {e}")
                disconnected.add(client)

        # Remove disconnected clients
        for client in disconnected:
            self.connected_clients.discard(client)
