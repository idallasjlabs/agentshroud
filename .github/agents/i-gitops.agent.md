---
name: i-gitops
description: "Manage infrastructure and configuration via Git: declarative desired state, drift detection, and automated reconciliation. Use for infrastructure-as-code changes, Kubernetes manifests, or any config that should be version-controlled and auto-applied. Detects configuration drift between desired and actual state."
---

> **[Copilot Standalone Mode]** Complete this task using direct MCP tool calls.
> Do **not** invoke or reference other agents by name — all capabilities are
> available through the MCP tools configured in `.github/mcp.json`.


# Skill: GitOps (Git as the source of truth for infrastructure and config)

Principle: the desired state is declared in Git, changed only by pull request, and applied by automation that also reports drift. A console change that is not in Git is either drift to revert or a change to codify.

## Steps
1. **Find the desired state.** Locate the IaC and config for the target (Terraform/OpenTofu, CloudFormation/CDK, Kubernetes manifests or Helm/Kustomize, Nix flakes, Ansible). Note the state backend (for example S3 + lock table) and who can apply.
2. **Detect drift before changing anything.** Run a read-only plan against the real environment (`terraform plan -detailed-exitcode`, `cdk diff`, `kubectl diff -k`, `nix flake check` / `home-manager build`). Exit code 2 or a non-empty diff means drift: list each item and classify it as "revert" or "codify".
3. **Make the change declaratively.** Edit the code, never the live resource. Keep one logical change per PR. Pin versions of providers, modules, charts, images (by digest) and third-party CI actions (by commit SHA).
4. **Review the plan, not just the diff.** Put the plan output in the PR. Flag replacements and deletions of stateful resources (databases, buckets, volumes) and any IAM widening; those need explicit approval.
5. **Validate in CI.** Format and lint (`terraform fmt -check`, `tflint`, `kubeconform`), policy checks (`checkov`, OPA/Conftest), secret scan (gitleaks), and a plan against a non-production environment.
6. **Apply through automation.** Merge triggers the apply (CI job or a reconciler such as Argo CD/Flux) for non-production first, then production with an approval gate. Nobody applies from a laptop except a documented break-glass procedure.
7. **Verify and reconcile.** After apply, re-run the plan: it must be empty. Schedule a recurring drift check (for example daily `plan -detailed-exitcode`) that opens a ticket when drift appears.
8. **Rollback.** Revert the PR and let automation apply the previous state. For destructive changes, confirm backups or snapshots exist before the original apply.

## Evidence to show
- The pre-change drift report and how each item was resolved.
- The plan output attached to the PR, and the empty post-apply plan.
- CI results for lint, policy and secret scans.

## Output
A PR containing the declarative change, plan output, risk notes (replacements, deletions, IAM changes), rollback steps, and the drift-check schedule if one was added.

## Guardrails
- No secrets in Git: reference a secret manager or encrypted values (SOPS, sealed secrets) and keep keys out of the repo.
- Tag cloud resources per the tagging standard (FOD tags for Fluence AWS).
- Never import, delete or move state (`terraform state rm/mv`) without a backup of the state file and a written reason in the PR.
