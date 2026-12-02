---
source_file: "gateway/tests/test_security_audit_advanced.py"
type: "code"
community: "Community 950"
location: "L511"
tags:
  - graphify/code
  - graphify/EXTRACTED
  - community/Community_950
---

# TestPrivilegeEscalation

## Connections
- [[.test_consent_required_for_sensitive_ops()]] - `method` [EXTRACTED]
- [[.test_session_cannot_impersonate()]] - `method` [EXTRACTED]
- [[.test_subagent_monitor_tracks_events()]] - `method` [EXTRACTED]
- [[.test_trust_cannot_exceed_max()]] - `method` [EXTRACTED]
- [[.test_unregistered_agent_blocked()]] - `method` [EXTRACTED]
- [[.test_violation_drops_trust_significantly()]] - `method` [EXTRACTED]
- [[ConsentDecision]] - `uses` [INFERRED]
- [[Session]] - `uses` [INFERRED]
- [[SubagentEventType]] - `uses` [INFERRED]
- [[Test trust boundaries and privilege escalation prevention.]] - `rationale_for` [EXTRACTED]
- [[TrustManager]] - `uses` [INFERRED]
- [[test_security_audit_advanced.py]] - `contains` [EXTRACTED]

#graphify/code #graphify/EXTRACTED #community/Community_950