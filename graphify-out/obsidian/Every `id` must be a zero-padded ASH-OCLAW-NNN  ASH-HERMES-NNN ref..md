---
source_file: "gateway/tests/test_agent_cve_registry.py"
type: "rationale"
community: "ToolResultSanitizer"
location: "L102"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolResultSanitizer
---

# Every `id` must be a zero-padded ASH-OCLAW-NNN / ASH-HERMES-NNN ref.

## Connections
- [[test_every_entry_id_is_synthetic_ash_ref()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolResultSanitizer