---
source_file: "gateway/tests/test_egress_filter.py"
type: "rationale"
community: "test_llm_proxy_failover.py"
location: "L593"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_llm_proxy_failoverpy
---

# EgressPolicy default allows port 587 (SMTP submission/STARTTLS).

## Connections
- [[.test_default_policy_allows_smtp_submission()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_llm_proxy_failoverpy