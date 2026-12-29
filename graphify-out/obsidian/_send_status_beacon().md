---
source_file: "firmware/voice-terminal/main/app_main.c"
type: "code"
community: "test_jira_dev_ticket.py"
location: "L537"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_jira_dev_ticketpy
---

# _send_status_beacon()

## Connections
- [[app_main.c]] - `contains` [EXTRACTED]
- [[voice_task()]] - `calls` [EXTRACTED]
- [[wakeword_triggered()]] - `calls` [INFERRED]
- [[ws_client_handle_t]] - `references` [EXTRACTED]
- [[ws_client_send_log()]] - `calls` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_jira_dev_ticketpy