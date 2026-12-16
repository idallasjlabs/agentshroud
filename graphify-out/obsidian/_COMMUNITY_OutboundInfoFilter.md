---
type: community
members: 23
---

# OutboundInfoFilter

**Members:** 23 nodes

## Members
- [[dot-setup_method()_23]] - code - gateway/tests/test_outbound_filter.py
- [[dot-setup_method()_24]] - code - gateway/tests/test_outbound_filter.py
- [[dot-test_custom_patterns()]] - code - gateway/tests/test_outbound_filter.py
- [[dot-test_initialization_with_config()]] - code - gateway/tests/test_outbound_filter.py
- [[dot-test_monitor_mode()]] - code - gateway/tests/test_outbound_filter.py
- [[dot-test_no_outbound_filter_does_not_unbind()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_outbound_filter_still_escalates_fabricated_notice()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_real_world_agent_responses()]] - code - gateway/tests/test_outbound_filter.py
- [[dot-test_trust_level_overrides()]] - code - gateway/tests/test_outbound_filter.py
- [[dot-test_with_pii_sanitizer_compatibility()]] - code - gateway/tests/test_outbound_filter.py
- [[Integration tests with other security components.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Main outbound information filtering engine. Uses compiled regex patterns to…]] - rationale - gateway/security/outbound_filter.py
- [[OutboundInfoFilter]] - code - gateway/security/outbound_filter.py
- [[Regression filter_result was possibly-unbound in process_outbound when no…]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Set up test fixtures._3]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test adding custom filter patterns.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test filter initializes with custom configuration.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that monitor mode logs but doesn't redact.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that outbound filter works alongside PII sanitizer.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test that trust level overrides work correctly.]] - rationale - gateway/tests/test_outbound_filter.py
- [[Test with realistic agent response patterns.]] - rationale - gateway/tests/test_outbound_filter.py
- [[TestIntegration]] - code - gateway/tests/test_outbound_filter.py
- [[TestOutboundFilterResultBinding]] - code - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OutboundInfoFilter
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_TestOutboundInfoFilter]]
- 6 edges to [[_COMMUNITY_SecurityPipeline]]
- 6 edges to [[_COMMUNITY_outbound_filter.py]]
- 3 edges to [[_COMMUNITY_dot-__init__]]
- 2 edges to [[_COMMUNITY_TestFabricatedSecurityNotice]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_test_e2e_proxy.py]]
- 1 edge to [[_COMMUNITY_AsyncMock]]

## Top bridge nodes
- [[OutboundInfoFilter]] - degree 25, connects to 6 communities
- [[TestOutboundFilterResultBinding]] - degree 8, connects to 2 communities
- [[dot-test_outbound_filter_still_escalates_fabricated_notice()]] - degree 4, connects to 2 communities
- [[TestIntegration]] - degree 5, connects to 1 community
- [[dot-setup_method()_24]] - degree 3, connects to 1 community
