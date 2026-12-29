---
source_file: "docs/diagrams/images/diagram-17-state-bot-session.png"
type: "image"
community: "._can_use_tool_impl()"
tags:
  - graphify/image
  - graphify/EXTRACTED
  - community/_can_use_tool_impl
---

# Bot Session State Diagram (fresh → active → idle/compacting → reset)

## Connections
- [[OpenClaw auto-compaction (reserveTokensFloor=4000; triggers at ~196K of 200K tokens; hard overflow 200K after 3 failed retries → session reset)]] - `conceptually_related_to` [EXTRACTED]

#graphify/image #graphify/EXTRACTED #community/_can_use_tool_impl