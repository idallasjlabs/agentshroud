---
type: community
members: 24
---

# ContainerEngine

**Members:** 24 nodes

## Members
- [[.__init__()_32]] - code - gateway/proxy/a2a_proxy.py
- [[._audit()]] - code - gateway/proxy/a2a_proxy.py
- [[._record_trust_violation()]] - code - gateway/proxy/a2a_proxy.py
- [[.extract_text_for_pii_scan()]] - code - gateway/proxy/a2a_proxy.py
- [[.forward()]] - code - gateway/proxy/a2a_proxy.py
- [[.parse_jsonrpc_request()]] - code - gateway/proxy/a2a_proxy.py
- [[.process_agent_card_request()]] - code - gateway/proxy/a2a_proxy.py
- [[.process_inbound_request()]] - code - gateway/proxy/a2a_proxy.py
- [[.resolve_peer_id()]] - code - gateway/proxy/a2a_proxy.py
- [[A freshly-constructed, un-set result must default to blocked, not     allowed —]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A message with MULTIPLE text parts must not leave a second, unredacted     text]] - rationale - gateway/tests/test_a2a_proxy.py
- [[A2APolicyEngine]] - code - gateway/proxy/a2a_proxy.py
- [[A2AProxyResult]] - code - gateway/proxy/a2a_proxy.py
- [[Any_21]] - code - gateway/proxy/a2a_proxy.py
- [[Flatten an A2A Message's `parts` array to plain text for PII         scanning.]] - rationale - gateway/proxy/a2a_proxy.py
- [[GET .well-knownagent-card.json — never policy-gated (the A2A         spec requ]] - rationale - gateway/proxy/a2a_proxy.py
- [[Parse a JSON-RPC 2.0 A2A request body into methodtask_id         callback_url.]] - rationale - gateway/proxy/a2a_proxy.py
- [[Record a typed violation against the peer's trust score for the         two A2A-]] - rationale - gateway/proxy/a2a_proxy.py
- [[Resolve peer identity from the Authorization Bearer token.          Never falls]] - rationale - gateway/proxy/a2a_proxy.py
- [[Result of proxying a single inbound A2A request.]] - rationale - gateway/proxy/a2a_proxy.py
- [[Return a copy of raw_body with the first text Part's content replaced     by the]] - rationale - gateway/proxy/a2a_proxy.py
- [[_redact_message_text()]] - code - gateway/proxy/a2a_proxy.py
- [[test_proxy_result_defaults_are_safe()]] - code - gateway/tests/test_a2a_proxy.py
- [[test_redact_message_text_clears_all_text_parts_not_just_the_first()]] - code - gateway/tests/test_a2a_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ContainerEngine
SORT file.name ASC
```

## Connections to other communities
- 16 edges to [[_COMMUNITY_AgentShroud™ README]]
- 6 edges to [[_COMMUNITY_MCPToolCall]]
- 4 edges to [[_COMMUNITY_wakeword.c]]
- 3 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_forward.py]]

## Top bridge nodes
- [[A2AProxyResult]] - degree 14, connects to 4 communities
- [[Any_21]] - degree 8, connects to 3 communities
- [[A2APolicyEngine]] - degree 4, connects to 3 communities
- [[.parse_jsonrpc_request()]] - degree 6, connects to 2 communities
- [[._audit()]] - degree 5, connects to 2 communities