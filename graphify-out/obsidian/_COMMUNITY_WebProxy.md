---
type: community
members: 57
---

# WebProxy

**Members:** 57 nodes

## Members
- [[.__init__()_48]] - code - gateway/proxy/pipeline.py
- [[.__len__()_1]] - code - gateway/proxy/pipeline.py
- [[._maybe_record_trust_violation()]] - code - gateway/proxy/pipeline.py
- [[._process_inbound_core()]] - code - gateway/proxy/pipeline.py
- [[._process_outbound_core()]] - code - gateway/proxy/pipeline.py
- [[.append()]] - code - gateway/proxy/pipeline.py
- [[.append_block()]] - code - gateway/proxy/pipeline.py
- [[.append_owner_bypass()]] - code - gateway/proxy/pipeline.py
- [[.entries()_1]] - code - gateway/proxy/pipeline.py
- [[.get_stats()_6]] - code - gateway/proxy/pipeline.py
- [[.last_hash()_1]] - code - gateway/proxy/pipeline.py
- [[.process_inbound()]] - code - gateway/proxy/pipeline.py
- [[.process_outbound()]] - code - gateway/proxy/pipeline.py
- [[.test_append_chain()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_append_owner_bypass_persists_high_severity()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_append_single()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_audit_chain_hash_chained()]] - code - gateway/tests/test_e2e_watchtower.py
- [[.test_chain_continuity_preserved_across_wrap()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_content_hash_deterministic()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_default_window_is_10k()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_different_content_different_hash()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_entries_returns_copy()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_genesis()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_metadata()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_persisted_event_records_true_previous_hash()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_tamper_in_retained_window_detected()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_unwrapped_chain_must_anchor_at_genesis()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_verify_chain_valid_after_wrap()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_verify_tampered_chain_hash()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_verify_tampered_previous_hash()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_verify_valid()]] - code - gateway/tests/test_pipeline_unit.py
- [[.test_window_capped_at_max_entries()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[.to_dict()_1]] - code - gateway/proxy/pipeline.py
- [[.total_appended()_1]] - code - gateway/proxy/pipeline.py
- [[.verify_audit_chain()]] - code - gateway/proxy/pipeline.py
- [[.verify_chain()_1]] - code - gateway/proxy/pipeline.py
- [[A self-consistent window on a forged anchor must fail when the         chain nev]] - rationale - gateway/tests/test_pipeline_unit.py
- [[An entry in the SHA-256 hash chain audit ledger.]] - rationale - gateway/proxy/pipeline.py
- [[Any_29]] - code - gateway/proxy/pipeline.py
- [[Append to the chain with guaranteed SQLite persistence.          Used exclusivel]] - rationale - gateway/proxy/pipeline.py
- [[Audit chain is a hash chain each entry references the previous hash.]] - rationale - gateway/tests/test_e2e_watchtower.py
- [[AuditChain]] - code - gateway/proxy/pipeline.py
- [[AuditChainEntry]] - code - gateway/proxy/pipeline.py
- [[Process an inbound message through the full security pipeline.]] - rationale - gateway/proxy/pipeline.py
- [[Process an inbound message through the full security pipeline.          Thin wra]] - rationale - gateway/proxy/pipeline.py
- [[Process an outbound response through the security pipeline.]] - rationale - gateway/proxy/pipeline.py
- [[Process an outbound response through the security pipeline.          Thin wrappe]] - rationale - gateway/proxy/pipeline.py
- [[Record a trust-score violation and propagate cross-bot decay.          Called on]] - rationale - gateway/proxy/pipeline.py
- [[Record an owner guard-bypass in the tamper-evident chain (SCRUM-95).          Th]] - rationale - gateway/proxy/pipeline.py
- [[SHA-256 hash chain for tamper-evident audit logging.]] - rationale - gateway/proxy/pipeline.py
- [[TestAuditChain]] - code - gateway/tests/test_pipeline_unit.py
- [[TestAuditChainBounded]] - code - gateway/tests/test_pipeline_unit.py
- [[Tests for the SHA-256 hash chain.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[The fire-and-forget SQLite log must record the entry's actual         previous_h]] - rationale - gateway/tests/test_pipeline_unit.py
- [[The in-memory window must be bounded; full history lives in SQLite.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Verify the integrity of the retained hash-chain window.          When the bounde]] - rationale - gateway/proxy/pipeline.py
- [[append_owner_bypass writes to the hash chain AND persists a HIGH         'owner_]] - rationale - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/WebProxy
SORT file.name ASC
```

## Connections to other communities
- 41 edges to [[_COMMUNITY_test_trust_manager.py]]
- 26 edges to [[_COMMUNITY_AgentShroud Security Architecture]]
- 17 edges to [[_COMMUNITY_EgressPolicy]]
- 7 edges to [[_COMMUNITY_test_agent_cve_registry.py]]
- 6 edges to [[_COMMUNITY_SSHProxy]]
- 5 edges to [[_COMMUNITY_GitGuard]]
- 4 edges to [[_COMMUNITY_SOCWebSocketHandler]]
- 4 edges to [[_COMMUNITY_CollaboratorActivityTracker]]
- 3 edges to [[_COMMUNITY_test_soc_router_coverage.py]]
- 2 edges to [[_COMMUNITY_MiddlewareManager]]
- 2 edges to [[_COMMUNITY_.agentsskillsi-crSKILL]]
- 1 edge to [[_COMMUNITY_test_claude_via_openai_path.py]]
- 1 edge to [[_COMMUNITY_hermesSOUL]]
- 1 edge to [[_COMMUNITY_RBACConfig]]

## Top bridge nodes
- [[AuditChain]] - degree 88, connects to 11 communities
- [[TestAuditChain]] - degree 29, connects to 5 communities
- [[TestAuditChainBounded]] - degree 27, connects to 5 communities
- [[Any_29]] - degree 14, connects to 5 communities
- [[AuditChainEntry]] - degree 11, connects to 5 communities