---
source_file: "gateway/tests/test_slack_socket_client.py"
type: "code"
community: ".test_run_resets_backoff_after_successful_connect"
location: "L53"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_run_resets_backoff_after_successful_connect
---

# .test_run_resets_backoff_after_successful_connect()

## Connections
- [[A successful WSS connection resets the attempt counter to 0.]] - `rationale_for` [EXTRACTED]
- [[TestComputeBackoff]] - `method` [EXTRACTED]
- [[_make_client()]] - `calls` [EXTRACTED]
- [[asyncio_46]] - `references` [EXTRACTED]
- [[fake_backoff()]] - `indirect_call` [INFERRED]
- [[fake_connect_and_handle()]] - `indirect_call` [INFERRED]
- [[fake_get_wss_url()]] - `indirect_call` [INFERRED]
- [[fake_sleep()_1]] - `indirect_call` [INFERRED]

#graphify/code #graphify/EXTRACTED #community/test_run_resets_backoff_after_successful_connect
