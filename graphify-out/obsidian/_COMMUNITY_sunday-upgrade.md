---
type: community
members: 12
---

# sunday-upgrade.md

**Members:** 12 nodes

## Members
- [[Dated Competitive Report Artifact (competitive-report-YYYY-MM-DD.md)]] - concept - docker/config/hermes/cron/prompts/hermes-competitive-landscape-update-am-pm.txt
- [[Gateway op-proxy Credential Broker]] - concept - docker/config/hermes/cron/prompts/jira-weekly-review.txt
- [[Keep Atlassian Account Non-Idle]] - rationale - docker/config/hermes/cron/prompts/jira-weekly-review.txt
- [[Mandatory --html Flag Rule]] - rationale - docker/config/hermes/cron/prompts/hermes-competitive-intelligence-email-am-pm.txt
- [[No .py Writes to tmp (workspace-only renderer scripts)]] - rationale - docker/config/hermes/cron/prompts/hermes-competitive-intelligence-email-am-pm.txt
- [[No execute_code  python3 -c  pip install in Cron Mode]] - rationale - docker/config/hermes/cron/prompts/newsletter-coding-agent-clis.txt
- [[Prompt Hermes Competitive Intelligence Email (AMPM)]] - document - docker/config/hermes/cron/prompts/hermes-competitive-intelligence-email-am-pm.txt
- [[Prompt jira-weekly-review]] - document - docker/config/hermes/cron/prompts/jira-weekly-review.txt
- [[SCRUM-81 Weekly Review Ticket]] - concept - docker/config/hermes/cron/prompts/jira-weekly-review.txt
- [[agentshroud-email-send.sh Gateway Email Sender]] - concept - docker/config/hermes/cron/prompts/hermes-competitive-intelligence-email-am-pm.txt
- [[jira_weekly_review.py Pre-Committed Posting Script]] - concept - docker/config/hermes/cron/prompts/jira-weekly-review.txt
- [[render_md_email.py Markdown-to-Inline-CSS Email Renderer]] - concept - docker/config/hermes/cron/prompts/hermes-competitive-intelligence-email-am-pm.txt

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/sunday-upgrademd
SORT file.name ASC
```

## Connections to other communities
- 1 edge to [[_COMMUNITY_Local-Model Job Quality Matrix]]
- 1 edge to [[_COMMUNITY_Skill UI Expert (UI)]]

## Top bridge nodes
- [[Prompt jira-weekly-review]] - degree 4, connects to 1 community
- [[Dated Competitive Report Artifact (competitive-report-YYYY-MM-DD.md)]] - degree 2, connects to 1 community