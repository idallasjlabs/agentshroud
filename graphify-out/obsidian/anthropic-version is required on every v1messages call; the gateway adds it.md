---
source_file: "gateway/tests/test_credential_injector.py"
type: "rationale"
community: "TestRunAndSendCveReportImageScans"
location: "L254"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/TestRunAndSendCveReportImageScans
---

# anthropic-version is required on every /v1/messages call; the gateway adds it

## Connections
- [[.test_anthropic_version_auto_injected_when_absent()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/TestRunAndSendCveReportImageScans