---
source_file: "gateway/tests/test_intel_pipeline.py"
type: "rationale"
community: "test_playback_state.c"
location: "L371"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_playback_statec
---

# If the previous report file is corrupt, save must not raise.

## Connections
- [[.test_save_with_corrupt_previous_file_falls_back_to_genesis()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_playback_statec