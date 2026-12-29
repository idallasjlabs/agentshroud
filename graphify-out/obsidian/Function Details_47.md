---
source_file: "docs/vault/02 - Modules/Security Modules/session_security.py.md"
type: "document"
community: "Per-Agent Container Isolation Architecture"
location: "L40"
tags:
  - graphify/document
  - graphify/EXTRACTED
  - community/Per-Agent_Container_Isolation_Architecture
---

# Function Details

## Connections
- [[SessionManager.__init__(max_session_age, max_sessions_per_ip, rate_limit_window)]] - `contains` [EXTRACTED]
- [[SessionManager.cleanup_expired()]] - `contains` [EXTRACTED]
- [[SessionManager.create_session(ip, user_agent)]] - `contains` [EXTRACTED]
- [[SessionManager.destroy_session(session_id)]] - `contains` [EXTRACTED]
- [[SessionManager.register_event_source(session_id, source)]] - `contains` [EXTRACTED]
- [[SessionManager.rotate_session(old_session_id, ip, user_agent)]] - `contains` [EXTRACTED]
- [[SessionManager.validate_event(session_id, source, event)]] - `contains` [EXTRACTED]
- [[SessionManager.validate_session(session_id, ip, user_agent)]] - `contains` [EXTRACTED]
- [[session_security.py_2]] - `contains` [EXTRACTED]

#graphify/document #graphify/EXTRACTED #community/Per-Agent_Container_Isolation_Architecture