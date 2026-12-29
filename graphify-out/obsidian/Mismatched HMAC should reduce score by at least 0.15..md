---
source_file: "gateway/tests/test_context_integrity.py"
type: "rationale"
community: "compute_scorecard()"
location: "L56"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/compute_scorecard
---

# Mismatched HMAC should reduce score by at least 0.15.

## Connections
- [[.test_tampered_system_prompt_lowers_score()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/compute_scorecard