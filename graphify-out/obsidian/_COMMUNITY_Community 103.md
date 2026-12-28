---
type: community
members: 32
---

# Community 103

**Members:** 32 nodes

## Members
- [[.test_returns_false_when_file_missing()]] - code - gateway/tests/test_daily_cve_report.py
- [[.test_returns_false_when_sent_yesterday()]] - code - gateway/tests/test_daily_cve_report.py
- [[.test_returns_true_when_sent_today()]] - code - gateway/tests/test_daily_cve_report.py
- [[Any_46]] - code - gateway/security/daily_cve_report.py
- [[Background loop checks for new upstream agent CVEs once per day at report_hour]] - rationale - gateway/security/daily_cve_report.py
- [[Background loop pull the GHSA feed as source of truth once per day.      This i]] - rationale - gateway/security/daily_cve_report.py
- [[Background loop sends one CVE report per day at ``report_hour`` UTC.      Runs]] - rationale - gateway/security/daily_cve_report.py
- [[Check if a Trivy report was already sent today (disk-based, secondary to _sent_d]] - rationale - gateway/security/daily_cve_report.py
- [[Check if the GHSA ingest already ran today (disk-based, secondary guard).]] - rationale - gateway/security/daily_cve_report.py
- [[Check if the upstream CVE watch already ran today (disk-based).]] - rationale - gateway/security/daily_cve_report.py
- [[Fetch one agent's upstream CVEs, alert via Telegram, honestly.      Runs a singl]] - rationale - gateway/security/daily_cve_report.py
- [[Per-agent GHSA ids already alerted. Unreadable state means alert again, never si]] - rationale - gateway/security/daily_cve_report.py
- [[Return the CVE-pipeline config for bot_id (raises KeyError if unknown).      A]] - rationale - gateway/security/agent_cve_registry.py
- [[Return the resolved GitHub advisory repo slug for bot_id.      Honors the per-]] - rationale - gateway/security/agent_cve_registry.py
- [[Run the upstream CVE check for EVERY registered agent, independently.      Itera]] - rationale - gateway/security/daily_cve_report.py
- [[Send a message via Telegram Bot API. Returns True on success.      ``text`` is d]] - rationale - gateway/security/daily_cve_report.py
- [[TestAlreadySentToday]] - code - gateway/tests/test_daily_cve_report.py
- [[_already_checked_upstream_today()]] - code - gateway/security/daily_cve_report.py
- [[_already_ingested_ghsa_today()]] - code - gateway/security/daily_cve_report.py
- [[_already_sent_today()]] - code - gateway/security/daily_cve_report.py
- [[_load_alerted_ghsa()]] - code - gateway/security/daily_cve_report.py
- [[_save_alerted_ghsa()]] - code - gateway/security/daily_cve_report.py
- [[_send_telegram()]] - code - gateway/security/daily_cve_report.py
- [[agent_cve_registry.py]] - code - gateway/security/agent_cve_registry.py
- [[cve_report_scheduler()]] - code - gateway/security/daily_cve_report.py
- [[daily_cve_report.py]] - code - gateway/security/daily_cve_report.py
- [[get_agent_cve_source()]] - code - gateway/security/agent_cve_registry.py
- [[get_agent_ghsa_repo()]] - code - gateway/security/agent_cve_registry.py
- [[ghsa_ingest_scheduler()]] - code - gateway/security/daily_cve_report.py
- [[run_upstream_cve_check()]] - code - gateway/security/daily_cve_report.py
- [[run_upstream_cve_check_all_agents()]] - code - gateway/security/daily_cve_report.py
- [[upstream_cve_check_scheduler()]] - code - gateway/security/daily_cve_report.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_103
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_Community 513]]
- 4 edges to [[_COMMUNITY_Community 64]]
- 4 edges to [[_COMMUNITY_Community 66]]
- 4 edges to [[_COMMUNITY_Community 342]]
- 3 edges to [[_COMMUNITY_Community 585]]
- 3 edges to [[_COMMUNITY_Community 711]]
- 3 edges to [[_COMMUNITY_Community 676]]
- 3 edges to [[_COMMUNITY_Community 277]]
- 2 edges to [[_COMMUNITY_Community 1158]]
- 1 edge to [[_COMMUNITY_Community 38]]
- 1 edge to [[_COMMUNITY_Community 37]]
- 1 edge to [[_COMMUNITY_Community 1395]]

## Top bridge nodes
- [[daily_cve_report.py]] - degree 27, connects to 9 communities
- [[Any_46]] - degree 6, connects to 3 communities
- [[agent_cve_registry.py]] - degree 5, connects to 3 communities
- [[run_upstream_cve_check()]] - degree 10, connects to 2 communities
- [[get_agent_ghsa_repo()]] - degree 6, connects to 2 communities