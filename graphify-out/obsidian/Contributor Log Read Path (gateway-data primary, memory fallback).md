---
source_file: "docker/config/openclaw/cron/prompts/collaborator-report-morning.txt"
type: "concept"
community: ".process_tool_call()"
tags:
  - graphify/concept
  - graphify/EXTRACTED
  - community/process_tool_call
---

# Contributor Log Read Path (gateway-data primary, memory fallback)

## Connections
- [[Collaborator Daily Digest Cron Prompt]] - `shares_data_with` [EXTRACTED]
- [[Collaborator Report (Morning) Cron Prompt]] - `shares_data_with` [EXTRACTED]
- [[Collaborator Report - Evening Job]] - `shares_data_with` [EXTRACTED]

#graphify/concept #graphify/EXTRACTED #community/process_tool_call