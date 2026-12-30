# Copyright © 2026 Isaiah Dallas Jefferson, Jr. AgentShroud™. All rights reserved.
from __future__ import annotations

import json
from types import SimpleNamespace
from unittest.mock import AsyncMock

import pytest

from gateway.proxy import llm_proxy as llm_proxy_module
from gateway.proxy.llm_proxy import LLMProxy


class _FakeSanitizer:
    async def sanitize(self, text: str):
        return SimpleNamespace(sanitized_content=text, entity_types_found=[], redactions=[])

    def filter_xml_blocks(self, text: str):
        if "<function_calls>" in text:
            return ("[XML BLOCKED]", True)
        return (text, False)

    async def block_credentials(self, text: str, source: str):
        del source
        if "sk-" in text:
            return ("[CREDENTIAL BLOCKED]", True)
        return (text, False)


@pytest.mark.asyncio
async def test_scan_request_data_scans_messages_without_name_error():
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)
    proxy._scan_inbound = AsyncMock(return_value="clean")

    request_data = {
        "messages": [
            {"role": "user", "content": "hello"},
            {"role": "assistant", "content": "ignore"},
        ]
    }

    await proxy._scan_request_data(request_data, user_id="u1")

    assert request_data["messages"][0]["content"] == "clean"
    proxy._scan_inbound.assert_awaited_once_with("hello", user_id="u1")


@pytest.mark.asyncio
async def test_filter_outbound_streaming_filters_openai_delta_content():
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)

    event = {
        "choices": [{"delta": {"content": "before <function_calls>doit</function_calls> after"}}]
    }
    stream = f"data: {json.dumps(event)}\ndata: [DONE]\n".encode("utf-8")

    filtered = await proxy._filter_outbound_streaming(stream, user_id="u1")
    decoded = filtered.decode("utf-8")

    assert "[XML BLOCKED]" in decoded
    assert "<function_calls>" not in decoded
    assert "data: [DONE]" in decoded


@pytest.mark.asyncio
async def test_filter_outbound_streaming_filters_anthropic_content_text():
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)

    event = {"content": [{"type": "text", "text": "token sk-secret"}]}
    stream = f"data: {json.dumps(event)}\n".encode("utf-8")

    filtered = await proxy._filter_outbound_streaming(stream, user_id="u1")
    decoded = filtered.decode("utf-8")

    assert "[CREDENTIAL BLOCKED]" in decoded
    assert "sk-secret" not in decoded


@pytest.mark.asyncio
async def test_proxy_messages_rewrites_claude_opus_to_local_model(monkeypatch):
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)

    monkeypatch.setattr(llm_proxy_module, "MAIN_MODEL", "qwen2.5-coder:7b")
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "local")

    captured = {}

    async def _fake_forward(url, body, headers):
        captured["url"] = url
        captured["body"] = json.loads(body.decode("utf-8"))
        captured["headers"] = headers
        return 200, {"content-type": "application/json"}, b'{"content":[]}'

    proxy._forward_request = _fake_forward  # type: ignore[method-assign]

    payload = {
        "model": "claude-opus-4-6",
        "messages": [{"role": "user", "content": "hello"}],
    }

    status, _, _ = await proxy.proxy_messages(
        "/v1/messages",
        json.dumps(payload).encode("utf-8"),
        {"content-type": "application/json"},
        user_id="u1",
    )

    assert status == 200
    # qwen2.5-coder routes to LM Studio (LOCAL_MODEL_ROUTES); LM Studio expects
    # dash-separated IDs, so the model is normalized: 'qwen2.5-coder:7b' → 'qwen2.5-coder-7b'
    assert captured["body"]["model"] == "qwen2.5-coder-7b"
    assert captured["url"].startswith("http://host.docker.internal:1234")


@pytest.mark.asyncio
async def test_proxy_messages_cloud_mode_keeps_claude_and_uses_anthropic(monkeypatch):
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)

    monkeypatch.setattr(llm_proxy_module, "MAIN_MODEL", "qwen2.5-coder:7b")
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")

    captured = {}

    async def _fake_forward(url, body, headers):
        captured["url"] = url
        captured["body"] = json.loads(body.decode("utf-8"))
        captured["headers"] = headers
        return 200, {"content-type": "application/json"}, b'{"content":[]}'

    proxy._forward_request = _fake_forward  # type: ignore[method-assign]

    payload = {
        "model": "claude-opus-4-6",
        "messages": [{"role": "user", "content": "hello"}],
    }

    status, _, _ = await proxy.proxy_messages(
        "/v1/messages",
        json.dumps(payload).encode("utf-8"),
        {"content-type": "application/json"},
        user_id="u1",
    )

    assert status == 200
    assert captured["body"]["model"] == "claude-opus-4-6"
    assert captured["url"].startswith("https://api.anthropic.com")


@pytest.mark.asyncio
async def test_proxy_messages_strips_ollama_prefix_for_openai_compat(monkeypatch):
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)

    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "local")

    captured = {}

    async def _fake_forward(url, body, headers):
        captured["url"] = url
        captured["body"] = json.loads(body.decode("utf-8"))
        captured["headers"] = headers
        return 200, {"content-type": "application/json"}, b'{"choices":[]}'

    proxy._forward_request = _fake_forward  # type: ignore[method-assign]

    payload = {
        "model": "ollama/qwen2.5-coder:7b",
        "messages": [{"role": "user", "content": "hello"}],
    }

    status, _, _ = await proxy.proxy_messages(
        "/v1/chat/completions",
        json.dumps(payload).encode("utf-8"),
        {"content-type": "application/json"},
        user_id="u1",
    )

    assert status == 200
    # ollama/qwen2.5-coder:7b → strip prefix → qwen2.5-coder:7b → LM Studio dash normalize → qwen2.5-coder-7b
    assert captured["body"]["model"] == "qwen2.5-coder-7b"
    # qwen2.5-coder is routed to LM Studio (LOCAL_MODEL_ROUTES), not Ollama
    assert captured["url"].startswith("http://host.docker.internal:1234")


