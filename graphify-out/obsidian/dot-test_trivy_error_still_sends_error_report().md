---
source_file: "gateway/tests/test_daily_cve_report.py"
type: "code"
community: "test_daily_cve_report.py"
location: "L223"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_daily_cve_reportpy
---

# .test_trivy_error_still_sends_error_report()

## Connections
- [[TestRunAndSendCveReport]] - `method` [EXTRACTED]
- [[_fake_send()_20]] - `contains` [EXTRACTED]
- [[_fake_send()_8]] - `indirect_call` [INFERRED]
- [[_make_error_report()]] - `calls` [EXTRACTED]
- [[asyncio_62]] - `references` [EXTRACTED]
- [[run_and_send_cve_report()]] - `calls` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_daily_cve_reportpy
