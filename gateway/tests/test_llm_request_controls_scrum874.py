# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""SCRUM-874 (code review SECP-003), the parts that do not depend on the
credential-derived identity of SCRUM-869:

- the LLM-path PII scan let the request through when it raised;
- a middleware exception also let it through;
- only plain user text was scanned: tool results and system prompts reached
  the provider unscanned.
"""

from __future__ import annotations

import pytest

from gateway.ingest_api.config import PIIConfig
from gateway.ingest_api.sanitizer import PIISanitizer
from gateway.proxy.llm_proxy import LLMProxy

_SSN = "123-45-6789"


def _proxy(**kw) -> LLMProxy:
    return LLMProxy(
        sanitizer=PIISanitizer(PIIConfig(engine="regex", entities=["US_SSN"], enabled=True)), **kw
    )


class _BrokenSanitizer:
    async def sanitize(self, text):
        raise RuntimeError("presidio down")


class _BrokenMiddleware:
    async def process_request(self, request_data, source):
        raise RuntimeError("middleware crashed")


@pytest.mark.asyncio
async def test_pii_scan_error_withholds_the_text():
    proxy = LLMProxy(sanitizer=_BrokenSanitizer())
    out = await proxy._scan_inbound(f"my ssn is {_SSN}", user_id="u1")
    assert _SSN not in out
    assert "AGENTSHROUD" in out


@pytest.mark.asyncio
async def test_middleware_error_blocks_the_text():
    proxy = _proxy(middleware_manager=_BrokenMiddleware())
    out = await proxy._scan_inbound("hello there", user_id="collab-1")
    assert out.startswith("[MESSAGE BLOCKED BY AGENTSHROUD")


@pytest.mark.asyncio
async def test_anthropic_tool_result_and_system_are_redacted():
    data = {
        "system": f"Operator note: customer SSN {_SSN}",
        "messages": [
            {
                "role": "user",
                "content": [
                    {
                        "type": "tool_result",
                        "tool_use_id": "t1",
                        "content": f"row: alice, {_SSN}",
                    },
                    {
                        "type": "tool_result",
                        "tool_use_id": "t2",
                        "content": [{"type": "text", "text": f"ssn={_SSN}"}],
                    },
                ],
            }
        ],
    }
    await _proxy()._scan_request_data(data, user_id="u1")
    blob = repr(data)
    assert _SSN not in blob, blob


@pytest.mark.asyncio
async def test_anthropic_system_block_list_is_redacted():
    data = {
        "system": [{"type": "text", "text": f"ssn {_SSN}"}],
        "messages": [{"role": "user", "content": "hi"}],
    }
    await _proxy()._scan_request_data(data, user_id="u1")
    assert _SSN not in repr(data)


@pytest.mark.asyncio
async def test_openai_system_and_tool_messages_are_redacted():
    data = {
        "messages": [
            {"role": "system", "content": f"ssn {_SSN}"},
            {"role": "user", "content": "look it up"},
            {"role": "tool", "tool_call_id": "c1", "content": f"found {_SSN}"},
        ]
    }
    await _proxy()._scan_request_data(data, user_id="u1")
    assert _SSN not in repr(data), repr(data)
    assert data["messages"][1]["content"] == "look it up"
