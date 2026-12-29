---
source_file: "gateway/tests/test_telegram_proxy_outbound.py"
type: "rationale"
community: "CVE Triage — Gaps & Development Plan (OpenClaw)"
location: "L1948"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/CVE_Triage__Gaps__Development_Plan_OpenClaw
---

# Missing content-type + empty text must not bypass caption filtering (json path).

## Connections
- [[.test_json_without_content_type_empty_text_with_caption_is_still_filtered()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/CVE_Triage__Gaps__Development_Plan_OpenClaw