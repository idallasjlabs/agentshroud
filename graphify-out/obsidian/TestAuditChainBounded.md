---
source_file: "gateway/tests/test_pipeline_unit.py"
type: "code"
community: "SecurityPipeline"
location: "L94"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/SecurityPipeline
---

# TestAuditChainBounded

## Connections
- [[dot-test_append_owner_bypass_persists_high_severity()]] - `method` [EXTRACTED]
- [[dot-test_chain_continuity_preserved_across_wrap()]] - `method` [EXTRACTED]
- [[dot-test_default_window_is_10k()]] - `method` [EXTRACTED]
- [[dot-test_persisted_event_records_true_previous_hash()]] - `method` [EXTRACTED]
- [[dot-test_tamper_in_retained_window_detected()]] - `method` [EXTRACTED]
- [[dot-test_unwrapped_chain_must_anchor_at_genesis()]] - `method` [EXTRACTED]
- [[dot-test_verify_chain_valid_after_wrap()]] - `method` [EXTRACTED]
- [[dot-test_window_capped_at_max_entries()]] - `method` [EXTRACTED]
- [[AuditChain]] - `uses` [INFERRED]
- [[The in-memory window must be bounded; full history lives in SQLite.]] - `rationale_for` [EXTRACTED]
- [[test_pipeline_unit.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/SecurityPipeline
