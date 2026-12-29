---
source_file: "gateway/security/clamav_scanner.py"
type: "code"
community: "test_hermes_cron_seed.py"
location: "L86"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_hermes_cron_seedpy
---

# run_clamscan()

## Connections
- [[._clamav_scan_bytes()]] - `calls` [EXTRACTED]
- [[.test_clamav_binary_not_found()]] - `calls` [EXTRACTED]
- [[.test_run_not_found()]] - `calls` [EXTRACTED]
- [[Any_44]] - `references` [EXTRACTED]
- [[Run ClamAV scan and return parsed results.      Args         target Directory]] - `rationale_for` [EXTRACTED]
- [[clamav_scanner.py]] - `contains` [EXTRACTED]
- [[http_proxy.py]] - `imports` [EXTRACTED]
- [[parse_clamscan_output()]] - `calls` [EXTRACTED]
- [[test_security_audit.py]] - `imports` [EXTRACTED]
- [[test_security_toolchain.py]] - `imports` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_hermes_cron_seedpy