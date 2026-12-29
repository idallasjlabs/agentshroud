---
type: community
members: 45
---

# Community 1608

**Members:** 45 nodes

## Members
- [[.__init__()_32]] - code - gateway/proxy/a2a_proxy.py
- [[.__init__()_33]] - code - gateway/proxy/a2a_proxy.py
- [[.__init__()_146]] - code - gateway/tests/test_a2a_integration.py
- [[._audit()]] - code - gateway/proxy/a2a_proxy.py
- [[._record_trust_violation()]] - code - gateway/proxy/a2a_proxy.py
- [[.close()_6]] - code - gateway/proxy/a2a_proxy.py
- [[.extract_text_for_pii_scan()]] - code - gateway/proxy/a2a_proxy.py
- [[.forward()]] - code - gateway/proxy/a2a_proxy.py
- [[.parse_jsonrpc_request()]] - code - gateway/proxy/a2a_proxy.py
- [[.process_agent_card_request()]] - code - gateway/proxy/a2a_proxy.py
- [[.process_inbound_request()]] - code - gateway/proxy/a2a_proxy.py
- [[.resolve_peer_id()]] - code - gateway/proxy/a2a_proxy.py
- [[A freshly-constructed, un-set result must default to blocked, not     allowed —]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A message with MULTIPLE text parts must not leave a second, unredacted     text]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A2APeerTestDouble]] - code - gateway/tests/test_a2a_integration.py
- [[A2AProxy]] - code - gateway/proxy/a2a_proxy.py
- [[A2AProxyResult]] - code - gateway/proxy/a2a_proxy.py
- [[Any_21]] - code - gateway/proxy/a2a_proxy.py
- [[Flatten an A2A Message's `parts` array to plain text for PII         scanning.]] - rationale - gateway/proxy/a2a_proxy.py
- [[GET .well-knownagent-card.json — never policy-gated (the A2A         spec requ]] - rationale - gateway/proxy/a2a_proxy.py
- [[HermesA2AForwarder]] - code - gateway/proxy/a2a_proxy.py
- [[Minimal JSON-RPC 2.0 responder standing in for a real A2A peer.      Explicitly]] - rationale - gateway/tests/test_a2a_integration.py
- [[Negative control for the SSRF suite above — a genuinely public     callback URL]] - rationale - gateway/tests/test_a2a_integration.py
- [[Parse a JSON-RPC 2.0 A2A request body into methodtask_id         callback_url.]] - rationale - gateway/proxy/a2a_proxy.py
- [[ParsedA2ARequest]] - code - gateway/proxy/a2a_proxy.py
- [[Real HTTP forwarder to Hermes's internal A2A JSON-RPC listener.      Matches the]] - rationale - gateway/proxy/a2a_proxy.py
- [[Record a typed violation against the peer's trust score for the         two A2A-]] - rationale - gateway/proxy/a2a_proxy.py
- [[Resolve peer identity from the Authorization Bearer token.          Never falls]] - rationale - gateway/proxy/a2a_proxy.py
- [[Result of proxying a single inbound A2A request.]] - rationale - gateway/proxy/a2a_proxy.py
- [[Return a copy of raw_body with the first text Part's content replaced     by the]] - rationale - gateway/proxy/a2a_proxy.py
- [[Terminates inbound A2A HTTP requests, enforces policy, forwards.      Usage]] - rationale - gateway/proxy/a2a_proxy.py
- [[_jsonrpc()]] - code - gateway/tests/test_a2a_integration.py
- [[_redact_message_text()]] - code - gateway/proxy/a2a_proxy.py
- [[a2a_proxy.py]] - code - gateway/proxy/a2a_proxy.py
- [[alice legitimately creates a task; bob (a distinct, also-allowlisted     peer) a]] - rationale - gateway/tests/test_a2a_integration.py
- [[test_a2a_integration.py]] - code - gateway/tests/test_a2a_integration.py
- [[test_adversarial_ssrf_callback_bypass_attempts_over_real_http()]] - code - gateway/tests/test_a2a_integration.py
- [[test_adversarial_task_ownership_hijack_attempt_over_real_http()]] - code - gateway/tests/test_a2a_integration.py
- [[test_double_peer()]] - code - gateway/tests/test_a2a_integration.py
- [[test_full_round_trip_allowed_request_reaches_the_peer()]] - code - gateway/tests/test_a2a_integration.py
- [[test_full_round_trip_denied_request_never_reaches_the_peer()]] - code - gateway/tests/test_a2a_integration.py
- [[test_legitimate_callback_url_is_forwarded_over_real_http()]] - code - gateway/tests/test_a2a_integration.py
- [[test_proxy_result_defaults_are_safe()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_redact_message_text_clears_all_text_parts_not_just_the_first()]] - code - gateway/tests/test_a2a_proxy.py
- [[trust_manager()]] - code - gateway/tests/test_a2a_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1608
SORT file.name ASC
```

## Connections to other communities
- 30 edges to [[_COMMUNITY_AgentShroud™ README]]
- 12 edges to [[_COMMUNITY_MCPToolCall]]
- 7 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 2 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 1 edge to [[_COMMUNITY_forward.py]]

## Top bridge nodes
- [[A2AProxy]] - degree 32, connects to 3 communities
- [[A2AProxyResult]] - degree 14, connects to 3 communities
- [[A2APeerTestDouble]] - degree 11, connects to 3 communities
- [[HermesA2AForwarder]] - degree 16, connects to 2 communities
- [[Any_21]] - degree 8, connects to 2 communities