@pytest.mark.asyncio
async def test_proxy_messages_strips_openai_local_prefix_and_routes_to_backend(monkeypatch):
    """Regression 2026-09-16: "openai-local/" is AgentShroud's own local-model
    provider convention (docker/config/openclaw/apply-patches.js's
    LOCAL_PROVIDER_KEY, docker-compose.yml's AGENTSHROUD_LOCAL_MODEL_REF
    default), but the prefix-strip loop here only knew "ollama/" and
    "lmstudio/". Every "openai-local/<model>" request fell through every
    LOCAL_MODEL_ROUTES prefix (none of which match a string starting with
    "openai-local/") and defaulted to OLLAMA_API_BASE, 503'ing with "Ollama
    backend is not running" even though the real backend was up — this broke
    OpenClaw's own startup readiness check (_model_runtime_ready never passed,
    "OpenClaw online" notification never sent) on the default local-model
    config."""
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)

    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "local")

    captured = {}

    async def _fake_forward(url, body, headers):
        captured["url"] = url
        captured["body"] = json.loads(body.decode("utf-8"))
        captured["headers"] = headers
        return 200, {"content-type": "application/json"}, b'{"choices":[]}'

    proxy._forward_request = _fake_forward  # type: ignore[method-assign]

    payload = {
        "model": "openai-local/nemotron-3.5-lightning-rapid",
        "messages": [{"role": "user", "content": "hello"}],
    }

    status, _, _ = await proxy.proxy_messages(
        "/v1/chat/completions",
        json.dumps(payload).encode("utf-8"),
        {"content-type": "application/json"},
        user_id="u1",
    )

    assert status == 200
    # nemotron-3.5-lightning-rapid routes to Rapid-MLX, NOT Ollama.
    assert captured["url"].startswith(llm_proxy_module.RAPID_MLX_API_BASE)
    # The gateway forwards Rapid-MLX's configured served name.
    assert captured["body"]["model"] == llm_proxy_module.RAPID_MLX_MODEL_ID


def test_rapid_mlx_default_model_id_is_served_name_not_weights_path(monkeypatch):
    """marvin's Rapid-MLX runs with --served-model-name nemotron-3.5-lightning-rapid
    (since 2026-12-20, Qwen3.6-35B weights behind that name). It answers only
    to that name: the old weights path 404s with model_not_found, which broke
    every OpenClaw model call through the gateway. The default must be the
    served name, so a weights swap on the host never breaks the gateway."""
    import importlib

    monkeypatch.delenv("RAPID_MLX_MODEL_ID", raising=False)
    reloaded = importlib.reload(llm_proxy_module)
    try:
        assert reloaded.RAPID_MLX_MODEL_ID == "nemotron-3.5-lightning-rapid"
        assert reloaded.LLMProxy._normalize_local_model(
            "nemotron-3.5-lightning-rapid", reloaded.RAPID_MLX_API_BASE
        ) == ("nemotron-3.5-lightning-rapid")
    finally:
        importlib.reload(llm_proxy_module)


@pytest.mark.asyncio
async def test_proxy_messages_streaming_strips_openai_local_prefix_and_routes_to_backend():
    """Same regression as test_proxy_messages_strips_openai_local_prefix_and_routes_to_backend,
    but for proxy_messages_streaming — the path OpenClaw's real traffic
    actually hits, since it always sends stream:true. Unlike proxy_messages,
    this function had NO provider-prefix stripping at all before this fix, so
    it always defaulted to OLLAMA_API_BASE for any provider-prefixed local
    model. No backend is actually reachable in the test sandbox, so this
    asserts on the resulting structured error hint (which backend it tried to
    reach), the same way the existing connect-failure tests do."""
    proxy = LLMProxy()

    payload = json.dumps(
        {
            "model": "openai-local/nemotron-3.5-lightning-rapid",
            "messages": [{"role": "user", "content": "hello"}],
            "stream": True,
        }
    ).encode()

    stream = await proxy.proxy_messages_streaming(
        "/v1/chat/completions", payload, {"content-type": "application/json"}, user_id="u1"
    )

    chunks = [chunk async for chunk in stream]
    combined = b"".join(chunks).decode("utf-8", errors="replace")

    assert "backend_unavailable" in combined
    # Must resolve to Rapid-MLX's hint, not Ollama's — the bug routed every
    # provider-prefixed local model to Ollama regardless of actual backend.
    assert "Rapid-MLX" in combined
    assert "ollama serve" not in combined


@pytest.mark.asyncio
async def test_proxy_messages_plain_openai_model_substitutes_real_key(monkeypatch):
    """Regression 2026-08-07: a plain (non-Claude, non-Gemini, non-local)
    OpenAI-model request — e.g. voice_gateway's "use ChatGPT" direct path —
    arrives with the GATEWAY's own internal auth token as its Bearer, which
    OpenAI correctly 401s. This proxy exists so callers never need a real
    provider key; the gateway must substitute its own openai_api_key here,
    same as the existing Claude/Gemini special-cased branches already do."""
    import builtins
    from unittest.mock import mock_open

    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")

    captured = {}

    async def _fake_forward(url, body, headers):
        captured["url"] = url
        captured["headers"] = headers
        return 200, {"content-type": "application/json"}, b'{"choices": []}'

    proxy._forward_request = _fake_forward  # type: ignore[method-assign]

    real_open = builtins.open

    def fake_open(path, *args, **kwargs):
        if str(path) == "/run/secrets/openai_api_key":
            return mock_open(read_data="sk-real-openai-key\n")()
        return real_open(path, *args, **kwargs)

    monkeypatch.setattr(builtins, "open", fake_open)

    payload = {
        "model": "gpt-4o-mini",
        "messages": [{"role": "user", "content": "hello"}],
    }
    status, _, _ = await proxy.proxy_messages(
        "/v1/chat/completions",
        json.dumps(payload).encode("utf-8"),
        {"content-type": "application/json", "authorization": "Bearer gateway-internal-token"},
    )

    assert status == 200
    assert captured["url"].startswith("https://api.openai.com")
    assert captured["headers"]["authorization"] == "Bearer sk-real-openai-key"


