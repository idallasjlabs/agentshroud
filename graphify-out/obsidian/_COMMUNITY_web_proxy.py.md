---
type: community
members: 12
---

# web_proxy.py

**Members:** 12 nodes

## Members
- [[.test_five_clean_and_fresh()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_five_optimal()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_four_with_zero_highs()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_max_capped_at_five()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_one_when_only_sbom_exists()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_three_with_sbom_trivy_no_criticals_but_has_highs()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_zero_when_nothing_present()]] - code - gateway/tests/test_scorecard_scoring.py
- [[.test_zero_without_sbom()]] - code - gateway/tests/test_scorecard_scoring.py
- [[Like _mock_dir_with_files but mtime is now (fresh).]] - rationale - gateway/tests/test_scorecard_scoring.py
- [[TestScoreImageIntegrity_1]] - code - gateway/tests/test_scorecard_scoring.py
- [[_mock_dir_with_fresh_files()]] - code - gateway/tests/test_scorecard_scoring.py
- [[_mock_missing_dir()]] - code - gateway/tests/test_scorecard_scoring.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/web_proxypy
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_test_claude_via_openai_path.py]]
- 3 edges to [[_COMMUNITY_mcp_config.py]]
- 2 edges to [[_COMMUNITY_Hermes — Podcast Production Orchestrator]]
- 2 edges to [[_COMMUNITY_TestTrivySummary]]
- 1 edge to [[_COMMUNITY_test_v1_models_synthetic.py]]
- 1 edge to [[_COMMUNITY_TestScoreContainerHardening]]

## Top bridge nodes
- [[_mock_dir_with_fresh_files()]] - degree 8, connects to 4 communities
- [[_mock_missing_dir()]] - degree 6, connects to 3 communities
- [[TestScoreImageIntegrity_1]] - degree 7, connects to 1 community
- [[.test_one_when_only_sbom_exists()]] - degree 3, connects to 1 community
- [[.test_three_with_sbom_trivy_no_criticals_but_has_highs()]] - degree 2, connects to 1 community