---
source_file: "gateway/security/intel_report.py"
type: "rationale"
community: "test_playback_state.c"
location: "L162"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_playback_statec
---

# Return True iff the stored content_hash matches recomputation.

## Connections
- [[.verify_integrity()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_playback_statec