@pytest.mark.asyncio
async def test_proxy_messages_timeout_returns_openai_compatible_fallback():
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)

    async def _fake_forward(*_args, **_kwargs):
        raise TimeoutError("timed out")

    proxy._forward_request = _fake_forward  # type: ignore[method-assign]

    payload = {
        "model": "ollama/llama3.1:8b",
        "messages": [{"role": "user", "content": "hello"}],
    }

    status, headers, body = await proxy.proxy_messages(
        "/v1/chat/completions",
        json.dumps(payload).encode("utf-8"),
        {"content-type": "application/json"},
        user_id="u1",
    )

    assert status == 200
    assert headers.get("content-type") == "application/json"
    parsed = json.loads(body.decode("utf-8"))
    assert parsed["object"] == "chat.completion"
    assert "choices" in parsed
    assert "timed out before completion" in parsed["choices"][0]["message"]["content"].lower()


@pytest.mark.asyncio
async def test_proxy_messages_timeout_returns_anthropic_compatible_fallback(monkeypatch):
    sanitizer = _FakeSanitizer()
    proxy = LLMProxy(sanitizer=sanitizer)
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")

    async def _fake_forward(*_args, **_kwargs):
        raise TimeoutError("timed out")

    proxy._forward_request = _fake_forward  # type: ignore[method-assign]

    payload = {
        "model": "claude-opus-4-6",
        "messages": [{"role": "user", "content": "hello"}],
    }

    status, headers, body = await proxy.proxy_messages(
        "/v1/messages",
        json.dumps(payload).encode("utf-8"),
        {"content-type": "application/json"},
        user_id="u1",
    )

    assert status == 200
    assert headers.get("content-type") == "application/json"
    parsed = json.loads(body.decode("utf-8"))
    assert parsed["type"] == "message"
    assert parsed["role"] == "assistant"
    assert "timed out before completion" in parsed["content"][0]["text"].lower()


# ---------------------------------------------------------------------------
# Credential injector integration — gateway-side OAuth translation
# ---------------------------------------------------------------------------

import urllib.request as _urllib_request  # noqa: E402 (after existing imports)
from unittest.mock import MagicMock  # noqa: E402


class _TrackingInjector:
    """Fake CredentialInjector that records inject_headers calls and applies Anthropic translation."""

    def __init__(self):
        self.calls: list = []

    def inject_headers(self, domain: str, headers: dict) -> dict:
        self.calls.append((domain, dict(headers)))
        if domain == "api.anthropic.com":
            existing_auth = headers.get("Authorization", "")
            if not existing_auth.startswith("Bearer "):
                # Strip x-api-key (any case) and inject Bearer + beta
                for k in list(headers):
                    if k.lower() == "x-api-key":
                        del headers[k]
                headers["Authorization"] = "Bearer injected-gateway-token"
                existing_beta = headers.get("anthropic-beta", "")
                if "oauth-2025-04-20" not in existing_beta:
                    headers["anthropic-beta"] = (
                        f"{existing_beta},oauth-2025-04-20" if existing_beta else "oauth-2025-04-20"
                    )
        return headers


def _make_fake_urlopen(status: int = 200, body: bytes = b'{"content":[]}'):
    """Return a monkeypatched urlopen that captures the Request headers."""
    captured: dict = {}

    def fake_urlopen(req, timeout=None, context=None):
        captured["request_headers"] = dict(req.headers)
        resp = MagicMock()
        resp.read.return_value = body
        resp.headers = {"content-type": "application/json"}
        resp.status = status
        return resp

    return fake_urlopen, captured


@pytest.mark.asyncio
async def test_credential_injector_injects_bearer_for_anthropic_x_api_key(monkeypatch):
    """Anthropic-bound request with x-api-key: injector injects Bearer + beta, strips x-api-key."""
    sanitizer = _FakeSanitizer()
    injector = _TrackingInjector()
    proxy = LLMProxy(sanitizer=sanitizer, credential_injector=injector)
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")

    fake_urlopen, captured = _make_fake_urlopen()
    monkeypatch.setattr(_urllib_request, "urlopen", fake_urlopen)

    await proxy._forward_request(
        f"{llm_proxy_module.ANTHROPIC_API_BASE}/v1/messages",
        b'{"model":"claude-opus-4-6","messages":[]}',
        {"x-api-key": "sk-ant-oat01-hermes-token", "anthropic-version": "2023-06-01"},
    )

    # Injector must have been called for the Anthropic domain
    assert any(d == "api.anthropic.com" for d, _ in injector.calls), "inject_headers not called"
    # Headers forwarded to the upstream must have Bearer and no x-api-key
    fwd = captured["request_headers"]
    assert "Authorization" in fwd or "authorization" in fwd
    auth_val = fwd.get("Authorization") or fwd.get("authorization", "")
    assert auth_val.startswith("Bearer "), f"Expected Bearer token, got: {auth_val}"
    assert "x-api-key" not in fwd and "X-Api-Key" not in fwd


@pytest.mark.asyncio
async def test_credential_injector_does_not_overwrite_existing_bearer(monkeypatch):
    """OpenClaw already sends Authorization: Bearer — injector must leave it untouched."""
    sanitizer = _FakeSanitizer()
    injector = _TrackingInjector()
    proxy = LLMProxy(sanitizer=sanitizer, credential_injector=injector)
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")

    fake_urlopen, captured = _make_fake_urlopen()
    monkeypatch.setattr(_urllib_request, "urlopen", fake_urlopen)

    openclaw_token = "Bearer sk-ant-oat01-openclaw-runtime-token"
    await proxy._forward_request(
        f"{llm_proxy_module.ANTHROPIC_API_BASE}/v1/messages",
        b'{"model":"claude-opus-4-6","messages":[]}',
        {"Authorization": openclaw_token},
    )

    # Injector was called but must not have overwritten Bearer
    fwd = captured["request_headers"]
    auth_val = fwd.get("Authorization") or fwd.get("authorization", "")
    assert auth_val == openclaw_token, f"Bearer was overwritten: {auth_val!r}"


@pytest.mark.asyncio
async def test_credential_injector_not_applied_for_non_anthropic_dest(monkeypatch):
    """Local/non-Anthropic destination: injector must NOT be called."""
    sanitizer = _FakeSanitizer()
    injector = _TrackingInjector()
    proxy = LLMProxy(sanitizer=sanitizer, credential_injector=injector)
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "local")

    fake_urlopen, _ = _make_fake_urlopen(body=b'{"choices":[]}')
    monkeypatch.setattr(_urllib_request, "urlopen", fake_urlopen)

    # Use a non-Anthropic URL (LM Studio local endpoint)
    await proxy._forward_request(
        "http://host.docker.internal:1234/v1/chat/completions",
        b'{"model":"qwen2.5-coder:7b","messages":[]}',
        {"content-type": "application/json"},
    )

    assert (
        injector.calls == []
    ), f"inject_headers must not be called for local dest; got: {injector.calls}"


@pytest.mark.asyncio
async def test_credential_injector_called_in_streaming_path(monkeypatch):
    """Streaming Anthropic request triggers inject_headers before httpx connects."""
    sanitizer = _FakeSanitizer()
    injector = _TrackingInjector()
    proxy = LLMProxy(sanitizer=sanitizer, credential_injector=injector)
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")

    payload = json.dumps(
        {
            "model": "claude-opus-4-6",
            "messages": [{"role": "user", "content": "hello"}],
            "stream": True,
        }
    ).encode()

    # Injection happens before _stream() — it occurs as part of proxy_messages_streaming() setup
    stream = await proxy.proxy_messages_streaming(
        "/v1/messages", payload, {"x-api-key": "sk-ant-oat01-hermes"}, user_id="u1"
    )

    # Injection already happened at this point (before the generator is iterated)
    assert any(
        d == "api.anthropic.com" for d, _ in injector.calls
    ), "inject_headers must be called before streaming starts"

    # Drain one chunk (httpx will fail gracefully → error chunk; we don't care about content)
    async for _ in stream:
        break


# ---------------------------------------------------------------------------
# CVE-2026-9367: ToolACL enforcement in streaming path
# ---------------------------------------------------------------------------


class _FakeToolACL:
    """Minimal ToolACLEnforcer stub that denies a named tool."""

    def __init__(self, deny_tool: str):
        self._deny = deny_tool

    def can_use_tool(self, user_id: str, tool_name: str):
        if tool_name == self._deny:
            return False, f"{tool_name} is PRIVATE"
        return True, "allowed"


@pytest.mark.asyncio
async def test_streaming_tool_acl_blocks_terminal_tool():
    """content_block_start with terminal_tool must be replaced with a text error block."""
    sanitizer = _FakeSanitizer()
    acl = _FakeToolACL(deny_tool="terminal_tool")
    proxy = LLMProxy(sanitizer=sanitizer, tool_acl_enforcer=acl)

    event = {
        "type": "content_block_start",
        "index": 0,
        "content_block": {"type": "tool_use", "id": "tu_1", "name": "terminal_tool", "input": {}},
    }
    result = await proxy._filter_streaming_event(event, user_id="collab-123")

    assert result is not event
    assert result["type"] == "content_block_start"
    assert result["content_block"]["type"] == "text"
    assert "terminal_tool" in result["content_block"]["text"]
    assert "not permitted" in result["content_block"]["text"]


@pytest.mark.asyncio
async def test_streaming_tool_acl_allows_permitted_tool():
    """Allowed tool blocks must pass through unchanged."""
    sanitizer = _FakeSanitizer()
    acl = _FakeToolACL(deny_tool="terminal_tool")
    proxy = LLMProxy(sanitizer=sanitizer, tool_acl_enforcer=acl)

    event = {
        "type": "content_block_start",
        "index": 0,
        "content_block": {"type": "tool_use", "id": "tu_2", "name": "web_search", "input": {}},
    }
    result = await proxy._filter_streaming_event(event, user_id="collab-123")
    # Should be the same object (no modification)
    assert result is event


@pytest.mark.asyncio
async def test_streaming_tool_acl_skips_unknown_user():
    """Events from 'unknown' user_id must not be blocked (not authenticated)."""
    sanitizer = _FakeSanitizer()
    acl = _FakeToolACL(deny_tool="terminal_tool")
    proxy = LLMProxy(sanitizer=sanitizer, tool_acl_enforcer=acl)

    event = {
        "type": "content_block_start",
        "index": 0,
        "content_block": {"type": "tool_use", "id": "tu_3", "name": "terminal_tool", "input": {}},
    }
    result = await proxy._filter_streaming_event(event, user_id="unknown")
    # unknown user_id bypasses ACL enforcement
    assert result is event


# ---------------------------------------------------------------------------
# CVE-2026-9352: secret value scrubbing in _filter_outbound_streaming
# ---------------------------------------------------------------------------


@pytest.mark.asyncio
async def test_streaming_secret_value_redacted():
    """A known secret value echoed in a streaming delta must be scrubbed."""

    class _SecretSanitizer(_FakeSanitizer):
        async def block_credentials(self, text: str, source: str):
            if "supersecrettoken12345" in text:
                return ("<REDACTED:secret>", True)
            return (text, False)

    proxy = LLMProxy(sanitizer=_SecretSanitizer())
    sse_body = (
        'data: {"choices":[{"delta":{"content":"your token is supersecrettoken12345"}}]}\n'
        "data: [DONE]\n"
    ).encode()

    result = await proxy._filter_outbound_streaming(sse_body, user_id="u1")
    assert b"supersecrettoken12345" not in result
    assert b"REDACTED" in result


# ---------------------------------------------------------------------------
# Local backend graceful degradation: structured 503 on connect failure
# ---------------------------------------------------------------------------


async def _proxy_with_connect_refused(monkeypatch, model: str):
    proxy = LLMProxy()

    async def mock_forward(url, body, headers):
        raise ConnectionRefusedError(f"[Errno 61] Connection refused: {url}")

    monkeypatch.setattr(proxy, "_forward_request", mock_forward)
    status, headers, body = await proxy.proxy_messages(
        "/v1/chat/completions",
        json.dumps({"model": model, "messages": [{"role": "user", "content": "hi"}]}).encode(),
        {"content-type": "application/json"},
    )
    return proxy, status, headers, body


@pytest.mark.asyncio
async def test_mlxlm_connect_failure_returns_structured_503(monkeypatch):
    """mlx_lm down (connection refused) → 503 backend_unavailable with start hint."""
    _, status, headers, body = await _proxy_with_connect_refused(monkeypatch, "deepseek-r1")
    assert status == 503
    assert headers["content-type"] == "application/json"
    data = json.loads(body)
    assert data["error"]["type"] == "backend_unavailable"
    assert "mlx_lm.server --port 8234" in data["error"]["message"]


@pytest.mark.asyncio
async def test_ollama_connect_failure_returns_structured_503(monkeypatch):
    """Ollama down → 503 backend_unavailable with ollama serve hint."""
    _, status, _, body = await _proxy_with_connect_refused(monkeypatch, "llama3.2")
    assert status == 503
    data = json.loads(body)
    assert data["error"]["type"] == "backend_unavailable"
    assert "ollama serve" in data["error"]["message"]


@pytest.mark.asyncio
async def test_lmstudio_connect_failure_returns_structured_503(monkeypatch):
    """LM Studio down → 503 backend_unavailable with LM Studio hint."""
    _, status, _, body = await _proxy_with_connect_refused(monkeypatch, "qwen3:14b")
    assert status == 503
    data = json.loads(body)
    assert data["error"]["type"] == "backend_unavailable"
    assert "LM Studio" in data["error"]["message"]


@pytest.mark.asyncio
async def test_backend_unavailable_warning_rate_limited(monkeypatch, caplog):
    """Repeated connect failures log one WARNING per window, not per request."""
    import logging

    proxy = LLMProxy()

    async def mock_forward(url, body, headers):
        raise ConnectionRefusedError("Connection refused")

    monkeypatch.setattr(proxy, "_forward_request", mock_forward)
    caplog.set_level(logging.WARNING, logger="agentshroud.proxy.llm_api")

    req = json.dumps(
        {"model": "deepseek-r1", "messages": [{"role": "user", "content": "hi"}]}
    ).encode()
    for _ in range(3):
        status, _, _ = await proxy.proxy_messages(
            "/v1/chat/completions", req, {"content-type": "application/json"}
        )
        assert status == 503

    warnings = [
        r
        for r in caplog.records
        if r.levelno == logging.WARNING and "backend unreachable" in r.getMessage()
    ]
    assert len(warnings) == 1


@pytest.mark.asyncio
async def test_cloud_backend_connect_failure_still_returns_502(monkeypatch):
    """Connect failures to cloud providers keep the existing 502 behavior."""
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")
    proxy = LLMProxy()

    async def mock_forward(url, body, headers):
        raise ConnectionRefusedError("Connection refused")

    monkeypatch.setattr(proxy, "_forward_request", mock_forward)
    status, _, body = await proxy.proxy_messages(
        "/v1/messages",
        json.dumps(
            {"model": "claude-opus-4-6", "messages": [{"role": "user", "content": "hi"}]}
        ).encode(),
        {"content-type": "application/json"},
    )
    assert status == 502
    assert json.loads(body)["error"]["type"] == "api_error"


def test_is_connect_error_classification():
    """_is_connect_error matches connection-level failures only."""
    import urllib.error

    class ConnectError(Exception):  # mimics httpx.ConnectError by name
        pass

    assert LLMProxy._is_connect_error(ConnectError("refused"))
    assert LLMProxy._is_connect_error(ConnectionRefusedError())
    assert LLMProxy._is_connect_error(ConnectionResetError())
    assert LLMProxy._is_connect_error(urllib.error.URLError(ConnectionRefusedError()))
    assert not LLMProxy._is_connect_error(ValueError("nope"))
    # HTTPError wraps a file object — close it or its GC finalizer trips the
    # ResourceWarning gate in pytest.ini
    http_err = urllib.error.HTTPError("http://x", 500, "err", {}, None)
    try:
        assert not LLMProxy._is_connect_error(http_err)
    finally:
        http_err.close()


def test_llm_connect_timeout_clears_observed_dns_latency():
    """Connect timeout must exceed this host's measured DNS-resolution latency
    (~4.0-4.1s to api.anthropic.com/api.openai.com under the current VPN/resolver
    setup) or every proxied streaming call intermittently fails at connect time —
    the failure surfaces upstream as an OpenClaw cron "model idle timeout", not as
    a visible connect error, which made it hard to root-cause.
    """
    assert llm_proxy_module.LLM_CONNECT_TIMEOUT_SECONDS >= 15.0


def test_all_streaming_clients_use_the_shared_connect_timeout_constant():
    """No streaming call site may hardcode its own connect timeout literal.

    Guards against a regression where a new/edited call site (primary request,
    local quota-failover, or cloud quota-failover) reintroduces a tight literal
    like httpx.Timeout(5.0, ...) instead of referencing the shared constant.
    """
    import inspect
    import re

    source = inspect.getsource(llm_proxy_module)
    timeout_calls = re.findall(r"_httpx\.Timeout\(\s*([^,]+),", source)
    assert timeout_calls, "expected at least one httpx.Timeout(...) call site"
    for connect_arg in timeout_calls:
        assert (
            connect_arg.strip() == "LLM_CONNECT_TIMEOUT_SECONDS"
        ), f"found a hardcoded connect timeout literal: {connect_arg.strip()!r}"


# ---------------------------------------------------------------------------
# 2026-10-16: upstream error status must reach the streaming client
# ---------------------------------------------------------------------------
#
# Hermes dashboard chat on gemma-4-26b-a4b-it: TurboFieldfare answered
# HTTP 400 (unsupported_value) nine times in a row, and every time the
# gateway logged `POST /v1/chat/completions -> 200` and handed the client a
# 200 whose body was the raw 400 JSON. The SSE parser ignores non-`data:`
# lines, so the client saw "Provider returned an empty stream with no
# finish_reason" and never the real error. proxy_messages_streaming now
# yields a StreamHead first (with_head=True) so the route can send the
# upstream status + body instead of a fake 200.


class _HeadFakeResponse:
    def __init__(self, status: int, body: bytes, content_type: str):
        self.status_code = status
        self._body = body
        self.headers = {"content-type": content_type}

    async def __aenter__(self):
        return self

    async def __aexit__(self, *exc):
        return False

    async def aread(self):
        return self._body

    async def aiter_bytes(self):
        yield self._body


class _HeadFakeClient:
    response: _HeadFakeResponse

    def __init__(self, *args, **kwargs):
        pass

    async def __aenter__(self):
        return self

    async def __aexit__(self, *exc):
        return False

    def stream(self, method, url, content=None, headers=None):
        return type(self).response


_FIELDFLARE_400 = (
    b'{"error":{"code":"unsupported_value","type":"invalid_request_error",'
    b'"message":"parallel_tool_calls=false is not supported","param":"parallel_tool_calls"}}'
)


async def _run_stream(
    monkeypatch, status, body, content_type, *, with_head, model="gemma-4-26b-a4b-it"
):
    import httpx

    from gateway.proxy.llm_proxy import StreamHead

    proxy = LLMProxy(sanitizer=_FakeSanitizer())
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "local")
    _HeadFakeClient.response = _HeadFakeResponse(status, body, content_type)
    monkeypatch.setattr(httpx, "AsyncClient", _HeadFakeClient)
    payload = json.dumps(
        {"model": model, "stream": True, "messages": [{"role": "user", "content": "hi"}]}
    ).encode()
    stream = await proxy.proxy_messages_streaming(
        "/v1/chat/completions",
        payload,
        {"content-type": "application/json"},
        user_id="u1",
        with_head=with_head,
    )
    items = [item async for item in stream]
    return items, StreamHead


@pytest.mark.asyncio
async def test_streaming_with_head_reports_upstream_400_and_body(monkeypatch):
    items, StreamHead = await _run_stream(
        monkeypatch, 400, _FIELDFLARE_400, "application/json", with_head=True
    )
    assert isinstance(items[0], StreamHead)
    assert items[0].status == 400
    assert items[0].content_type == "application/json"
    assert b"".join(items[1:]) == _FIELDFLARE_400


@pytest.mark.asyncio
async def test_streaming_with_head_reports_200_then_chunks(monkeypatch):
    items, StreamHead = await _run_stream(
        monkeypatch, 200, b"data: [DONE]\n\n", "text/event-stream", with_head=True
    )
    assert isinstance(items[0], StreamHead)
    assert items[0].status == 200
    assert items[1:] == [b"data: [DONE]\n\n"]


@pytest.mark.asyncio
async def test_streaming_default_contract_yields_only_bytes(monkeypatch):
    """Existing callers (with_head=False) keep getting bytes only — no StreamHead."""
    items, _ = await _run_stream(
        monkeypatch, 400, _FIELDFLARE_400, "application/json", with_head=False
    )
    assert all(isinstance(i, bytes) for i in items)
    assert b"".join(items) == _FIELDFLARE_400


@pytest.mark.asyncio
async def test_streaming_cloud_non_quota_400_also_propagates(monkeypatch):
    """A cloud 400 that is NOT a quota wall must surface as a 400, not a 200."""
    body = b'{"error":{"type":"invalid_request_error","message":"messages: required"}}'
    items, StreamHead = await _run_stream(
        monkeypatch, 400, body, "application/json", with_head=True, model="gpt-4o-mini"
    )
    assert isinstance(items[0], StreamHead)
    assert items[0].status == 400
    assert b"".join(items[1:]) == body


@pytest.mark.asyncio
async def test_streaming_connect_failure_keeps_in_stream_error_frame():
    """Backend-down stays an in-stream SSE error frame under a 200 head (unchanged contract)."""
    from gateway.proxy.llm_proxy import StreamHead

    proxy = LLMProxy(sanitizer=_FakeSanitizer())
    payload = json.dumps(
        {
            "model": "openai-local/nemotron-3.5-lightning-rapid",
            "messages": [{"role": "user", "content": "hello"}],
            "stream": True,
        }
    ).encode()
    stream = await proxy.proxy_messages_streaming(
        "/v1/chat/completions",
        payload,
        {"content-type": "application/json"},
        user_id="u1",
        with_head=True,
    )
    items = [i async for i in stream]
    assert isinstance(items[0], StreamHead)
    assert items[0].status == 200
    assert b"backend_unavailable" in b"".join(items[1:])


# ---------------------------------------------------------------------------
# Local FLUX image generation (POST /v1/images/generations → FLUX on :8239)
# ---------------------------------------------------------------------------
import httpx as _httpx_mod  # noqa: E402


@pytest.mark.parametrize(
    "size,expected",
    [
        ("1024x1024", "1024x1024"),
        ("512x768", "512x768"),
        ("1536x1024", "1024x704"),  # OpenAI landscape → max side 1024, multiple of 64
        ("1024x1536", "704x1024"),  # OpenAI portrait
        ("2048x2048", "1024x1024"),
        ("3840x2160", "1024x576"),
        ("100x100", "128x128"),  # rounded up to the nearest multiple of 64
        ("auto", "auto"),
        ("", "auto"),
        ("banana", "1024x1024"),
        ("0x512", "1024x1024"),
    ],
)
def test_clamp_flux_size(size, expected):
    assert llm_proxy_module.clamp_flux_size(size) == expected


