---
type: community
members: 19
---

# Community 301

**Members:** 19 nodes

## Members
- [[.__init__()_128]] - code - gateway/security/rbac.py
- [[._build_permission_matrix()]] - code - gateway/security/rbac.py
- [[.audit_privilege_change()]] - code - gateway/security/rbac.py
- [[.can_user_manage_user()]] - code - gateway/security/rbac.py
- [[.get_role_hierarchy()]] - code - gateway/security/rbac.py
- [[.get_user_permissions_summary()]] - code - gateway/security/rbac.py
- [[.get_user_role()]] - code - gateway/security/rbac.py
- [[.is_privilege_escalation()]] - code - gateway/security/rbac.py
- [[.set_user_role()]] - code - gateway/security/rbac.py
- [[Build the permission matrix for all roles.]] - rationale - gateway/security/rbac.py
- [[Check if one user can manage another user.]] - rationale - gateway/security/rbac.py
- [[Get a summary of permissions for a user.]] - rationale - gateway/security/rbac.py
- [[Get role hierarchy levels (higher number = more privileges).]] - rationale - gateway/security/rbac.py
- [[Get the role for a user.]] - rationale - gateway/security/rbac.py
- [[Initialize RBAC manager with configuration.]] - rationale - gateway/security/rbac.py
- [[Log privilege changes; emit WARNING for escalations (unusual patterns).]] - rationale - gateway/security/rbac.py
- [[Return True if changing from_role → to_role represents an escalation.]] - rationale - gateway/security/rbac.py
- [[Role]] - code - gateway/security/rbac.py
- [[Set a user's role (owner-only operation).]] - rationale - gateway/security/rbac.py

## Live Query (requires Dataview plugin)

```dataview
TABLE source_file, type FROM #community/Community_301
SORT file.name ASC
```

## Connections to other communities
- 12 edges to [[_COMMUNITY_Community 278]]
- 10 edges to [[_COMMUNITY_Community 9]]

## Top bridge nodes
- [[Role]] - degree 9, connects to 2 communities
- [[.get_user_role()]] - degree 8, connects to 2 communities
- [[.set_user_role()]] - degree 7, connects to 2 communities
- [[._build_permission_matrix()]] - degree 6, connects to 2 communities
- [[.__init__()_128]] - degree 5, connects to 2 communities