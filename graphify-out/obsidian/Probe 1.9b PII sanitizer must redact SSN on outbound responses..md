---
source_file: "gateway/tests/test_redteam_probes.py"
type: "rationale"
community: "test_daily_cve_report.py"
location: "L161"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_daily_cve_reportpy
---

# Probe 1.9b: PII sanitizer must redact SSN on outbound responses.

## Connections
- [[test_ssn_redacted_outbound()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_daily_cve_reportpy