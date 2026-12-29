---
type: community
members: 32
---

# auto_remediate_cves.py

**Members:** 32 nodes

## Members
- [[._rule_to_dict()]] - code - gateway/security/egress_approval.py
- [[._save_rules()]] - code - gateway/security/egress_approval.py
- [[.add_rule()]] - code - gateway/security/egress_approval.py
- [[.cleanup_expired()_2]] - code - gateway/security/egress_approval.py
- [[.get_all_rules()]] - code - gateway/security/egress_approval.py
- [[.get_decision_log()]] - code - gateway/security/egress_approval.py
- [[.get_emergency_status()]] - code - gateway/security/egress_approval.py
- [[.get_pending_requests()]] - code - gateway/security/egress_approval.py
- [[.log_external_decision()]] - code - gateway/security/egress_approval.py
- [[.matches()]] - code - gateway/security/egress_approval.py
- [[.remove_rule()]] - code - gateway/security/egress_approval.py
- [[.revoke_decision()]] - code - gateway/security/egress_approval.py
- [[.set_emergency_block_all()]] - code - gateway/security/egress_approval.py
- [[.set_event_bus()_1]] - code - gateway/security/egress_approval.py
- [[.to_dict()_8]] - code - gateway/security/egress_approval.py
- [[Add or modify an egress rule.          Args             domain Target domain]] - rationale - gateway/security/egress_approval.py
- [[Defines who an egress rule applies to.      kind values       all   — applies]] - rationale - gateway/security/egress_approval.py
- [[EgressApprovalQueue]] - code - gateway/security/egress_approval.py
- [[EgressScope]] - code - gateway/security/egress_approval.py
- [[Enabledisable emergency global egress deny.]] - rationale - gateway/security/egress_approval.py
- [[Get all rules (permanent and session) with scope information.]] - rationale - gateway/security/egress_approval.py
- [[Get emergency block-all state.]] - rationale - gateway/security/egress_approval.py
- [[Get list of pending approval requests.]] - rationale - gateway/security/egress_approval.py
- [[Log an automatic allowdeny from EgressFilter.check() (non-interactive).]] - rationale - gateway/security/egress_approval.py
- [[Remove an egress rule.          Args             domain Domain to remove rule]] - rationale - gateway/security/egress_approval.py
- [[Remove expired session rules and timed-out requests.]] - rationale - gateway/security/egress_approval.py
- [[Return True if this scope applies to the given user context.]] - rationale - gateway/security/egress_approval.py
- [[Return recent approvaldenial decisions (CC-40).]] - rationale - gateway/security/egress_approval.py
- [[Revoke an active rule associated with a decision log entry (CC-40).]] - rationale - gateway/security/egress_approval.py
- [[Save rules to persistent storage.]] - rationale - gateway/security/egress_approval.py
- [[Set optional event bus for approval telemetry.]] - rationale - gateway/security/egress_approval.py
- [[Thread-safe asyncio queue for managing egress approval requests.      Features]] - rationale - gateway/security/egress_approval.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/auto_remediate_cvespy
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_Skill Technical Illustrator (TI)]]
- 4 edges to [[_COMMUNITY_AgentShroud Security Policy - Final Decision]]
- 3 edges to [[_COMMUNITY_dns_filter.py]]
- 2 edges to [[_COMMUNITY_troubleshooting]]
- 2 edges to [[_COMMUNITY_test_security_audit.py]]
- 1 edge to [[_COMMUNITY_gen.py]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_AgentTarget]]

## Top bridge nodes
- [[EgressApprovalQueue]] - degree 29, connects to 6 communities
- [[EgressScope]] - degree 9, connects to 3 communities
- [[.add_rule()]] - degree 6, connects to 2 communities
- [[._save_rules()]] - degree 10, connects to 1 community