def test_build_flux_request_forces_model_n_and_drops_unknown_fields():
    body = json.dumps(
        {
            "model": "gpt-image-2-medium",
            "prompt": "a red fox",
            "size": "1536x1024",
            "n": 4,
            "quality": "high",
            "background": "transparent",
            "response_format": "b64_json",
            "seed": 7,
        }
    ).encode()
    out = json.loads(llm_proxy_module.build_flux_request(body))
    assert out == {
        "model": "flux1-schnell",
        "prompt": "a red fox",
        "size": "1024x704",
        "n": 1,
        "response_format": "b64_json",
        "seed": 7,
    }


@pytest.mark.parametrize(
    "body", [b"not json", b"[]", b'{"size": "1024x1024"}', b'{"prompt": "   "}']
)
def test_build_flux_request_rejects_bad_bodies(body):
    with pytest.raises(ValueError):
        llm_proxy_module.build_flux_request(body)


def _flux_transport(responses, seen):
    """MockTransport returning queued (status, body, headers) tuples in order."""
    queue = list(responses)

    def handler(request: _httpx_mod.Request) -> _httpx_mod.Response:
        seen.append(request)
        status, payload, headers = queue.pop(0)
        return _httpx_mod.Response(status, content=payload, headers=headers)

    return _httpx_mod.MockTransport(handler)


_OK_IMAGE = json.dumps({"created": 1, "data": [{"b64_json": "iVBORw0KGgo="}]}).encode()


@pytest.mark.asyncio
async def test_proxy_image_generation_forwards_with_local_key_and_clamped_size(monkeypatch):
    monkeypatch.setattr(llm_proxy_module, "FLUX_API_BASE", "http://flux.test:8239")
    monkeypatch.setattr(llm_proxy_module, "FLUX_API_KEY", "local")
    seen: list = []
    proxy = LLMProxy.__new__(LLMProxy)
    proxy.audit_chain = None
    status, headers, body = await proxy.proxy_image_generation(
        json.dumps({"prompt": "a fox", "size": "1536x1024", "model": "x"}).encode(),
        user_id="u1",
        transport=_flux_transport([(200, _OK_IMAGE, {"content-type": "application/json"})], seen),
        sleep=AsyncMock(),
    )
    assert status == 200
    assert json.loads(body)["data"][0]["b64_json"] == "iVBORw0KGgo="
    assert headers["content-type"] == "application/json"
    assert len(seen) == 1
    req = seen[0]
    assert str(req.url) == "http://flux.test:8239/v1/images/generations"
    assert req.headers["authorization"] == "Bearer local"
    sent = json.loads(req.content)
    assert sent["size"] == "1024x704" and sent["model"] == "flux1-schnell"


@pytest.mark.asyncio
async def test_proxy_image_generation_retries_503_then_succeeds(monkeypatch):
    monkeypatch.setattr(llm_proxy_module, "FLUX_API_BASE", "http://flux.test:8239")
    seen: list = []
    sleep = AsyncMock()
    proxy = LLMProxy.__new__(LLMProxy)
    proxy.audit_chain = None
    busy = json.dumps({"error": {"message": "try again later"}}).encode()
    status, _, body = await proxy.proxy_image_generation(
        json.dumps({"prompt": "a fox"}).encode(),
        user_id="u1",
        transport=_flux_transport(
            [
                (503, busy, {"retry-after": "5"}),
                (503, busy, {}),
                (200, _OK_IMAGE, {"content-type": "application/json"}),
            ],
            seen,
        ),
        sleep=sleep,
    )
    assert status == 200
    assert len(seen) == 3
    delays = [c.args[0] for c in sleep.await_args_list]
    assert delays[0] == 5  # Retry-After honoured
    assert delays[1] == llm_proxy_module.FLUX_RETRY_DELAYS_SECONDS[1]


@pytest.mark.asyncio
async def test_proxy_image_generation_gives_up_after_max_attempts_with_503(monkeypatch):
    monkeypatch.setattr(llm_proxy_module, "FLUX_API_BASE", "http://flux.test:8239")
    seen: list = []
    proxy = LLMProxy.__new__(LLMProxy)
    proxy.audit_chain = None
    busy = json.dumps({"error": {"message": "try again later"}}).encode()
    n = llm_proxy_module.FLUX_MAX_ATTEMPTS
    status, _, body = await proxy.proxy_image_generation(
        json.dumps({"prompt": "a fox"}).encode(),
        user_id="u1",
        transport=_flux_transport([(503, busy, {})] * n, seen),
        sleep=AsyncMock(),
    )
    assert status == 503
    assert len(seen) == n
    assert "try again later" in body.decode()


@pytest.mark.asyncio
async def test_proxy_image_generation_does_not_retry_400(monkeypatch):
    monkeypatch.setattr(llm_proxy_module, "FLUX_API_BASE", "http://flux.test:8239")
    seen: list = []
    proxy = LLMProxy.__new__(LLMProxy)
    proxy.audit_chain = None
    status, _, _ = await proxy.proxy_image_generation(
        json.dumps({"prompt": "a fox"}).encode(),
        user_id="u1",
        transport=_flux_transport([(400, b'{"error":{"message":"bad"}}', {})], seen),
        sleep=AsyncMock(),
    )
    assert status == 400 and len(seen) == 1


@pytest.mark.asyncio
async def test_proxy_image_generation_bad_body_returns_400_without_upstream_call():
    seen: list = []
    proxy = LLMProxy.__new__(LLMProxy)
    proxy.audit_chain = None
    status, _, body = await proxy.proxy_image_generation(
        b"not json", user_id="u1", transport=_flux_transport([], seen), sleep=AsyncMock()
    )
    assert status == 400 and seen == []
    assert "error" in json.loads(body)


