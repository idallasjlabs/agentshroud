---
type: community
members: 29
---

# EgressApprovalQueue

**Members:** 29 nodes

## Members
- [[._time_one_filter()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_agentshroud_name_not_redacted()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_code_block_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_edge_cases()_1]] - code - gateway/tests/test_outbound_filter.py
- [[.test_internal_url_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_monitor_mode()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_multiple_categories()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_partial_xml_tool_tag_is_filtered()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_pattern_overlaps()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_performance()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_private_ip_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_risk_classification()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_tailnet_id_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[.test_tailscale_hostname_filtering()]] - code - gateway/tests/test_outbound_filter.py
- [[AgentShroud brand name must pass through unredacted (Fix C).]] - rationale - gateway/tests/test_outbound_filter.py
- [[Split-fragment XML tags must still be redacted.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test edge cases and boundary conditions.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test filtering with multiple information categories.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test handling of overlapping patterns.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test response risk level classification.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test suite for the outbound information filter.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that Tailscale hostnames are filtered.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that filtering performance is acceptable.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that function_calls XML blocks are filtered.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that internal URLs are filtered.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that monitor mode logs but doesn't redact.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that private IP addresses are filtered.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that tailnet IDs are filtered.]] - rationale - gateway/tests/test_outbound_filter.py
- [[TestOutboundInfoFilter]] - code - gateway/tests/test_outbound_filter.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/EgressApprovalQueue
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_AppleContainerEngine]]
- 2 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_forwarder.py]]
- 1 edge to [[_COMMUNITY_purge_low_value_events()]]
- 1 edge to [[_COMMUNITY_web_config.py]]
- 1 edge to [[_COMMUNITY_USPTO Trademark Application — AgentShroud™]]
- 1 edge to [[_COMMUNITY_ADR-002 Default-Allow Security Philosophy]]
- 1 edge to [[_COMMUNITY_Weather Skill]]
- 1 edge to [[_COMMUNITY_AgentShroud™ — OpenClaw Local-Model Tool-Use Ins]]
- 1 edge to [[_COMMUNITY_Dockerfile — Bot (OpenClaw)]]
- 1 edge to [[_COMMUNITY_tool_result_injection.py]]
- 1 edge to [[_COMMUNITY_AgentShroud v0.8.0 — 25-Domain Prompt Injection]]
- 1 edge to [[_COMMUNITY_TestMinimalConfig]]
- 1 edge to [[_COMMUNITY_Post-v1.0.0 — Deferred]]
- 1 edge to [[_COMMUNITY_notion]]
- 1 edge to [[_COMMUNITY_SSH Config]]
- 1 edge to [[_COMMUNITY_LVGL KAWAII FACE]]
- 1 edge to [[_COMMUNITY_Findings]]
- 1 edge to [[_COMMUNITY_Add information filtering to prevent agent self-]]

## Top bridge nodes
- [[TestOutboundInfoFilter]] - degree 35, connects to 19 communities
- [[.test_monitor_mode()]] - degree 3, connects to 1 community