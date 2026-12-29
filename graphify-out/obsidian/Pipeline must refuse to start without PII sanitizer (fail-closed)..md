---
source_file: "gateway/tests/test_redteam_probes.py"
type: "rationale"
community: "test_daily_cve_report.py"
location: "L319"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_daily_cve_reportpy
---

# Pipeline must refuse to start without PII sanitizer (fail-closed).

## Connections
- [[test_pipeline_fails_closed_without_pii()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_daily_cve_reportpy