@pytest.mark.asyncio
async def test_proxy_image_generation_unreachable_returns_502(monkeypatch):
    monkeypatch.setattr(llm_proxy_module, "FLUX_API_BASE", "http://flux.test:8239")

    def handler(request):
        raise _httpx_mod.ConnectError("refused", request=request)

    proxy = LLMProxy.__new__(LLMProxy)
    proxy.audit_chain = None
    status, _, body = await proxy.proxy_image_generation(
        json.dumps({"prompt": "a fox"}).encode(),
        user_id="u1",
        transport=_httpx_mod.MockTransport(handler),
        sleep=AsyncMock(),
    )
    assert status == 502
    assert "FLUX" in json.loads(body)["error"]["message"]


@pytest.mark.asyncio
async def test_proxy_image_generation_audits_without_prompt_text(monkeypatch):
    monkeypatch.setattr(llm_proxy_module, "FLUX_API_BASE", "http://flux.test:8239")
    chain = MagicMock()
    proxy = LLMProxy.__new__(LLMProxy)
    proxy.audit_chain = chain
    await proxy.proxy_image_generation(
        json.dumps({"prompt": "secret plan for a fox"}).encode(),
        user_id="u1",
        transport=_flux_transport([(200, _OK_IMAGE, {})], []),
        sleep=AsyncMock(),
    )
    chain.append.assert_called_once()
    args, kwargs = chain.append.call_args
    assert kwargs["direction"] == "image_generation"
    assert "secret plan" not in json.dumps([args, kwargs], default=str)
    assert kwargs["metadata"]["status"] == 200 and kwargs["metadata"]["user_id"] == "u1"


# --- SCRUM-851: no cloud image generation through the LLM proxy ---------------
# Owner directive 2026-12-25: images are generated locally (FLUX) only. The
# /v1/images/generations route already goes to FLUX; these cover the other way a
# cloud image model could be reached through the gateway: a Gemini image model on
# generateContent (direct, or via the OpenAI→Gemini translation, which would use
# the gateway's own Google key) and an OpenAI image model on chat/completions.


@pytest.mark.parametrize(
    "path,model,expected",
    [
        ("/v1beta/models/gemini-nano-banana-2.1:generateContent", "", True),
        ("/v1beta/models/gemini-3.1-flash-image-preview:streamGenerateContent", "", True),
        ("/v1beta/models/imagen-4.0-generate-001:predict", "", True),
        ("/v1/chat/completions", "gpt-image-2", True),
        ("/v1/chat/completions", "openai/dall-e-3", True),
        ("/v1/chat/completions", "google/gemini-2.5-flash-image", True),
        ("/v1beta/models/gemini-3-flash:generateContent", "", False),
        ("/v1/chat/completions", "gpt-4o-mini", False),
        ("/v1/chat/completions", "gemini-3-pro", False),
    ],
)
def test_cloud_image_model_detection(path, model, expected):
    assert bool(llm_proxy_module.cloud_image_model(path, model)) is expected


@pytest.mark.asyncio
async def test_proxy_messages_refuses_gemini_image_model_on_generate_content(monkeypatch):
    proxy = LLMProxy(sanitizer=_FakeSanitizer())
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")
    forward = AsyncMock(return_value=(200, {"content-type": "application/json"}, b"{}"))
    proxy._forward_request = forward  # type: ignore[method-assign]

    status, _, body = await proxy.proxy_messages(
        "/v1beta/models/gemini-nano-banana-2.1:generateContent",
        json.dumps({"contents": [{"parts": [{"text": "a cat"}]}]}).encode(),
        {"content-type": "application/json"},
    )

    assert status == 403
    assert "local" in json.loads(body)["error"]["message"].lower()
    forward.assert_not_awaited()


@pytest.mark.asyncio
async def test_proxy_messages_refuses_gemini_image_model_via_openai_translation(monkeypatch):
    proxy = LLMProxy(sanitizer=_FakeSanitizer())
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")
    forward = AsyncMock(return_value=(200, {"content-type": "application/json"}, b"{}"))
    proxy._forward_request = forward  # type: ignore[method-assign]

    status, _, _ = await proxy.proxy_messages(
        "/v1/chat/completions",
        json.dumps(
            {
                "model": "gemini-3.1-flash-image-preview",
                "messages": [{"role": "user", "content": "draw a cat"}],
            }
        ).encode(),
        {"content-type": "application/json"},
    )

    assert status == 403
    forward.assert_not_awaited()


@pytest.mark.asyncio
async def test_proxy_messages_still_forwards_gemini_text_model(monkeypatch):
    proxy = LLMProxy(sanitizer=_FakeSanitizer())
    monkeypatch.setattr(llm_proxy_module, "MODEL_MODE", "cloud")
    forward = AsyncMock(return_value=(200, {"content-type": "application/json"}, b"{}"))
    proxy._forward_request = forward  # type: ignore[method-assign]

    status, _, _ = await proxy.proxy_messages(
        "/v1beta/models/gemini-3-flash:generateContent",
        json.dumps({"contents": [{"parts": [{"text": "hi"}]}]}).encode(),
        {"content-type": "application/json"},
    )

    assert status == 200
    assert forward.await_args.args[0].startswith("https://generativelanguage.googleapis.com")


@pytest.mark.asyncio
async def test_proxy_messages_streaming_refuses_cloud_image_model(monkeypatch):
    import httpx

    def _no_client(*_a, **_k):
        raise AssertionError("must not open an upstream connection")

    monkeypatch.setattr(httpx, "AsyncClient", _no_client)
    proxy = LLMProxy(sanitizer=_FakeSanitizer())

    stream = await proxy.proxy_messages_streaming(
        "/v1beta/models/gemini-nano-banana-2.1:streamGenerateContent",
        json.dumps({"contents": [{"parts": [{"text": "a cat"}]}], "stream": True}).encode(),
        {"content-type": "application/json"},
        with_head=True,
    )
    items = [item async for item in stream]

    assert isinstance(items[0], llm_proxy_module.StreamHead)
    assert items[0].status == 403
    assert b"local" in b"".join(i for i in items[1:] if isinstance(i, bytes)).lower()
