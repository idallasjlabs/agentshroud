---
source_file: "gateway/security/clamav_scanner.py"
type: "rationale"
community: "test_hermes_cron_seed.py"
location: "L93"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/test_hermes_cron_seedpy
---

# Run ClamAV scan and return parsed results.      Args:         target: Directory

## Connections
- [[run_clamscan()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/test_hermes_cron_seedpy