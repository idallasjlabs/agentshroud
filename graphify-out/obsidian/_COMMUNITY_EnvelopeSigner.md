---
type: community
members: 50
---

# EnvelopeSigner

**Members:** 50 nodes

## Members
- [[dot-__init__()_26]] - code - gateway/inbound_edge/facades.py
- [[dot-__init__()_27]] - code - gateway/inbound_edge/facades.py
- [[dot-__init__()_28]] - code - gateway/security/instruction_envelope.py
- [[dot-_age_hours()]] - code - gateway/inbound_edge/facades.py
- [[dot-_parse()]] - code - gateway/inbound_edge/facades.py
- [[dot-run()]] - code - gateway/inbound_edge/facades.py
- [[dot-run()_1]] - code - gateway/inbound_edge/facades.py
- [[dot-run()_2]] - code - gateway/inbound_edge/facades.py
- [[Any_11]] - code
- [[End-to-end through the real wiring with the default URL, lab_search must not…]] - rationale - gateway/tests/test_edge_facades.py
- [[EnvelopeSigner]] - code - gateway/security/instruction_envelope.py
- [[HermesDelegate]] - code - gateway/inbound_edge/facades.py
- [[PkeStatus]] - code - gateway/inbound_edge/facades.py
- [[Proxy for lab_search's call to SearXNG. The egress proxy controls internet…]] - rationale - gateway/inbound_edge/service.py
- [[Return ``(content, source)`` if ``wrapped`` is intact and correctly signed.]] - rationale - gateway/security/instruction_envelope.py
- [[Return ``content`` wrapped and signed as untrusted third-party input.]] - rationale - gateway/security/instruction_envelope.py
- [[Signed Instruction Envelopes — C46 Wraps instructions and tool results in HMAC-…]] - rationale - gateway/security/instruction_envelope.py
- [[Signs and verifies InstructionEnvelopes. Usage signer = EnvelopeSigner() env…]] - rationale - gateway/security/instruction_envelope.py
- [[Tests for EnvelopeSigner (C46 — Signed Instruction Envelopes).]] - rationale - gateway/tests/test_instruction_envelope.py
- [[The signed descriptor says freshness per feed — a stale feed (e.g. a GitHub…]] - rationale - gateway/tests/test_edge_facades.py
- [[_defang()]] - code - gateway/security/instruction_envelope.py
- [[_id()]] - code - gateway/tests/test_untrusted_envelope.py
- [[_searxng_proxy()]] - code - gateway/inbound_edge/service.py
- [[datetime_1]] - code
- [[facades.py]] - code - gateway/inbound_edge/facades.py
- [[fixture_25]] - code
- [[handler()]] - code - gateway/tests/test_edge_facades.py
- [[handler()_1]] - code - gateway/tests/test_edge_facades.py
- [[handler()_2]] - code - gateway/tests/test_edge_facades.py
- [[handler()_3]] - code - gateway/tests/test_edge_facades.py
- [[instruction_envelope.py]] - code - gateway/security/instruction_envelope.py
- [[parametrize_6]] - code
- [[signer()]] - code - gateway/tests/test_instruction_envelope.py
- [[test_delegate_wraps_task_as_untrusted_and_targets_restricted_profile()]] - code - gateway/tests/test_edge_facades.py
- [[test_edge_facades.py]] - code - gateway/tests/test_edge_facades.py
- [[test_embedded_delimiters_are_neutralised()]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_instruction_envelope.py]] - code - gateway/tests/test_instruction_envelope.py
- [[test_lab_search_queries_fixed_endpoint_and_trims()]] - code - gateway/tests/test_edge_facades.py
- [[test_lab_search_reaches_internal_searxng_without_the_connect_only_proxy()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_freshness_is_none_without_dated_episodes()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_reports_broken_feed_without_raising()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_reports_freshness_the_descriptor_promises()]] - code - gateway/tests/test_edge_facades.py
- [[test_pke_status_summary_and_per_feed()]] - code - gateway/tests/test_edge_facades.py
- [[test_searxng_proxy_direct_only_for_internal_container_names()]] - code - gateway/tests/test_edge_facades.py
- [[test_signature_verifies_and_detects_tampering()]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_source_is_sanitised()]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_untrusted_envelope.py]] - code - gateway/tests/test_untrusted_envelope.py
- [[test_wrapped_content_is_delimited_and_labelled()]] - code - gateway/tests/test_untrusted_envelope.py
- [[unwrap_untrusted()]] - code - gateway/security/instruction_envelope.py
- [[wrap_untrusted()]] - code - gateway/security/instruction_envelope.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EnvelopeSigner
SORT file.name ASC
```

## Connections to other communities
- 13 edges to [[_COMMUNITY_EdgeStore]]
- 10 edges to [[_COMMUNITY_InstructionEnvelope]]
- 9 edges to [[_COMMUNITY_test_edge_fuzz.py]]
- 4 edges to [[_COMMUNITY_TestEnvelopeSigner]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_lifespan]]

## Top bridge nodes
- [[EnvelopeSigner]] - degree 34, connects to 6 communities
- [[test_edge_facades.py]] - degree 17, connects to 2 communities
- [[instruction_envelope.py]] - degree 12, connects to 2 communities
- [[HermesDelegate]] - degree 10, connects to 2 communities
- [[facades.py]] - degree 10, connects to 2 communities
