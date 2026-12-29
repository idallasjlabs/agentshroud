---
type: community
members: 9
---

# Production Safety Checklist (PROD-SAFETY)

**Members:** 9 nodes

## Members
- [[4. Defense-in-Depth Container Security]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.1 Build-Time Image Scanning (Trivy)]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.2 Runtime Malware Detection (ClamAV)]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.3 Runtime Syscall Monitoring (Falco)]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.4 Host Integrity Monitoring (Wazuh)]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.5 Compliance Scanning (OpenSCAP)]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.6 Daily Security Health Report]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.7 Zero-Configuration Security]] - document - docs/papers/agentshroud-whitepaper.md
- [[4.8 Container Security — Competitive Comparison]] - document - docs/papers/agentshroud-whitepaper.md

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Production_Safety_Checklist_PROD-SAFETY
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_pick_latest_stable()]]

## Top bridge nodes
- [[4. Defense-in-Depth Container Security]] - degree 9, connects to 1 community