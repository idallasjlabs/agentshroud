---
type: community
members: 2
---

# Env-split cron reconciliation (AGENTSHROUD_PROD_CRON_KEEP)

**Members:** 2 nodes

## Members
- [[Env-split cron reconciliation (AGENTSHROUD_PROD_CRON_KEEP)]] - rationale - docker/bots/hermes/init-config.sh
- [[Missing-secret visibility banner (expected secrets loop)]] - rationale - docker/bots/hermes/start.sh

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Env-split_cron_reconciliation_AGENTSHROUD_PROD_CRON_KEEP
SORT file.name ASC
```
