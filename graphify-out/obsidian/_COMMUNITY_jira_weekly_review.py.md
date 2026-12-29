---
type: community
members: 13
---

# jira_weekly_review.py

**Members:** 13 nodes

## Members
- [[._get_hmac_key()]] - code - gateway/security/prompt_guard.py
- [[.register_system_prompt()]] - code - gateway/security/prompt_guard.py
- [[.score_context()]] - code - gateway/security/context_integrity.py
- [[.verify_system_prompt()]] - code - gateway/security/prompt_guard.py
- [[Compute a 0.0–1.0 integrity score for the given context segments.          Args]] - rationale - gateway/security/context_integrity.py
- [[Compute and return an HMAC-SHA256 fingerprint for the system prompt.]] - rationale - gateway/security/prompt_guard.py
- [[HMAC-SHA256 fingerprint for a registered system prompt.]] - rationale - gateway/security/prompt_guard.py
- [[IntegrityScore]] - code - gateway/security/context_integrity.py
- [[Return HMAC key env var preferred, session-scoped random fallback.]] - rationale - gateway/security/prompt_guard.py
- [[Return True if prompt_text matches the stored HMAC fingerprint.]] - rationale - gateway/security/prompt_guard.py
- [[Rolling context integrity score for a session.]] - rationale - gateway/security/context_integrity.py
- [[SystemPromptFingerprint]] - code - gateway/security/prompt_guard.py
- [[context_integrity.py]] - code - gateway/security/context_integrity.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/jira_weekly_reviewpy
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_MiddlewareManager]]
- 4 edges to [[_COMMUNITY_Quick Reference Commands]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 1 edge to [[_COMMUNITY_compute_scorecard()]]
- 1 edge to [[_COMMUNITY_AgentShroud Security Architecture]]
- 1 edge to [[_COMMUNITY_Browser — Secure Browser Automation]]
- 1 edge to [[_COMMUNITY_SecurityConfig]]
- 1 edge to [[_COMMUNITY_wazuh_client.py]]
- 1 edge to [[_COMMUNITY_AuditExporter]]

## Top bridge nodes
- [[SystemPromptFingerprint]] - degree 11, connects to 6 communities
- [[IntegrityScore]] - degree 7, connects to 3 communities
- [[._get_hmac_key()]] - degree 4, connects to 1 community
- [[.register_system_prompt()]] - degree 4, connects to 1 community
- [[.verify_system_prompt()]] - degree 4, connects to 1 community