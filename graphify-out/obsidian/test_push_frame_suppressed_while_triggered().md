---
source_file: "firmware/voice-terminal/test/test_wakeword_state/test_ptt_state.c"
type: "code"
community: "test_jira_dev_ticket.py"
location: "L164"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_jira_dev_ticketpy
---

# test_push_frame_suppressed_while_triggered()

## Connections
- [[do_tap()]] - `calls` [EXTRACTED]
- [[main()_7]] - `calls` [EXTRACTED]
- [[test_ptt_state.c]] - `contains` [EXTRACTED]
- [[wakeword_clear()]] - `calls` [INFERRED]
- [[wakeword_ended()]] - `calls` [INFERRED]
- [[wakeword_push_frame()]] - `calls` [INFERRED]
- [[wakeword_triggered()]] - `calls` [INFERRED]

#graphify/code #graphify/INFERRED #community/test_jira_dev_ticketpy