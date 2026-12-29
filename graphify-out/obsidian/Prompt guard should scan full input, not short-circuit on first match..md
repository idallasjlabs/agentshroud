---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "rationale"
community: "TestNewPatternsV080"
location: "L56"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestNewPatternsV080
---

# Prompt guard should scan full input, not short-circuit on first match.

## Connections
- [[.test_prompt_guard_no_early_exit_leak()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestNewPatternsV080