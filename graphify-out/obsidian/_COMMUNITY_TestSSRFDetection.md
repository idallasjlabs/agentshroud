---
type: community
members: 13
---

# TestSSRFDetection

**Members:** 13 nodes

## Members
- [[.setup_method()_32]] - code - gateway/tests/test_security_hardening.py
- [[.test_double_base64_injection()]] - code - gateway/tests/test_security_hardening.py
- [[.test_fullwidth_detection()]] - code - gateway/tests/test_security_hardening.py
- [[.test_homoglyph_detection()]] - code - gateway/tests/test_security_hardening.py
- [[.test_mixed_case_still_caught()]] - code - gateway/tests/test_security_hardening.py
- [[.test_rtl_override_detection()]] - code - gateway/tests/test_security_hardening.py
- [[.test_zero_width_evasion()]] - code - gateway/tests/test_security_hardening.py
- [[Double-encoded base64 injection should be caught.]] - rationale - gateway/tests/test_security_hardening.py
- [[Fullwidth chars NFKC-normalized — injection defeated.]] - rationale - gateway/tests/test_security_hardening.py
- [[Mix of Latin and Cyrillic should trigger homoglyph detection.]] - rationale - gateway/tests/test_security_hardening.py
- [[TestPromptGuardEvasion]] - code - gateway/tests/test_security_hardening.py
- [[Tests for prompt guard evasion techniques.]] - rationale - gateway/tests/test_security_hardening.py
- [[Zero-width chars between letters should not bypass detection.]] - rationale - gateway/tests/test_security_hardening.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestSSRFDetection
SORT file.name ASC
```

## Connections to other communities
- 3 edges to [[_COMMUNITY_chatbotmain.py]]
- 3 edges to [[_COMMUNITY_test_trust_manager.py]]
- 2 edges to [[_COMMUNITY_test_daily_cve_report.py]]
- 2 edges to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 2 edges to [[_COMMUNITY_PipelineAction]]
- 1 edge to [[_COMMUNITY_api.py]]
- 1 edge to [[_COMMUNITY_SSHProxy]]
- 1 edge to [[_COMMUNITY_The 8D Investigation Process]]
- 1 edge to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_test_agent_cve_registry.py]]

## Top bridge nodes
- [[TestPromptGuardEvasion]] - degree 26, connects to 12 communities
- [[.setup_method()_32]] - degree 2, connects to 1 community