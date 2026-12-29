---
source_file: "scripts/discover_upstream_versions.py"
type: "code"
community: "test_security_toolchain.py"
location: "L271"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_security_toolchainpy
---

# _guarded_fetch()

## Connections
- [[._run()_4]] - `calls` [EXTRACTED]
- [[.test_first_attempt_keeps_default_resolver()]] - `calls` [INFERRED]
- [[.test_hang_is_cut_by_deadline()]] - `calls` [INFERRED]
- [[.test_retry_attempts_force_ipv4()]] - `calls` [INFERRED]
- [[One attempt of ``fetch`` hard-bounded, IPv4-only after the first failure.]] - `rationale_for` [EXTRACTED]
- [[_T]] - `references` [EXTRACTED]
- [[_call_with_deadline()]] - `calls` [EXTRACTED]
- [[_ipv4_only()]] - `calls` [EXTRACTED]
- [[discover()]] - `calls` [EXTRACTED]
- [[discover_upstream_versions.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_security_toolchainpy