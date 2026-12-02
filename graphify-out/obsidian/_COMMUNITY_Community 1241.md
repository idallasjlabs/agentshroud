---
type: community
members: 10
---

# Community 1241

**Members:** 10 nodes

## Members
- [[._blocking_prompt_guard()]] - code - gateway/tests/test_pipeline_unit.py
- [[._passthrough_pii()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_full_trust_tool_result_injection_audited_not_blocked()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_standard_trust_tool_result_injection_is_blocked()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_untrusted_tool_result_injection_is_blocked()]] - code - gateway/tests/test_pipeline_unit.py
- [[FULL-trust owner response scan runs, detection audited, delivery NOT blocked.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[STANDARD-trust source also blocked — only FULL bypasses the block.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Step 1.76 PromptGuard tool-result scan must respect user_trust_level.…]] - rationale - gateway/tests/test_pipeline_unit.py
- [[TestPromptGuardToolResultTrustGate]] - code - gateway/tests/test_pipeline_unit.py
- [[UNTRUSTED source tool-result injection scan blocks as before (CVE-2026-31045).]] - rationale - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_1241
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_Community 7]]
- 3 edges to [[_COMMUNITY_Community 6]]
- 3 edges to [[_COMMUNITY_Community 149]]
- 2 edges to [[_COMMUNITY_Community 208]]
- 1 edge to [[_COMMUNITY_Community 27]]

## Top bridge nodes
- [[TestPromptGuardToolResultTrustGate]] - degree 10, connects to 2 communities
- [[._passthrough_pii()_1]] - degree 7, connects to 2 communities
- [[.test_full_trust_tool_result_injection_audited_not_blocked()]] - degree 6, connects to 2 communities
- [[.test_standard_trust_tool_result_injection_is_blocked()]] - degree 6, connects to 2 communities
- [[.test_untrusted_tool_result_injection_is_blocked()]] - degree 6, connects to 2 communities