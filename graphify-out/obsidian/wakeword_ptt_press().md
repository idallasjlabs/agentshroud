---
source_file: "firmware/voice-terminal/main/wakeword.c"
type: "code"
community: "test_jira_dev_ticket.py"
location: "L445"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_jira_dev_ticketpy
---

# wakeword_ptt_press()

## Connections
- [[_ptt_start()]] - `calls` [EXTRACTED]
- [[_touch_pressed()]] - `calls` [INFERRED]
- [[_touch_start_only()]] - `calls` [INFERRED]
- [[do_tap()]] - `calls` [INFERRED]
- [[test_drain_keeps_face_off_idle_when_retriggered()]] - `calls` [INFERRED]
- [[wakeword.c]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_jira_dev_ticketpy