# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
from __future__ import annotations

# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""Pydantic models for AgentShroud Gateway API

Defines request and response schemas for all endpoints.
"""


import base64
import binascii
from typing import Any, Literal, Optional

from pydantic import BaseModel, Field, field_validator

# === Request Models ===


class ForwardRequest(BaseModel):
    """Request to forward content through the gateway

    Received from iOS Shortcuts, browser extension, scripts, or direct API calls.
    """

    content: str = Field(..., max_length=100_000, description="The text/data being forwarded")
    source: str = Field(
        ...,
        max_length=50,
        description="Source of the content: shortcut, browser_extension, script, api",
    )
    content_type: Literal["text", "url", "photo", "file"] = Field(
        default="text", description="Type: text, url, photo, file"
    )
    metadata: dict[str, Any] = Field(
        default_factory=dict, description="Optional routing hints and context"
    )
    route_to: Optional[str] = Field(
        default=None, max_length=100, description="Optional explicit target agent name"
    )
    user_id: Optional[str] = Field(
        default=None,
        max_length=100,
        description="Telegram/platform user ID for RBAC. Set by gateway for webhook requests.",
    )
    stream: bool = Field(
        default=False,
        description=(
            "Request a streamed reply via POST /forward/stream instead of the "
            "blocking JSON response. Only honored on /forward/stream; ignored "
            "on /forward. Requires an OpenAI-compat target (chat_path contains "
            "'chat/completions')."
        ),
    )

    @field_validator("content")
    @classmethod
    def content_not_empty(cls, v: str) -> str:
        if not v.strip():
            raise ValueError("content must not be empty")
        return v

    @field_validator("source")
    @classmethod
    def validate_source(cls, v: str) -> str:
        allowed = {
            "shortcut",
            "browser_extension",
            "script",
            "api",
            "telegram",
            "chat-console",
            "control-center",
        }
        if v not in allowed:
            raise ValueError(f"source must be one of {allowed}")
        return v


class ApprovalRequest(BaseModel):
    """Request for human approval of a sensitive action

    Submitted by an agent when attempting actions like email_sending, file_deletion, etc.
    """

    action_type: str = Field(..., max_length=100, description="Type of action requiring approval")
    description: str = Field(
        ..., max_length=2_000, description="Human-readable description of the action"
    )
    details: dict[str, Any] = Field(default_factory=dict, description="Action-specific payload")
    agent_id: str = Field(
        default="",
        max_length=100,
        description="Agent requesting approval (set by gateway from active bot config)",
    )


class ApprovalDecision(BaseModel):
    """User's decision on a pending approval request"""

    request_id: str = Field(..., max_length=100, description="ID of the approval request")
    approved: bool = Field(..., description="Whether to approve or reject")
    reason: str = Field(default="", max_length=2_000, description="Optional reason for decision")
    mfa_code: str = Field(
        default="",
        max_length=16,
        description=(
            "Second-factor TOTP code. Required to APPROVE a high-risk action when "
            "MFA is enabled (IEC 62443 FR1). Ignored otherwise."
        ),
    )


# === Response Models ===


class ForwardResponse(BaseModel):
    """Response after content is ingested, sanitized, and logged"""

    id: str = Field(..., description="Ledger entry UUID")
    sanitized: bool = Field(..., description="Whether PII was redacted")
    redactions: list[str] = Field(
        ..., description="Entity types redacted (e.g., ['US_SSN', 'EMAIL_ADDRESS'])"
    )
    redaction_count: int = Field(..., description="Total number of redactions made")
    content_hash: str = Field(..., description="SHA-256 hash of sanitized content")
    forwarded_to: str = Field(..., description="Target agent name")
    timestamp: str = Field(..., description="ISO 8601 timestamp")
    agent_response: Optional[str] = Field(None, description="Agent's response if available")
    audit_entry_id: Optional[str] = Field(None, description="Pipeline audit chain entry ID")
    audit_hash: Optional[str] = Field(
        None, description="SHA-256 hash chain entry for tamper-evident audit"
    )
    prompt_score: Optional[float] = Field(None, description="Prompt injection risk score (0.0–1.0)")


class LedgerEntry(BaseModel):
    """Single entry from the data ledger"""

    id: str
    timestamp: str
    source: str
    content_hash: str
    sanitized: bool
    size: int
    redaction_count: int
    forwarded_to: str


class LedgerQueryResponse(BaseModel):
    """Paginated ledger query results"""

    entries: list[LedgerEntry]
    total: int
    page: int
    page_size: int


class StatusResponse(BaseModel):
    """Health check response with v0.8.0 security dashboard data"""

    status: str = Field(..., description="Service status: healthy, degraded, unhealthy")
    version: str = Field(..., description="Gateway version")
    uptime_seconds: float = Field(..., description="Uptime in seconds")
    ledger_entries: int = Field(..., description="Total entries in ledger")
    pending_approvals: int = Field(..., description="Pending approval requests")
    pii_engine: str = Field(..., description="PII detection engine: presidio or regex")
    config_loaded: bool = Field(..., description="Whether config loaded successfully")
    observatory_mode: Optional[dict] = Field(None, description="Observatory mode state")
    security_summary: Optional[dict] = Field(None, description="Security modules summary")
    egress: Optional[dict] = Field(None, description="Egress firewall stats")
    proxies: Optional[dict] = Field(None, description="Proxy subsystem health (http, dns)")
    tracker: Optional[dict] = Field(None, description="Collaborator activity tracker health")
    bots: Optional[dict] = Field(
        None, description="Per-bot inventory: {bot_id: {healthy, image, container}}"
    )


