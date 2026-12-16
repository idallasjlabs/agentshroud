---
type: community
members: 34
---

# AuditChain

**Members:** 34 nodes

## Members
- [[dot-__init__()_117]] - code - gateway/proxy/pipeline.py
- [[dot-__init__()_118]] - code - gateway/proxy/pipeline.py
- [[dot-__len__()_1]] - code - gateway/proxy/pipeline.py
- [[dot-last_hash()_1]] - code - gateway/proxy/pipeline.py
- [[dot-test_append_chain()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_append_owner_bypass_persists_high_severity()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_append_single()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_chain_continuity_preserved_across_wrap()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_content_hash_deterministic()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_default_window_is_10k()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_different_content_different_hash()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_entries_returns_copy()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_genesis()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_metadata()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_persisted_event_records_true_previous_hash()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_tamper_in_retained_window_detected()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_unwrapped_chain_must_anchor_at_genesis()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_verify_chain_valid_after_wrap()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_verify_tampered_chain_hash()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_verify_tampered_previous_hash()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_verify_valid()]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-test_window_capped_at_max_entries()_1]] - code - gateway/tests/test_pipeline_unit.py
- [[dot-total_appended()_1]] - code - gateway/proxy/pipeline.py
- [[dot-verify_chain()_1]] - code - gateway/proxy/pipeline.py
- [[A self-consistent window on a forged anchor must fail when the chain never…]] - rationale - gateway/tests/test_pipeline_unit.py
- [[AuditChain]] - code - gateway/proxy/pipeline.py
- [[SHA-256 hash chain for tamper-evident audit logging.]] - rationale - gateway/proxy/pipeline.py
- [[TestAuditChain]] - code - gateway/tests/test_pipeline_unit.py
- [[TestAuditChainBounded]] - code - gateway/tests/test_pipeline_unit.py
- [[Tests for the SHA-256 hash chain.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[The fire-and-forget SQLite log must record the entry's actual previous_hash,…]] - rationale - gateway/tests/test_pipeline_unit.py
- [[The in-memory window must be bounded; full history lives in SQLite.]] - rationale - gateway/tests/test_pipeline_unit.py
- [[Verify the integrity of the retained hash-chain window. When the bounded window…]] - rationale - gateway/proxy/pipeline.py
- [[append_owner_bypass writes to the hash chain AND persists a HIGH 'owner_bypass'…]] - rationale - gateway/tests/test_pipeline_unit.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AuditChain
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_test_e2e_proxy.py]]
- 5 edges to [[_COMMUNITY_asyncio]]
- 4 edges to [[_COMMUNITY_PipelineResult]]
- 2 edges to [[_COMMUNITY_AsyncMock]]
- 2 edges to [[_COMMUNITY_asyncio_6]]
- 2 edges to [[_COMMUNITY_WebProxy]]
- 1 edge to [[_COMMUNITY_lifespan.py]]
- 1 edge to [[_COMMUNITY_test_redteam_probes.py]]
- 1 edge to [[_COMMUNITY_ToolACLEnforcer]]
- 1 edge to [[_COMMUNITY_RBACConfig]]

## Top bridge nodes
- [[AuditChain]] - degree 43, connects to 7 communities
- [[dot-test_append_owner_bypass_persists_high_severity()]] - degree 5, connects to 2 communities
- [[dot-test_persisted_event_records_true_previous_hash()]] - degree 5, connects to 2 communities
- [[dot-__init__()_118]] - degree 3, connects to 2 communities
- [[TestAuditChain]] - degree 13, connects to 1 community
