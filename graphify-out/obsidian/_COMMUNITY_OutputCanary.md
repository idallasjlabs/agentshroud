---
type: community
members: 12
---

# OutputCanary

**Members:** 12 nodes

## Members
- [[dot-_create_detection_patterns()]] - code - gateway/security/output_canary.py
- [[dot-_create_invisible_canary()]] - code - gateway/security/output_canary.py
- [[dot-cleanup_expired_canaries()]] - code - gateway/security/output_canary.py
- [[dot-generate_canary()]] - code - gateway/security/output_canary.py
- [[dot-test_output_canary_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[Clean up old canaries to prevent memory leaks. Args max_age_seconds Maximum…]] - rationale - gateway/security/output_canary.py
- [[Create an invisible version of the canary using various techniques. Args…]] - rationale - gateway/security/output_canary.py
- [[Create regex patterns to detect the canary in responses. Args base_canary…]] - rationale - gateway/security/output_canary.py
- [[Generate and store a canary for this session. Args session_id Unique session…]] - rationale - gateway/security/output_canary.py
- [[Main Output Canary System for detecting prompt leakage. This system generates…]] - rationale - gateway/security/output_canary.py
- [[OutputCanary]] - code - gateway/security/output_canary.py
- [[Pattern]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OutputCanary
SORT file.name ASC
```

## Connections to other communities
- 4 edges to [[_COMMUNITY_CanaryConfig]]
- 3 edges to [[_COMMUNITY_dot-_scan_for_canary]]
- 2 edges to [[_COMMUNITY_output_canary.py]]
- 2 edges to [[_COMMUNITY_PathIsolationManager]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]
- 1 edge to [[_COMMUNITY_dot-__init__]]
- 1 edge to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]
- 1 edge to [[_COMMUNITY_TestOutputCanary]]

## Top bridge nodes
- [[OutputCanary]] - degree 21, connects to 9 communities
- [[dot-test_output_canary_instantiates()]] - degree 2, connects to 1 community
