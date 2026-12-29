---
type: community
members: 50
---

# AgentShroud v0.9.0 — Human Interface Testing Gui

**Members:** 50 nodes

## Members
- [[.test_detect_apple()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_detect_docker()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_detect_multiple()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_detect_none()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_detect_podman()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_get_features_apple()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_get_features_docker()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_get_features_podman()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_missing_features()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_security_comparison()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_security_options_apple()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_security_options_docker()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_security_options_podman()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_security_options_unknown()]] - code - gateway/tests/test_runtime_engines.py
- [[.test_warn_missing()]] - code - gateway/tests/test_runtime_engines.py
- [[A security feature with runtime support info.]] - rationale - gateway/runtime/security.py
- [[Aggregate security report.]] - rationale - gateway/web/api.py
- [[Auto-detect which container runtimes are available on this system.]] - rationale - gateway/runtime/__init__.py
- [[Check system prerequisites for installation.]] - rationale - gateway/web/installer.py
- [[Full system status including all services and runtime info.]] - rationale - gateway/web/api.py
- [[Get available runtimes with recommendations.]] - rationale - gateway/web/installer.py
- [[InstallConfig]] - code - gateway/web/installer.py
- [[PrerequisiteCheck]] - code - gateway/web/installer.py
- [[Request_9]] - code - gateway/web/installer.py
- [[Return a comparison dict {feature_name {runtime supported}}.]] - rationale - gateway/runtime/security.py
- [[Return features NOT available for a given runtime.]] - rationale - gateway/runtime/security.py
- [[Return features available for a given runtime.]] - rationale - gateway/runtime/security.py
- [[Return recommended security CLI options for a runtime.]] - rationale - gateway/runtime/security.py
- [[Return warning messages for missing security features.]] - rationale - gateway/runtime/security.py
- [[SecurityFeature]] - code - gateway/runtime/security.py
- [[Serve the installer wizard HTML.]] - rationale - gateway/web/installer.py
- [[Start the installation process.      This endpoint kicks off the install and ret]] - rationale - gateway/web/installer.py
- [[TestDetectRuntime]] - code - gateway/tests/test_runtime_engines.py
- [[TestSecurityFeatures]] - code - gateway/tests/test_runtime_engines.py
- [[Validate runtime name to prevent attribute access injection.]] - rationale - gateway/runtime/security.py
- [[_validate_runtime()]] - code - gateway/runtime/security.py
- [[check_prerequisites()]] - code - gateway/web/installer.py
- [[detect_runtime()]] - code - gateway/runtime/__init__.py
- [[get_features_for_runtime()]] - code - gateway/runtime/security.py
- [[get_missing_features()]] - code - gateway/runtime/security.py
- [[get_runtimes()]] - code - gateway/web/installer.py
- [[get_security_comparison()]] - code - gateway/runtime/security.py
- [[get_security_options()]] - code - gateway/runtime/security.py
- [[get_status()]] - code - gateway/web/api.py
- [[installer.py]] - code - gateway/web/installer.py
- [[installer_page()]] - code - gateway/web/installer.py
- [[security.py]] - code - gateway/runtime/security.py
- [[security_report()]] - code - gateway/web/api.py
- [[start_install()]] - code - gateway/web/installer.py
- [[warn_missing_features()]] - code - gateway/runtime/security.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/AgentShroud_v090__Human_Interface_Testing_Gui
SORT file.name ASC
```

## Connections to other communities
- 10 edges to [[_COMMUNITY_Skill UX Expert (UX)]]
- 8 edges to [[_COMMUNITY_ServiceManager]]
- 7 edges to [[_COMMUNITY_PermissionLevel]]
- 2 edges to [[_COMMUNITY_ingest_apimain.py]]
- 2 edges to [[_COMMUNITY_PodmanEngine]]
- 2 edges to [[_COMMUNITY_run_test()]]

## Top bridge nodes
- [[TestSecurityFeatures]] - degree 16, connects to 4 communities
- [[TestDetectRuntime]] - degree 11, connects to 4 communities
- [[detect_runtime()]] - degree 14, connects to 3 communities
- [[get_security_comparison()]] - degree 9, connects to 2 communities
- [[warn_missing_features()]] - degree 9, connects to 2 communities