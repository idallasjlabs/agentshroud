---
type: community
members: 11
---

# Skill: UX Expert (UX)

**Members:** 11 nodes

## Members
- [[.process_outbound()_1]] - code - gateway/tests/test_e2e_proxy.py
- [[Configure egress filter to block a domain — verify denied.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[Mock OpenClaw response containing PII — verify stripped.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[Verify allowed domains pass egress check.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[Verify both inbound and outbound are in audit chain.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[Verify pipeline statistics are tracked correctly.]] - rationale - gateway/tests/test_e2e_proxy.py
- [[test_egress_allowed_domain()]] - code - gateway/tests/test_e2e_proxy.py
- [[test_egress_blocked()]] - code - gateway/tests/test_e2e_proxy.py
- [[test_inbound_outbound_both_audited()]] - code - gateway/tests/test_e2e_proxy.py
- [[test_outbound_pii_stripped()]] - code - gateway/tests/test_e2e_proxy.py
- [[test_pipeline_stats()]] - code - gateway/tests/test_e2e_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Skill_UX_Expert_UX
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 1 edge to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_triage-cve-mitigations.py]]

## Top bridge nodes
- [[test_inbound_outbound_both_audited()]] - degree 5, connects to 2 communities
- [[.process_outbound()_1]] - degree 6, connects to 1 community
- [[test_pipeline_stats()]] - degree 4, connects to 1 community
- [[test_egress_blocked()]] - degree 3, connects to 1 community
- [[test_outbound_pii_stripped()]] - degree 3, connects to 1 community