class ApprovalQueueItem(BaseModel):
    """A pending approval request in the queue"""

    request_id: str
    action_type: str
    description: str
    details: dict[str, Any]
    agent_id: str
    submitted_at: str  # ISO 8601
    expires_at: str  # ISO 8601
    status: str  # pending, approved, rejected, expired


# === Internal/Utility Models ===


class RedactionDetail(BaseModel):
    """Individual redaction record"""

    entity_type: str
    start: int
    end: int
    score: float
    replacement: str


class RedactionResult(BaseModel):
    """Result of PII sanitization"""

    sanitized_content: str
    redactions: list[RedactionDetail]
    entity_types_found: list[str]
    # True only when enforcement_action == "block" (mode enforce) and PII at/above
    # the confidence threshold was found; sanitized_content is then a block notice
    # that carries no PII. Defaults False so redact-mode callers are unchanged.
    blocked: bool = False


class AgentTarget(BaseModel):
    """Downstream agent target"""

    name: str
    url: str
    healthy: bool = False
    last_health_check: Optional[str] = None
    content_types: list[str] = Field(default_factory=list)
    tags: list[str] = Field(default_factory=list)
    chat_path: str = "/chat"
    health_path: str = "/health"
    api_key: Optional[str] = Field(default=None, exclude=True)
    chat_model: Optional[str] = None


# === SSH Models ===


class SSHExecRequest(BaseModel):
    """Request to execute an SSH command"""

    host: str = Field(..., max_length=253, description="SSH host name from config")
    command: str = Field(..., max_length=10_000, description="Command to execute")
    timeout: Optional[int] = Field(default=None, description="Timeout in seconds")
    reason: str = Field(default="", max_length=2_000, description="Reason for execution")
    cwd: Optional[str] = Field(
        default=None,
        max_length=4_096,
        description="Working directory on the remote host (absolute path, no shell metacharacters)",
    )


class SSHExecResponse(BaseModel):
    """Response from SSH command execution"""

    request_id: str
    host: str
    command: str
    stdout: str
    stderr: str
    exit_code: int
    duration_seconds: float
    approved_by: str
    timestamp: str
    audit_id: str


class SSHWriteFileRequest(BaseModel):
    """Request to write file content to an allowlisted SSH host.

    Unlike SSHExecRequest, path and content are structured DATA fields —
    they are never concatenated into a shell command string, so the
    shell-metacharacter injection regex in ssh_proxy.proxy.validate_command()
    does not apply and is not invoked for this endpoint. See
    ssh_proxy.proxy.SSHProxy.validate_write_file() / .write_file().
    """

    host: str = Field(..., max_length=253, description="SSH host name from config")
    path: str = Field(
        ...,
        max_length=4_096,
        description="Destination path on the remote host (must resolve under the "
        "approved repo checkout root)",
    )
    content_base64: str = Field(
        ...,
        max_length=700_000,
        description="Base64-encoded file content. Decoded size is capped at ~500KB "
        "by SSHProxy.validate_write_file().",
    )
    reason: str = Field(default="", max_length=2_000, description="Reason for the write")

    @field_validator("path")
    @classmethod
    def path_not_empty(cls, v: str) -> str:
        if not v.strip():
            raise ValueError("path must not be empty")
        return v

    @field_validator("content_base64")
    @classmethod
    def validate_base64(cls, v: str) -> str:
        if not v:
            raise ValueError("content_base64 must not be empty")
        try:
            base64.b64decode(v, validate=True)
        except (binascii.Error, ValueError) as exc:
            raise ValueError(f"content_base64 is not valid base64: {exc}") from exc
        return v


class SSHWriteFileResponse(BaseModel):
    """Response from POST /ssh/write_file.

    success reflects whether the remote write itself succeeded (exit_code
    == 0) — a 200 response can still carry success=False, mirroring how
    SSHExecResponse surfaces a nonzero exit_code without raising an
    HTTPException, so callers can inspect stderr for diagnostics.
    """

    request_id: str
    host: str
    path: str
    success: bool
    bytes_written: int
    exit_code: int
    stderr: str
    duration_seconds: float
    timestamp: str
    audit_id: str


# === Channel Ownership Models (P3) ===


class EmailSendRequest(BaseModel):
    """Request to send an email through the gateway (P3: channel ownership).

    The bot submits this to the gateway instead of calling Gmail directly.
    Gateway validates recipient, scans body for PII, and either approves or
    queues the send for human approval.
    """

    to: str = Field(..., max_length=254, description="Recipient email address")
    subject: str = Field(..., max_length=998, description="Email subject")
    body: str = Field(..., max_length=100_000, description="Email body text")
    is_html: bool = Field(False, description="Send body as HTML (text/html content type)")
    agent_id: str = Field(
        default="",
        max_length=100,
        description="Requesting agent (set by gateway from active bot config)",
    )

    @field_validator("subject")
    @classmethod
    def subject_not_empty(cls, v: str) -> str:
        if not v.strip():
            raise ValueError("subject must not be empty")
        return v

    @field_validator("body")
    @classmethod
    def body_not_empty(cls, v: str) -> str:
        if not v.strip():
            raise ValueError("body must not be empty")
        return v


class EmailSendResponse(BaseModel):
    """Response from POST /email/send."""

    status: str = Field(..., description="approved | queued | blocked")
    sanitized_body: Optional[str] = Field(None, description="Body after PII redaction")
    pii_redacted: bool = Field(False, description="Whether PII was removed from body")
    approval_id: Optional[str] = Field(None, description="Approval queue ID if queued")
    timestamp: str = Field(..., description="ISO 8601 timestamp")
