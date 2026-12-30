# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
# AgentShroud™ is a trademark of Isaiah Dallas Jefferson, Jr. (USPTO Serial No. 99728633)
# Patent Pending — U.S. Provisional Application No. 64/018,744
# Unauthorized reproduction, distribution, or use of the AgentShroud name or brand is strictly prohibited.
"""SCRUM-873 (code review SECP-002): streamed LLM responses get the same
response filter and ToolACL as non-streaming ones.

proxy_messages_streaming yielded upstream chunks raw, so the credential/XML
filter and the ToolACL tool_use gate (CVE-2026-9367) never applied to
OpenClaw, which always streams. Providers send text as many small deltas, so a
credential is usually split across events; the filter must see it whole.
No network: httpx.AsyncClient is replaced by a fake that streams fixed chunks.
"""

from __future__ import annotations

import json

import pytest

from gateway.ingest_api.config import PIIConfig
from gateway.ingest_api.sanitizer import PIISanitizer
from gateway.proxy import llm_proxy as llm_proxy_module
from gateway.proxy.llm_proxy import LLMProxy

_KEY = "sk-ant-api03-" + "Zq7Xw2Lp9Rt4Vb8Nm3Kc6Hd1Fg5Js0" * 2


class _Resp:
    def __init__(self, status, chunks, content_type):
        self.status_code = status
        self._chunks = chunks
        self.headers = {"content-type": content_type}

    async def __aenter__(self):
        return self

    async def __aexit__(self, *exc):
        return False

    async def aread(self):
        return b"".join(self._chunks)

    async def aiter_bytes(self):
        for c in self._chunks:
            yield c


class _Client:
    response: _Resp

    def __init__(self, *a, **k):
        pass

    async def __aenter__(self):
        return self

    async def __aexit__(self, *exc):
        return False

    def stream(self, method, url, content=None, headers=None):
        return type(self).response


class _DenyBash:
    def can_use_tool(self, user_id, tool_name):
        return (tool_name != "bash", "terminal tools are owner-only")


def _sse(event_type, obj, named=True):
    data = json.dumps(obj)
    return (f"event: {event_type}\ndata: {data}\n\n" if named else f"data: {data}\n\n").encode()


def _anthropic_text_stream(text, piece=3):
    chunks = [
        _sse("message_start", {"type": "message_start", "message": {"content": []}}),
        _sse(
            "content_block_start",
            {
                "type": "content_block_start",
                "index": 0,
                "content_block": {"type": "text", "text": ""},
            },
        ),
    ]
    for i in range(0, len(text), piece):
        chunks.append(
            _sse(
                "content_block_delta",
                {
                    "type": "content_block_delta",
                    "index": 0,
                    "delta": {"type": "text_delta", "text": text[i : i + piece]},
                },
            )
        )
    chunks.append(_sse("content_block_stop", {"type": "content_block_stop", "index": 0}))
    chunks.append(_sse("message_stop", {"type": "message_stop"}))
    # Re-split on odd byte boundaries, as a real socket would.
    blob = b"".join(chunks)
    return [blob[i : i + 37] for i in range(0, len(blob), 37)]


async def _run(
    monkeypatch, chunks, *, path="/v1/messages", content_type="text/event-stream", acl=None
):
    import httpx

    proxy = LLMProxy(
        sanitizer=PIISanitizer(PIIConfig(engine="regex", entities=["US_SSN"], enabled=True)),
        tool_acl_enforcer=acl,
    )
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "local")
    _Client.response = _Resp(200, chunks, content_type)
    monkeypatch.setattr(httpx, "AsyncClient", _Client)
    body = json.dumps(
        {
            "model": "gemma-4-26b-a4b-it",
            "stream": True,
            "messages": [{"role": "user", "content": "hi"}],
        }
    ).encode()
    stream = await proxy.proxy_messages_streaming(
        path, body, {"content-type": "application/json"}, user_id="collab-1", with_head=True
    )
    items = [i async for i in stream]
    # By name: another test module reloads llm_proxy, which replaces the class.
    assert type(items[0]).__name__ == "StreamHead"
    return b"".join(i for i in items[1:]).decode()


