---
source_file: "gateway/proxy/forwarder.py"
type: "rationale"
community: "auto_remediate_cves.py"
location: "L50"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/auto_remediate_cvespy
---

# Forwards sanitized requests to the OpenClaw backend.      In production, uses ai

## Connections
- [[HTTPForwarder]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/auto_remediate_cvespy