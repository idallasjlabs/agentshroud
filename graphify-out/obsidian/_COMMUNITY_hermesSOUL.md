---
type: community
members: 12
---

# hermes/SOUL.md

**Members:** 12 nodes

## Members
- [[.allowlist_config()]] - code - gateway/tests/test_web_proxy.py
- [[.allowlist_proxy()]] - code - gateway/tests/test_web_proxy.py
- [[.test_default_mode_is_denylist()]] - code - gateway/tests/test_web_proxy.py
- [[.test_denylist_mode_still_works()]] - code - gateway/tests/test_web_proxy.py
- [[.test_listed_domain_passes()]] - code - gateway/tests/test_web_proxy.py
- [[.test_ssrf_blocked_before_allowlist_check()]] - code - gateway/tests/test_web_proxy.py
- [[.test_unlisted_domain_blocked()_1]] - code - gateway/tests/test_web_proxy.py
- [[.test_wildcard_deeper_subdomain_passes()]] - code - gateway/tests/test_web_proxy.py
- [[.test_wildcard_subdomain_passes()]] - code - gateway/tests/test_web_proxy.py
- [[Default (denylist) mode is unchanged.]] - rationale - gateway/tests/test_web_proxy.py
- [[Default-deny allowlist unlisted domains are blocked.]] - rationale - gateway/tests/test_web_proxy.py
- [[TestAllowlistMode]] - code - gateway/tests/test_web_proxy.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/hermes/SOULmd
SORT file.name ASC
```

## Connections to other communities
- 6 edges to [[_COMMUNITY_EgressPolicy]]
- 3 edges to [[_COMMUNITY_RBACConfig]]
- 1 edge to [[_COMMUNITY_WebProxy]]

## Top bridge nodes
- [[TestAllowlistMode]] - degree 17, connects to 3 communities
- [[.allowlist_config()]] - degree 2, connects to 1 community
- [[.allowlist_proxy()]] - degree 2, connects to 1 community
- [[.test_default_mode_is_denylist()]] - degree 2, connects to 1 community