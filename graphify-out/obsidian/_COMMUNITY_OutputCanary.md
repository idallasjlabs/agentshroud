---
type: community
members: 23
---

# OutputCanary

**Members:** 23 nodes

## Members
- [[dot-__init__()_147]] - code - gateway/security/output_canary.py
- [[dot-_create_detection_patterns()]] - code - gateway/security/output_canary.py
- [[dot-_create_invisible_canary()]] - code - gateway/security/output_canary.py
- [[dot-_scan_for_canary()]] - code - gateway/security/output_canary.py
- [[dot-check_response()_1]] - code - gateway/security/output_canary.py
- [[dot-cleanup_expired_canaries()]] - code - gateway/security/output_canary.py
- [[dot-generate_canary()]] - code - gateway/security/output_canary.py
- [[dot-get_status()_1]] - code - gateway/security/output_canary.py
- [[dot-test_output_canary_instantiates()]] - code - gateway/tests/test_all_modules_enforce.py
- [[Any_52]] - code
- [[CanaryResult_2]] - code - gateway/security/output_canary.py
- [[Check if response contains the session's canary (prompt leakage detected).…]] - rationale - gateway/security/output_canary.py
- [[Clean up old canaries to prevent memory leaks. Args max_age_seconds Maximum…]] - rationale - gateway/security/output_canary.py
- [[Create an invisible version of the canary using various techniques. Args…]] - rationale - gateway/security/output_canary.py
- [[Create regex patterns to detect the canary in responses. Args base_canary…]] - rationale - gateway/security/output_canary.py
- [[Generate and store a canary for this session. Args session_id Unique session…]] - rationale - gateway/security/output_canary.py
- [[Initialize the Output Canary System. Args config Optional configuration. Uses…]] - rationale - gateway/security/output_canary.py
- [[Main Output Canary System for detecting prompt leakage. This system generates…]] - rationale - gateway/security/output_canary.py
- [[OutputCanary]] - code - gateway/security/output_canary.py
- [[Pattern]] - code
- [[Result of checking a response for canary presence.]] - rationale - gateway/security/output_canary.py
- [[Return canary status for dashboard. Args session_id Session identifier…]] - rationale - gateway/security/output_canary.py
- [[Scan response text for a specific canary. Args session_id Session identifier…]] - rationale - gateway/security/output_canary.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/OutputCanary
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_TestOutputCanary]]
- 2 edges to [[_COMMUNITY_FileSandbox]]
- 1 edge to [[_COMMUNITY_dot-__init__]]
- 1 edge to [[_COMMUNITY_middleware.py]]
- 1 edge to [[_COMMUNITY_test_all_modules_enforce.py]]
- 1 edge to [[_COMMUNITY_MiddlewareManager]]

## Top bridge nodes
- [[OutputCanary]] - degree 21, connects to 6 communities
- [[CanaryResult_2]] - degree 4, connects to 1 community
- [[dot-__init__()_147]] - degree 3, connects to 1 community
- [[dot-test_output_canary_instantiates()]] - degree 2, connects to 1 community
