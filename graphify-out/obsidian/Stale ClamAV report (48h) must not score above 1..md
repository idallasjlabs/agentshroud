---
source_file: "gateway/tests/test_scorecard_integrity.py"
type: "rationale"
community: "TestPromptProtection"
location: "L123"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestPromptProtection
---

# Stale ClamAV report (>48h) must not score above 1.

## Connections
- [[test_malware_stale_report_scores_1()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestPromptProtection