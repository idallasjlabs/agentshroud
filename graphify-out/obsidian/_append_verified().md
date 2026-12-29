---
source_file: "scripts/sync-cve-registry.py"
type: "code"
community: "TestScoreIncidentResponse"
location: "L239"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/TestScoreIncidentResponse
---

# _append_verified()

## Connections
- [[Append count rendered entries to var_name and prove the list grew by count]] - `rationale_for` [EXTRACTED]
- [[RegistryLayoutError]] - `calls` [EXTRACTED]
- [[_append_nvd_entries()]] - `calls` [EXTRACTED]
- [[_count_list_entries()]] - `calls` [EXTRACTED]
- [[_insert_into_list()]] - `calls` [EXTRACTED]
- [[append_ghsa_entries()]] - `calls` [EXTRACTED]
- [[sync-cve-registry.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/TestScoreIncidentResponse