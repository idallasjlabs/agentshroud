# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""SCRUM-875 (code review SECP-004, COR-P-002): outbound encoded PII.

The outbound EncodingDetector ran after the PII and outbound filters and then
replaced the reply with the decoded text, so base64- or hex-encoded PII went
out in clear and was never rescanned. A reply that merely contained benign
encoded data was also rewritten to its decoded form.

Now the decoded text is rescanned by the same filters. If they redact
anything, the redacted decoded text is delivered (never the encoded original);
otherwise the reply is delivered unchanged. No network, no sleeps.
"""

from __future__ import annotations

import base64

import pytest

from gateway.ingest_api.config import PIIConfig
from gateway.ingest_api.sanitizer import PIISanitizer
from gateway.proxy.pipeline import SecurityPipeline
from gateway.security.encoding_detector import EncodingDetector

_SSN = "123-45-6789"
_EMAIL = "alice.secret@example.com"


def _pipeline() -> SecurityPipeline:
    return SecurityPipeline(
        pii_sanitizer=PIISanitizer(
            PIIConfig(engine="regex", entities=["US_SSN", "EMAIL_ADDRESS"], enabled=True)
        ),
        encoding_detector=EncodingDetector(),
    )


def _b64(text: str) -> str:
    return base64.b64encode(text.encode()).decode()


@pytest.mark.asyncio
@pytest.mark.parametrize(
    "secret", [f"The customer SSN is {_SSN} on file", f"Contact {_EMAIL} for access"]
)
async def test_base64_encoded_pii_comes_out_redacted(secret):
    blob = _b64(secret)
    result = await _pipeline().process_outbound(f"Here you go: {blob}", agent_id="default")
    out = result.sanitized_message
    assert _SSN not in out and _EMAIL not in out, out
    assert blob not in out, "the encoded original must not be delivered either"
    assert result.encoding_detections, "the encoded segment should still be reported"
    assert result.pii_redaction_count >= 1


@pytest.mark.asyncio
async def test_hex_encoded_pii_comes_out_redacted():
    blob = f"The customer SSN is {_SSN} on file".encode().hex()
    result = await _pipeline().process_outbound(f"Payload: {blob}", agent_id="default")
    assert _SSN not in result.sanitized_message
    assert blob not in result.sanitized_message


@pytest.mark.asyncio
async def test_benign_encoded_reply_is_delivered_unchanged():
    reply = f"Your config token is {_b64('just an ordinary harmless sentence here')}"
    result = await _pipeline().process_outbound(reply, agent_id="default")
    assert result.sanitized_message == reply
    assert not result.blocked
