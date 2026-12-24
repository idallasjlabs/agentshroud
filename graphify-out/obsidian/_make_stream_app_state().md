---
source_file: "gateway/tests/test_forward_stream.py"
type: "code"
community: "test_forward_stream.py"
location: "L284"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_forward_streampy
---

# _make_stream_app_state()

## Connections
- [[AgentTarget]] - `calls` [EXTRACTED]
- [[AsyncMock]] - `calls` [INFERRED]
- [[Build a mock app_state whose router streams `sentences_out` as raw text deltas…]] - `rationale_for` [EXTRACTED]
- [[_PassthroughPipeline]] - `calls` [EXTRACTED]
- [[_stream()]] - `indirect_call` [INFERRED]
- [[test_forward_delivered_returns_201()]] - `calls` [EXTRACTED]
- [[test_forward_stream.py]] - `contains` [EXTRACTED]
- [[test_forward_stream_503_when_no_pipeline_configured()]] - `calls` [EXTRACTED]
- [[test_forward_stream_drops_credential_bearing_sentence()]] - `calls` [EXTRACTED]
- [[test_forward_stream_emits_sentence_events_then_done()]] - `calls` [EXTRACTED]
- [[test_forward_stream_forward_error_still_emits_done_event()]] - `calls` [EXTRACTED]
- [[test_forward_stream_ledger_failure_still_emits_done_event()]] - `calls` [EXTRACTED]
- [[test_forward_stream_records_ledger_entry_with_full_assembled_text()]] - `calls` [EXTRACTED]
- [[test_forward_stream_rejects_non_openai_compat_target()]] - `calls` [EXTRACTED]
- [[test_forward_stream_returns_early_response_when_queued_for_approval()]] - `calls` [EXTRACTED]
- [[test_forward_stream_unexpected_error_still_emits_done_event()]] - `calls` [EXTRACTED]
- [[test_forward_undelivered_returns_502_and_still_records_ledger()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_forward_streampy
