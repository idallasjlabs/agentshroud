---
source_file: "gateway/ingest_api/routes/forward.py"
type: "code"
community: "test_forward_stream.py"
location: "L313"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/test_forward_streampy
---

# email_send_owner()

## Connections
- [[AuthRequired_4]] - `references` [EXTRACTED]
- [[EmailSendRequest]] - `uses` [INFERRED]
- [[OwnerEmailRequest]] - `references` [EXTRACTED]
- [[Request_10]] - `references` [EXTRACTED]
- [[Send an email to the owner without exposing the recipient address in the…]] - `rationale_for` [EXTRACTED]
- [[email_send()]] - `calls` [EXTRACTED]
- [[forward.py]] - `contains` [EXTRACTED]
- [[post_9]] - `references` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/test_forward_streampy
