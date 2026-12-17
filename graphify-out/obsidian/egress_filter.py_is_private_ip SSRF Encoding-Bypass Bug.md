---
source_file: "gateway/security/egress_filter.py"
type: "rationale"
community: "Community 1230"
location: "lines 459-480"
tags:
  - graphify/rationale
  - graphify/INFERRED
  - community/Community_1230
---

# egress_filter.py::_is_private_ip SSRF Encoding-Bypass Bug

## Connections
- [[EgressFilter.check()]] - `shares_data_with` [INFERRED]

#graphify/rationale #graphify/INFERRED #community/Community_1230