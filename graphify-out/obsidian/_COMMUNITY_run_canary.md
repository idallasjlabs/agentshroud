---
type: community
members: 26
---

# run_canary

**Members:** 26 nodes

## Members
- [[dot-to_dict()_5]] - code - gateway/security/canary.py
- [[Any_29]] - code
- [[Canary result should serialize to dict properly.]] - rationale - gateway/tests/test_canary.py
- [[Canary should detect that fake PII was stripped.]] - rationale - gateway/tests/test_canary.py
- [[Canary should fail proxy check with unhealthy forwarder.]] - rationale - gateway/tests/test_canary.py
- [[Canary should fail when no pipeline configured.]] - rationale - gateway/tests/test_canary.py
- [[Canary should pass proxy check with healthy forwarder.]] - rationale - gateway/tests/test_canary.py
- [[Canary should pass when pipeline is properly configured.]] - rationale - gateway/tests/test_canary.py
- [[Canary should verify audit chain integrity.]] - rationale - gateway/tests/test_canary.py
- [[CanaryCheck]] - code - gateway/security/canary.py
- [[CanaryResult_1]] - code - gateway/security/canary.py
- [[Individual canary check result.]] - rationale - gateway/security/canary.py
- [[Result of running the canary system.]] - rationale - gateway/security/canary.py
- [[Run the canary verification system. Args pipeline SecurityPipeline instance…]] - rationale - gateway/security/canary.py
- [[Verify canary message contains the expected fake PII.]] - rationale - gateway/tests/test_canary.py
- [[asyncio_32]] - code
- [[canary.py]] - code - gateway/security/canary.py
- [[run_canary()]] - code - gateway/security/canary.py
- [[test_canary_fails_without_pipeline()]] - code - gateway/tests/test_canary.py
- [[test_canary_message_contains_fake_pii()]] - code - gateway/tests/test_canary.py
- [[test_canary_passes_with_pipeline()]] - code - gateway/tests/test_canary.py
- [[test_canary_result_serialization()]] - code - gateway/tests/test_canary.py
- [[test_canary_verifies_audit_chain()]] - code - gateway/tests/test_canary.py
- [[test_canary_verifies_pii_stripping()]] - code - gateway/tests/test_canary.py
- [[test_canary_with_healthy_forwarder()]] - code - gateway/tests/test_canary.py
- [[test_canary_with_unhealthy_forwarder()]] - code - gateway/tests/test_canary.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/run_canary
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_PIIConfig]]
- 2 edges to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_test_security_audit.py]]

## Top bridge nodes
- [[run_canary()]] - degree 15, connects to 3 communities
- [[test_canary_fails_without_pipeline()]] - degree 4, connects to 1 community
- [[test_canary_passes_with_pipeline()]] - degree 4, connects to 1 community
- [[test_canary_result_serialization()]] - degree 4, connects to 1 community
- [[test_canary_verifies_audit_chain()]] - degree 4, connects to 1 community
