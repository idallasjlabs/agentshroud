---
type: community
members: 17
---

# .submit

**Members:** 17 nodes

## Members
- [[dot-_append_audit_event()]] - code - gateway/approval_queue/queue.py
- [[dot-_expire_stale()]] - code - gateway/approval_queue/queue.py
- [[dot-_persist_pending_store()]] - code - gateway/approval_queue/queue.py
- [[dot-broadcast()]] - code - gateway/approval_queue/queue.py
- [[dot-cleanup_decided()]] - code - gateway/approval_queue/queue.py
- [[dot-decide()]] - code - gateway/approval_queue/queue.py
- [[dot-get_pending()]] - code - gateway/approval_queue/queue.py
- [[dot-submit()]] - code - gateway/approval_queue/queue.py
- [[Add an action to the approval queue Args request Approval request from agent…]] - rationale - gateway/approval_queue/queue.py
- [[Any_5]] - code
- [[Best-effort JSONL persistence for queue lifecycle events.]] - rationale - gateway/approval_queue/queue.py
- [[Check all pending items and expire those past timeout Returns List of expired…]] - rationale - gateway/approval_queue/queue.py
- [[Get all pending (not expired, not decided) items First expires any stale items.…]] - rationale - gateway/approval_queue/queue.py
- [[Persist queue items to disk for restart durability (best effort). Uses atomic…]] - rationale - gateway/approval_queue/queue.py
- [[Process an approval decision Args request_id Request UUID approved Whether…]] - rationale - gateway/approval_queue/queue.py
- [[Remove decided (approvedrejectedexpired) items older than max_age_seconds.…]] - rationale - gateway/approval_queue/queue.py
- [[Send a JSON message to all connected WebSocket clients Silently removes clients…]] - rationale - gateway/approval_queue/queue.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/submit
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_lifespan.py]]
- 3 edges to [[_COMMUNITY_EnhancedApprovalQueue]]
- 1 edge to [[_COMMUNITY_ApprovalRequest]]

## Top bridge nodes
- [[dot-submit()]] - degree 7, connects to 3 communities
- [[dot-decide()]] - degree 6, connects to 2 communities
- [[dot-get_pending()]] - degree 4, connects to 2 communities
- [[dot-_append_audit_event()]] - degree 6, connects to 1 community
- [[dot-broadcast()]] - degree 6, connects to 1 community
