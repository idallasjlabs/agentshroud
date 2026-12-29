---
source_file: "gateway/tests/test_egress_callback_stale.py"
type: "code"
community: "AgentShroud (system, C4 context)"
location: "L1"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/AgentShroud_system_C4_context
---

# test_egress_callback_stale.py

## Connections
- [[EgressTelegramNotifier]] - `imports` [EXTRACTED]
- [[_is_stale_callback_error()]] - `imports` [EXTRACTED]
- [[_is_stale_edit_error()]] - `imports` [EXTRACTED]
- [[_real_err()]] - `contains` [EXTRACTED]
- [[_stale_callback_err()]] - `contains` [EXTRACTED]
- [[_stale_edit_err()]] - `contains` [EXTRACTED]
- [[test_answer_callback_real_error_still_logs_error()]] - `contains` [EXTRACTED]
- [[test_answer_callback_stale_logs_debug_not_error()]] - `contains` [EXTRACTED]
- [[test_edit_decision_message_real_error_still_logs_error()]] - `contains` [EXTRACTED]
- [[test_edit_decision_message_stale_logs_debug_not_error()]] - `contains` [EXTRACTED]
- [[test_stale_detectors()]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/AgentShroud_system_C4_context