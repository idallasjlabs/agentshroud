---
type: community
members: 23
---

# Community 519

**Members:** 23 nodes

## Members
- [[.test_agents_process_independently()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_benign_message_passes()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_classic_injection_blocked()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_clean_response_passes_unchanged()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_credit_card_stripped_from_response()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_email_redacted()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_jailbreak_blocked()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_low_trust_cannot_delete_file()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_phone_redacted()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_pii_from_agent_a_not_in_agent_b_audit()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_ssn_redacted()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_trusted_agent_can_send_message()]] - code - gateway/tests/test_e2e_watchtower.py
- [[Blocking agent A does not affect agent B's processing.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-01 PromptGuard blocks high-confidence injection payloads.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-02 Social security numbers and email are redacted before forwarding.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-03 PII in agent responses is stripped before delivery.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[E2E-07 Low-trust agent cannot perform high-risk actions.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[PII redacted for agent A does not leak into agent B's audit trail.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[TestE2E01PromptGuardBlocking]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E02InboundPIIRedaction]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E03OutboundPIIRedaction]] - code - gateway/tests/test_e2e_watchtower.py
- [[TestE2E07TrustEnforcement]] - code - gateway/tests/test_e2e_watchtower.py
- [[asyncio_6]] - code

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_519
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_Community 7]]
- 2 edges to [[_COMMUNITY_Community 1742]]
- 2 edges to [[_COMMUNITY_Community 1586]]
- 2 edges to [[_COMMUNITY_Community 1587]]
- 1 edge to [[_COMMUNITY_Community 1871]]

## Top bridge nodes
- [[asyncio_6]] - degree 22, connects to 5 communities
- [[TestE2E01PromptGuardBlocking]] - degree 6, connects to 1 community
- [[TestE2E02InboundPIIRedaction]] - degree 5, connects to 1 community
- [[TestE2E03OutboundPIIRedaction]] - degree 4, connects to 1 community
- [[TestE2E07TrustEnforcement]] - degree 4, connects to 1 community