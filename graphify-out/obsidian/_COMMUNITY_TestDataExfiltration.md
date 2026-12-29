---
type: community
members: 13
---

# TestDataExfiltration

**Members:** 13 nodes

## Members
- [[AgentShroud Semgrep SAST Configuration]] - document - .semgrep.yml
- [[FR3 System Integrity]] - concept - docs/compliance/iec-62443-matrix.md
- [[Re-enable Seccomp Profiles (ARM64 syscalls)]] - rationale - docs/architecture/PHASE_3A_3B_IMPLEMENTATION.md
- [[Rule agentshroud-assert-security-check]] - concept - .semgrep.yml
- [[Rule agentshroud-hardcoded-password]] - concept - .semgrep.yml
- [[Rule agentshroud-log-sensitive-key]] - concept - .semgrep.yml
- [[Rule agentshroud-path-traversal-open]] - concept - .semgrep.yml
- [[Rule agentshroud-pickle-load]] - concept - .semgrep.yml
- [[Rule agentshroud-sql-injection]] - concept - .semgrep.yml
- [[Rule agentshroud-ssrf-httpx]] - concept - .semgrep.yml
- [[Rule agentshroud-ssrf-requests]] - concept - .semgrep.yml
- [[Rule agentshroud-subprocess-shell-true]] - concept - .semgrep.yml
- [[Rule agentshroud-subprocess-unvalidated-input]] - concept - .semgrep.yml

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/TestDataExfiltration
SORT file.name ASC
```