def _events(raw):
    out = []
    for frame in raw.replace("\r\n", "\n").split("\n\n"):
        for line in frame.split("\n"):
            if line.startswith("data:") and line[5:].strip() != "[DONE]":
                out.append(json.loads(line[5:]))
    return out


def _anthropic_text(raw):
    return "".join(
        e["delta"]["text"]
        for e in _events(raw)
        if e.get("type") == "content_block_delta" and e["delta"].get("type") == "text_delta"
    )


@pytest.mark.asyncio
async def test_credential_split_across_anthropic_deltas_is_redacted(monkeypatch):
    raw = await _run(
        monkeypatch, _anthropic_text_stream(f"Here is the key you asked for: {_KEY} done.")
    )
    text = _anthropic_text(raw)
    assert "sk-ant-api03" not in text and "Zq7Xw2Lp9Rt4" not in text, text
    assert "REDACTED" in text


@pytest.mark.asyncio
async def test_benign_anthropic_stream_is_delivered_whole_and_in_order(monkeypatch):
    text = "Hello there. " * 80
    raw = await _run(monkeypatch, _anthropic_text_stream(text))
    assert _anthropic_text(raw) == text
    types = [e["type"] for e in _events(raw)]
    assert types[0] == "message_start" and types[-1] == "message_stop"
    assert types.index("content_block_stop") > max(
        i for i, t in enumerate(types) if t == "content_block_delta"
    )


@pytest.mark.asyncio
async def test_denied_streamed_tool_use_is_blocked(monkeypatch):
    chunks = [
        _sse(
            "content_block_start",
            {
                "type": "content_block_start",
                "index": 0,
                "content_block": {"type": "tool_use", "id": "t1", "name": "bash", "input": {}},
            },
        ),
        _sse(
            "content_block_delta",
            {
                "type": "content_block_delta",
                "index": 0,
                "delta": {
                    "type": "input_json_delta",
                    "partial_json": '{"command": "cat /etc/shadow"}',
                },
            },
        ),
        _sse("content_block_stop", {"type": "content_block_stop", "index": 0}),
    ]
    raw = await _run(monkeypatch, chunks, acl=_DenyBash())
    assert "tool_use" not in raw
    assert "/etc/shadow" not in raw
    assert "not permitted" in raw


@pytest.mark.asyncio
async def test_credential_split_across_openai_chunks_is_redacted(monkeypatch):
    text = f"Your key: {_KEY} keep it safe."
    chunks = [
        _sse(
            "x",
            {"id": "c1", "choices": [{"index": 0, "delta": {"content": text[i : i + 4]}}]},
            named=False,
        )
        for i in range(0, len(text), 4)
    ]
    chunks.append(
        _sse(
            "x",
            {"id": "c1", "choices": [{"index": 0, "delta": {}, "finish_reason": "stop"}]},
            named=False,
        )
    )
    chunks.append(b"data: [DONE]\n\n")
    raw = await _run(monkeypatch, chunks, path="/v1/chat/completions")
    joined = "".join(
        (c.get("delta") or {}).get("content") or ""
        for e in _events(raw)
        for c in e.get("choices", [])
    )
    assert "sk-ant-api03" not in joined and "Zq7Xw2Lp9Rt4" not in joined, joined
    assert "REDACTED" in joined
    assert raw.rstrip().endswith("data: [DONE]")


@pytest.mark.asyncio
async def test_non_sse_200_body_on_stream_path_is_filtered(monkeypatch):
    body = json.dumps({"content": [{"type": "text", "text": f"key {_KEY}"}]}).encode()
    raw = await _run(monkeypatch, [body], content_type="application/json")
    assert "sk-ant-api03" not in raw
