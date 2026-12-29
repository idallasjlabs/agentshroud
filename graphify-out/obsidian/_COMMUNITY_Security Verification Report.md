---
type: community
members: 8
---

# Security Verification Report

**Members:** 8 nodes

## Members
- [[._validate_container_runtime_config()]] - code - gateway/security/network_validator.py
- [[.test_network_security_finding_structure()]] - code - gateway/tests/test_network_validator.py
- [[.validate_runtime_configuration()]] - code - gateway/security/network_validator.py
- [[A network security finding.]] - rationale - gateway/security/network_validator.py
- [[NetworkSecurityFinding]] - code - gateway/security/network_validator.py
- [[Test NetworkSecurityFinding dataclass structure.]] - rationale - gateway/tests/test_network_validator.py
- [[Validate a single container's runtime network configuration.]] - rationale - gateway/security/network_validator.py
- [[Validate runtime network configuration using Docker API.]] - rationale - gateway/security/network_validator.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Security_Verification_Report
SORT file.name ASC
```

## Connections to other communities
- 7 edges to [[_COMMUNITY_AlertTelegramRelay]]
- 2 edges to [[_COMMUNITY_PHASE_3A_3B_IMPLEMENTATION]]
- 2 edges to [[_COMMUNITY_Canvas Skill]]
- 1 edge to [[_COMMUNITY_1.4 Implementation Plan]]
- 1 edge to [[_COMMUNITY_Validation Runner Specialist]]

## Top bridge nodes
- [[NetworkSecurityFinding]] - degree 13, connects to 3 communities
- [[.validate_runtime_configuration()]] - degree 5, connects to 2 communities
- [[._validate_container_runtime_config()]] - degree 4, connects to 1 community
- [[.test_network_security_finding_structure()]] - degree 3, connects to 1 community