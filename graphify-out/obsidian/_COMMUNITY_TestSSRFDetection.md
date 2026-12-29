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
- 4 edges to [[_COMMUNITY_chatbotmain.py]]
- 3 edges to [[_COMMUNITY_api.py]]
- 2 edges to [[_COMMUNITY_SSHProxy]]
- 2 edges to [[_COMMUNITY_test_telegram_proxy_outbound.py]]
- 2 edges to [[_COMMUNITY_Quick Reference Commands]]
- 2 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 1 edge to [[_COMMUNITY_ToolACLEnforcer]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 1 edge to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY__make_tm()]]

## Top bridge nodes
- [[TestPromptGuardEvasion]] - degree 26, connects to 10 communities
- [[.setup_method()_32]] - degree 2, connects to 1 community