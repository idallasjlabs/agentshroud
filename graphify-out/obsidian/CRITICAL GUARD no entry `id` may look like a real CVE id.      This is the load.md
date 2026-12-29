---
source_file: "gateway/tests/test_agent_cve_registry.py"
type: "rationale"
community: "ToolResultSanitizer"
location: "L91"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ToolResultSanitizer
---

# CRITICAL GUARD: no entry `id` may look like a real CVE id.      This is the load

## Connections
- [[test_no_entry_id_looks_like_a_cve()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ToolResultSanitizer