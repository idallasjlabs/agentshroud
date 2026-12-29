---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "code"
community: "test_trust_manager.py"
location: "L5454"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_trust_managerpy
---

# TestForwardRetriesUndeliveredRequest

## Connections
- [[.test_connection_reset_before_send_is_retried()]] - `method` [EXTRACTED]
- [[.test_http_error_from_telegram_is_not_retried()]] - `method` [EXTRACTED]
- [[.test_non_network_reason_is_not_retried()]] - `method` [EXTRACTED]
- [[.test_second_failure_is_raised_not_retried_again()]] - `method` [EXTRACTED]
- [[.test_ssl_eof_before_send_is_retried_once()]] - `method` [EXTRACTED]
- [[CollaboratorActivityTracker]] - `uses` [INFERRED]
- [[PIIConfig]] - `uses` [INFERRED]
- [[PIISanitizer]] - `uses` [INFERRED]
- [[TelegramAPIProxy]] - `uses` [INFERRED]
- [[test_telegram_proxy_outbound.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_trust_managerpy