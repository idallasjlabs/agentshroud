---
source_file: "gateway/security/alert_dispatcher.py"
type: "code"
community: "Community 135"
location: "L35"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_135
---

# AlertDispatcher

## Connections
- [[.__init__()_39]] - `calls` [EXTRACTED]
- [[.__init__()_169]] - `method` [EXTRACTED]
- [[._format_alert_message()]] - `method` [EXTRACTED]
- [[._is_duplicate()]] - `method` [EXTRACTED]
- [[._is_rate_limited()]] - `method` [EXTRACTED]
- [[._log_alert()]] - `method` [EXTRACTED]
- [[._make_dispatcher()]] - `calls` [EXTRACTED]
- [[._send_notification()]] - `method` [EXTRACTED]
- [[.cleanup_seen()]] - `method` [EXTRACTED]
- [[.dispatch()]] - `method` [EXTRACTED]
- [[.get_digest()]] - `method` [EXTRACTED]
- [[.get_stats()_12]] - `method` [EXTRACTED]
- [[.test_alert_dedup()]] - `calls` [EXTRACTED]
- [[.test_alert_dispatcher_concurrent_dispatch()]] - `calls` [INFERRED]
- [[.test_alert_dispatcher_init()]] - `calls` [EXTRACTED]
- [[.test_alert_dispatcher_write()]] - `calls` [EXTRACTED]
- [[Dispatches security alerts with dedup and rate limiting.]] - `rationale_for` [EXTRACTED]
- [[MiddlewareManager]] - `uses` [INFERRED]
- [[TestAlertDispatcher]] - `uses` [INFERRED]
- [[TestAuditTrail_2]] - `uses` [INFERRED]
- [[TestConcurrency_1]] - `uses` [INFERRED]
- [[alert_dispatcher.py]] - `contains` [EXTRACTED]
- [[dispatcher()]] - `uses` [INFERRED]
- [[lifespan()]] - `uses` [INFERRED]
- [[lifespan.py]] - `imports` [EXTRACTED]
- [[middleware.py_2]] - `imports` [EXTRACTED]
- [[test_alert_dispatcher_retry.py]] - `imports` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]
- [[test_security_toolchain.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_135