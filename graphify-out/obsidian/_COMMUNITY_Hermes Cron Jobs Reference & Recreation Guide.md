---
type: community
members: 55
---

# Hermes Cron Jobs Reference & Recreation Guide

**Members:** 55 nodes

## Members
- [[._calculate_risk_score()]] - code - gateway/security/tool_chain_analyzer.py
- [[._cleanup_old_sessions()_1]] - code - gateway/security/tool_chain_analyzer.py
- [[._detect_chain_patterns()]] - code - gateway/security/tool_chain_analyzer.py
- [[._matches_source_pattern()]] - code - gateway/security/tool_chain_analyzer.py
- [[._trigger_alert()_1]] - code - gateway/security/tool_chain_analyzer.py
- [[.analyze_tool_call()]] - code - gateway/security/tool_chain_analyzer.py
- [[.analyzer()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.analyzer()_1]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.analyzer()_2]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.get_global_stats()_1]] - code - gateway/security/tool_chain_analyzer.py
- [[.get_session_stats()_1]] - code - gateway/security/tool_chain_analyzer.py
- [[.sanitize_tool_params()]] - code - gateway/security/tool_chain_analyzer.py
- [[.score_reversibility()]] - code - gateway/security/tool_chain_analyzer.py
- [[.test_clean_params_pass()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_delete_file_mostly_irreversible()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_legitimate_file_path_passes()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_multiple_params_scanned()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_param_path_traversal_blocked()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_param_sql_injection_blocked()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_param_template_injection_blocked()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_read_file_fully_reversible()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_reversibility_below_threshold_has_reasoning()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_sanitization_returns_cleaned()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_shell_bleed_bypass_blocked()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[.test_unknown_tool_defaults_low()]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[A detected suspicious chain.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Analyze a tool call for suspicious chain patterns.          Args             se]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Any_68]] - code - gateway/security/tool_chain_analyzer.py
- [[Calculate risk score for a detected chain.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[ChainMatch]] - code - gateway/security/tool_chain_analyzer.py
- [[Check if a call matches the source pattern, including parameter analysis.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Create a ToolChainAnalyzer instance for testing.]] - rationale - gateway/tests/test_tool_chain_analyzer.py
- [[Create a mock alert callback for testing._1]] - rationale - gateway/tests/test_tool_chain_analyzer.py
- [[Detect if current call completes a suspicious pattern.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Get global analyzer statistics.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Get statistics for a session._1]] - rationale - gateway/security/tool_chain_analyzer.py
- [[How reversible an action is (1.0 = fully reversible, 0.0 = irreversible).]] - rationale - gateway/security/tool_chain_analyzer.py
- [[ParamScanResult]] - code - gateway/security/tool_chain_analyzer.py
- [[Remove old sessions to prevent memory bloat._1]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Represents a single tool call.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Result of scanning tool parameters for injection patterns.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Return a reversibility score for the given tool call (1.0 = safe, 0.1 = irrevers]] - rationale - gateway/security/tool_chain_analyzer.py
- [[ReversibilityScore]] - code - gateway/security/tool_chain_analyzer.py
- [[Scan tool parameters for injection payloads and return sanitized copy.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[SessionChainContext]] - code - gateway/security/tool_chain_analyzer.py
- [[TestParamSanitization]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[TestReversibilityScoring]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[TestShellBleedPatterns]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[Tool call chain context for a session.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[ToolCall]] - code - gateway/security/tool_chain_analyzer.py
- [[Trigger alert callbacks for a detected chain.]] - rationale - gateway/security/tool_chain_analyzer.py
- [[Verify expanded _PARAM_INJECTION_PATTERNS catch piped-interpreter and     heredo]] - rationale - gateway/tests/test_tool_chain_analyzer.py
- [[mock_alert_callback()_1]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[test_tool_chain_analyzer.py]] - code - gateway/tests/test_tool_chain_analyzer.py
- [[tool_chain_analyzer()]] - code - gateway/tests/test_tool_chain_analyzer.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Hermes_Cron_Jobs_Reference__Recreation_Guide
SORT file.name ASC
```

## Connections to other communities
- 17 edges to [[_COMMUNITY_Canvas Skill]]
- 14 edges to [[_COMMUNITY_Telegram Formatting Rule (bold only, no headers]]
- 4 edges to [[_COMMUNITY_BotConfig]]

## Top bridge nodes
- [[TestParamSanitization]] - degree 14, connects to 2 communities
- [[TestReversibilityScoring]] - degree 12, connects to 2 communities
- [[TestShellBleedPatterns]] - degree 11, connects to 2 communities
- [[ChainMatch]] - degree 9, connects to 2 communities
- [[ParamScanResult]] - degree 7, connects to 2 communities