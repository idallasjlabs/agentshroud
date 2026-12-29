---
source_file: "gateway/tests/test_canvas_proxy.py"
type: "rationale"
community: "ElevenLabs Text-to-Dialogue API"
location: "L207"
tags:
  - graphify/rationale
  - graphify/EXTRACTED
  - community/ElevenLabs_Text-to-Dialogue_API
---

# Safari sends Accept-Encoding: br. The gateway's httpx has no brotli     decoder,

## Connections
- [[test_browser_accept_encoding_is_not_forwarded_upstream()]] - `rationale_for` [EXTRACTED]

#graphify/rationale #graphify/EXTRACTED #community/ElevenLabs_Text-to-Dialogue_API