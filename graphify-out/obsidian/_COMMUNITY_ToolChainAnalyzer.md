---
type: community
members: 23
---

# ToolChainAnalyzer

**Members:** 23 nodes

## Members
- [[dot-add_alert_callback()_2]] - code - gateway/security/tool_chain_analyzer.py
- [[dot-analyzer()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[dot-analyzer()_1]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[dot-analyzer()_2]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[dot-approve_pending_call()]] - code - gateway/security/tool_chain_analyzer.py
- [[dot-test_custom_patterns()_1]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[dot-test_disabled_analyzer()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[dot-test_legitimate_file_path_passes()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[dot-test_shell_bleed_bypass_blocked()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[dot-test_tool_chain_analyzer_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[Add a callback function for chain detection alerts.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Approve a pending tool call that required approval. Args session_id Session…]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Create a ToolChainAnalyzer instance for testing.]] - rationale - gateway/tests/test_tool_chain_analyzer.py
- [[Main tool chain analysis engine. Tracks sequences of tool calls and identifies…]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Test loading custom patterns from configuration.]] - rationale - gateway/tests/test_tool_chain_analyzer.py
- [[Test that disabled analyzer allows all calls.]] - rationale - gateway/tests/test_tool_chain_analyzer.py
- [[TestShellBleedPatterns]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[ToolChainAnalyzer]] - code - gateway/security/tool_chain_analyzer.py
- [[Verify expanded _PARAM_INJECTION_PATTERNS catch piped-interpreter and heredoc…]] - rationale - gateway/tests/test_tool_chain_analyzer.py
- [[callable_1]] - code
- [[fixture_139]] - code
- [[parametrize_34]] - code
- [[tool_chain_analyzer()]] - code - gateway/tests/test_tool_chain_analyzer.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/ToolChainAnalyzer
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_dot-analyze_tool_call]]
- 5 edges to [[_COMMUNITY_tool_chain_analyzer.py]]
- 4 edges to [[_COMMUNITY_Any]]
- 3 edges to [[_COMMUNITY_TestToolChainAnalyzer]]
- 3 edges to [[_COMMUNITY_ChainPattern]]
- 2 edges to [[_COMMUNITY_TestParamSanitization]]
- 2 edges to [[_COMMUNITY_TestReversibilityScoring]]
- 2 edges to [[_COMMUNITY_FileSandbox]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_deep_security_test]]
- 1 edge to [[_COMMUNITY_PIIConfig]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]

## Top bridge nodes
- [[ToolChainAnalyzer]] - degree 34, connects to 12 communities
- [[TestShellBleedPatterns]] - degree 6, connects to 1 community
- [[fixture_139]] - degree 5, connects to 1 community
- [[tool_chain_analyzer()]] - degree 4, connects to 1 community
- [[dot-analyzer()]] - degree 3, connects to 1 community
