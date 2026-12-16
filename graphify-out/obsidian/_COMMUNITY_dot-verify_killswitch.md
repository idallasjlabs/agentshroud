---
type: community
members: 16
---

# .verify_killswitch

**Members:** 16 nodes

## Members
- [[dot-_log_verification_result()]] - code - gateway/security/killswitch_monitor.py
- [[dot-_send_verification_alert()]] - code - gateway/security/killswitch_monitor.py
- [[dot-_test_docker_available()]] - code - gateway/security/killswitch_monitor.py
- [[dot-_test_killswitch_mode()]] - code - gateway/security/killswitch_monitor.py
- [[dot-_test_script_exists()]] - code - gateway/security/killswitch_monitor.py
- [[dot-_test_script_permissions()]] - code - gateway/security/killswitch_monitor.py
- [[dot-_test_script_syntax()]] - code - gateway/security/killswitch_monitor.py
- [[dot-verify_killswitch()]] - code - gateway/security/killswitch_monitor.py
- [[Log verification result to file.]] - rationale - gateway/security/killswitch_monitor.py
- [[Send alert for verification failure.]] - rationale - gateway/security/killswitch_monitor.py
- [[Test a specific kill switch mode. Args mode The kill switch mode to test…]] - rationale - gateway/security/killswitch_monitor.py
- [[Test if Docker is available.]] - rationale - gateway/security/killswitch_monitor.py
- [[Test if the kill switch script exists.]] - rationale - gateway/security/killswitch_monitor.py
- [[Test if the kill switch script has correct permissions.]] - rationale - gateway/security/killswitch_monitor.py
- [[Test if the kill switch script has valid syntax.]] - rationale - gateway/security/killswitch_monitor.py
- [[Verify that the kill switch mechanism works without actually killing. Args…]] - rationale - gateway/security/killswitch_monitor.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/verify_killswitch
SORT file.name ASC
```

## Connections to other communities
- 8 edges to [[_COMMUNITY_KillSwitchMonitor]]
- 8 edges to [[_COMMUNITY_Any_2]]

## Top bridge nodes
- [[dot-verify_killswitch()]] - degree 10, connects to 2 communities
- [[dot-_log_verification_result()]] - degree 4, connects to 2 communities
- [[dot-_send_verification_alert()]] - degree 4, connects to 2 communities
- [[dot-_test_docker_available()]] - degree 4, connects to 2 communities
- [[dot-_test_killswitch_mode()]] - degree 4, connects to 2 communities
