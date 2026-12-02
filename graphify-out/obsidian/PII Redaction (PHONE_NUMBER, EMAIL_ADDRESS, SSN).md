---
source_file: "docs/diagrams/images/diagram-09-data-lineage.svg"
type: "concept"
community: "Community 1080"
tags:
  - graphify/concept
  - graphify/EXTRACTED
  - community/Community_1080
---

# PII Redaction ([PHONE_NUMBER], [EMAIL_ADDRESS], [SSN])

## Connections
- [[content_hash = SHA-256(sanitized)]] - `calls` [EXTRACTED]
- [[ledger row (id, timestamp, source, hashes, sanitized flag, expires_at)]] - `shares_data_with` [EXTRACTED]
- [[original_content_hash = SHA-256(raw)]] - `calls` [EXTRACTED]

#graphify/concept #graphify/EXTRACTED #community/Community_1080