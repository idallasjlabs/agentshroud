---
type: community
members: 2
---

# MemoryIntegrityMonitor Tamper Detection

**Members:** 2 nodes

## Members
- [[.test_non_owner_overlong_fqdn_does_not_queue_egress_preflight()]] - code - gateway/tests/test_telegram_proxy_inbound.py
- [[Domains over 253 chars should be rejected from preflight approval.]] - rationale - gateway/tests/test_telegram_proxy_inbound.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/MemoryIntegrityMonitor_Tamper_Detection
SORT file.name ASC
```

## Connections to other communities
- 5 edges to [[_COMMUNITY_TelegramAPIProxy]]
- 1 edge to [[_COMMUNITY_MemoryIntegrityMonitor]]

## Top bridge nodes
- [[.test_non_owner_overlong_fqdn_does_not_queue_egress_preflight()]] - degree 7, connects to 2 communities