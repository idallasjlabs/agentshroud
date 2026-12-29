---
type: community
members: 50
---

# xurl — Agent Skill Reference

**Members:** 50 nodes

## Members
- [[.__init__()_95]] - code - gateway/security/git_guard.py
- [[._analyze_file_content()]] - code - gateway/security/git_guard.py
- [[._analyze_script_content()]] - code - gateway/security/git_guard.py
- [[._analyze_script_file()]] - code - gateway/security/git_guard.py
- [[._make_hook()]] - code - gateway/tests/test_git_guard.py
- [[._quarantine_suspicious_files()]] - code - gateway/security/git_guard.py
- [[._scan_git_hooks()]] - code - gateway/security/git_guard.py
- [[._scan_package_json()]] - code - gateway/security/git_guard.py
- [[._scan_pyproject_toml()]] - code - gateway/security/git_guard.py
- [[._scan_setup_py()]] - code - gateway/security/git_guard.py
- [[.scan_content()]] - code - gateway/security/git_guard.py
- [[.scan_git_repository()]] - code - gateway/security/git_guard.py
- [[.test_clean_hook_passes()]] - code - gateway/tests/test_git_guard.py
- [[.test_clean_repo_no_findings()]] - code - gateway/tests/test_git_guard.py
- [[.test_curl_in_hook_flagged()]] - code - gateway/tests/test_git_guard.py
- [[.test_default_mode_is_enforce()_6]] - code - gateway/tests/test_round2_hardening.py
- [[.test_finding_has_file_path()]] - code - gateway/tests/test_git_guard.py
- [[.test_git_guard_detects_credential_patterns()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_git_guard_no_path_leak()]] - code - gateway/tests/test_security_audit_advanced.py
- [[.test_nc_flagged()]] - code - gateway/tests/test_git_guard.py
- [[.test_no_git_dir_returns_empty()]] - code - gateway/tests/test_git_guard.py
- [[.test_reverse_shell_flagged()]] - code - gateway/tests/test_git_guard.py
- [[.test_sanitize_reason_preserves_simple_text()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_sanitize_reason_strips_file_paths()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_sanitize_reason_strips_module_paths()]] - code - gateway/tests/test_round2_hardening.py
- [[.test_wget_flagged()]] - code - gateway/tests/test_git_guard.py
- [[A security finding in git hooks or install scripts.]] - rationale - gateway/security/git_guard.py
- [[Analyze a script file for malicious patterns.]] - rationale - gateway/security/git_guard.py
- [[Analyze file content for malicious patterns.]] - rationale - gateway/security/git_guard.py
- [[Analyze script content string for malicious patterns.]] - rationale - gateway/security/git_guard.py
- [[Args             mode 'monitor' (log findings) or 'enforce' (quarantine suspic]] - rationale - gateway/security/git_guard.py
- [[Convenience function to scan a repository.]] - rationale - gateway/security/git_guard.py
- [[Git guard errors shouldn't expose full file paths.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[Git guard should catch credential patterns.]] - rationale - gateway/tests/test_security_audit_advanced.py
- [[GitGuard]] - code - gateway/security/git_guard.py
- [[Monitor and analyze git hooks and package installation scripts.]] - rationale - gateway/security/git_guard.py
- [[Move suspicious files to quarantine directory.]] - rationale - gateway/security/git_guard.py
- [[Path_15]] - code - gateway/security/git_guard.py
- [[Scan a git repository for malicious hooks and scripts.          Args]] - rationale - gateway/security/git_guard.py
- [[Scan arbitrary text content for malicious gitsupply-chain patterns.          Th]] - rationale - gateway/security/git_guard.py
- [[Scan git hooks directory for malicious content.]] - rationale - gateway/security/git_guard.py
- [[Scan package.json for suspicious install scripts.]] - rationale - gateway/security/git_guard.py
- [[Scan pyproject.toml for suspicious build scripts.]] - rationale - gateway/security/git_guard.py
- [[Scan setup.py for suspicious installation scripts.]] - rationale - gateway/security/git_guard.py
- [[SecurityFinding]] - code - gateway/security/git_guard.py
- [[TestGitGuard]] - code - gateway/tests/test_git_guard.py
- [[TestNotifyUserBlockedSanitization]] - code - gateway/tests/test_round2_hardening.py
- [[git_guard.py]] - code - gateway/security/git_guard.py
- [[scan_repository()]] - code - gateway/security/git_guard.py
- [[test_git_guard.py]] - code - gateway/tests/test_git_guard.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/xurl__Agent_Skill_Reference
SORT file.name ASC
```

## Connections to other communities
- 35 edges to [[_COMMUNITY_api.py]]
- 12 edges to [[_COMMUNITY_Canvas Skill]]
- 5 edges to [[_COMMUNITY_soc.js]]
- 3 edges to [[_COMMUNITY_ProxyDashboard]]
- 2 edges to [[_COMMUNITY_MCPInspector]]
- 2 edges to [[_COMMUNITY_ConsentFramework]]
- 1 edge to [[_COMMUNITY_TrustManager]]
- 1 edge to [[_COMMUNITY_scanner_integration.py]]
- 1 edge to [[_COMMUNITY_test_llm_proxy_failover.py]]
- 1 edge to [[_COMMUNITY_test_daily_cve_report.py]]
- 1 edge to [[_COMMUNITY_SecureBrowser - Enterprise Secure Browser Automa]]
- 1 edge to [[_COMMUNITY_TestNewPatternsV080]]

## Top bridge nodes
- [[GitGuard]] - degree 81, connects to 9 communities
- [[TestNotifyUserBlockedSanitization]] - degree 10, connects to 4 communities
- [[git_guard.py]] - degree 5, connects to 1 community
- [[scan_repository()]] - degree 5, connects to 1 community
- [[.test_git_guard_no_path_leak()]] - degree 3, connects to 1 community