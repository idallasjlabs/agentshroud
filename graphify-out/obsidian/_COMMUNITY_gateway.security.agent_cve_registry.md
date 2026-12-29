---
type: community
members: 5
---

# gateway.security.agent_cve_registry

**Members:** 5 nodes

## Members
- [[.test_all_mapped_layers_exist_in_registry()]] - code - gateway/tests/test_triage_cve_mitigations.py
- [[.test_proactive_only_layers_have_real_gateway_implementation()]] - code - gateway/tests/test_triage_cve_mitigations.py
- [[Every layer the engine can emit must already be used by a mitigated         entr]] - rationale - gateway/tests/test_triage_cve_mitigations.py
- [[Every name in _PROACTIVE_ONLY_LAYERS must be independently proven         wired]] - rationale - gateway/tests/test_triage_cve_mitigations.py
- [[TestDefenseLayerVocabulary]] - code - gateway/tests/test_triage_cve_mitigations.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/gatewaysecurityagent_cve_registry
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_EgressAction]]
- 1 edge to [[_COMMUNITY_Error Index]]
- 1 edge to [[_COMMUNITY_openclawskillsi-crSKILL]]

## Top bridge nodes
- [[TestDefenseLayerVocabulary]] - degree 4, connects to 2 communities
- [[.test_all_mapped_layers_exist_in_registry()]] - degree 3, connects to 1 community