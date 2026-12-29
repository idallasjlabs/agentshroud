---
source_file: "scripts/discover_upstream_versions.py"
type: "code"
community: "test_security_toolchain.py"
location: "L215"
tags:
  - graphify/code
  - graphify/INFERRED
  - community/test_security_toolchainpy
---

# _call_with_deadline()

## Connections
- [[._run()_4]] - `indirect_call` [INFERRED]
- [[.test_propagates_fn_exception()]] - `calls` [INFERRED]
- [[.test_raises_timeout_when_fn_hangs()]] - `calls` [INFERRED]
- [[.test_returns_value_when_fn_finishes_in_time()]] - `calls` [INFERRED]
- [[Run ``fn`` in a daemon thread; raise ``TimeoutError`` if it outlives ``seconds``]] - `rationale_for` [EXTRACTED]
- [[_T]] - `references` [EXTRACTED]
- [[_guarded_fetch()]] - `calls` [EXTRACTED]
- [[discover_upstream_versions.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/INFERRED #community/test_security_toolchainpy