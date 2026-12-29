---
source_file: "gateway/security/intel_report.py"
type: "rationale"
community: "test_playback_state.c"
location: "L314"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_playback_statec
---

# Return the most recent JSON file in the store, or None.

## Connections
- [[._load_latest_file()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_playback_statec