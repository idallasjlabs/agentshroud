---
type: community
members: 12
---

# AgentShroud: Enterprise Governance for Autonomou

**Members:** 12 nodes

## Members
- [[.test_returns_latest_sbom()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_none_for_empty_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_returns_none_when_no_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_two_when_sbom_present()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_zero_when_empty_sbom_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[.test_zero_when_no_sbom_dir()]] - code - gateway/tests/test_scanner_integration.py
- [[Return the latest SBOM (Software Bill of Materials) as parsed JSON.]] - rationale - gateway/security/scanner_integration.py
- [[Score domain 3 Supply Chain (0-5).      0=no SBOM, 2=SBOM exists, 3=SBOM has pa]] - rationale - gateway/security/scanner_integration.py
- [[TestGetSbom]] - code - gateway/tests/test_scanner_integration.py
- [[TestScoreSupplyChain]] - code - gateway/tests/test_scanner_integration.py
- [[_score_supply_chain()]] - code - gateway/security/scanner_integration.py
- [[get_sbom()]] - code - gateway/security/scanner_integration.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_Enterprise_Governance_for_Autonomou
SORT file.name ASC
```

## Connections to other communities
- 2 edges to [[_COMMUNITY_TestOpProxyEndpoint]]
- 2 edges to [[_COMMUNITY_ADR-006 Multi-Runtime Container Support]]
- 1 edge to [[_COMMUNITY_app_main.c]]
- 1 edge to [[_COMMUNITY_.scan()]]
- 1 edge to [[_COMMUNITY_Community 2069]]
- 1 edge to [[_COMMUNITY_Mac App Discovery Skill]]

## Top bridge nodes
- [[_score_supply_chain()]] - degree 8, connects to 3 communities
- [[get_sbom()]] - degree 7, connects to 2 communities
- [[TestGetSbom]] - degree 4, connects to 1 community
- [[TestScoreSupplyChain]] - degree 4, connects to 1 community
- [[.test_returns_none_when_no_dir()]] - degree 3, connects to 1 community