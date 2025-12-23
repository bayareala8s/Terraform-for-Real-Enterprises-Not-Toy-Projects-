# Lab 2 — Cross-account IAM assume-role (enterprise-safe)

## Objective

Implement a cross-account access approach that is auditable and least-privilege.

## Concepts to cover

- IAM role trust policies vs permission policies
- External IDs and conditions (when applicable)
- Break-glass vs standard access paths
- CI runners using short-lived credentials (OIDC) + role assumption

## Tasks

1) Define two roles:
- **Workload deploy role** (used by CI to deploy to a workload account)
- **Read-only audit role** (used by security/audit tooling)

2) For each role, specify:
- Who/what can assume it (principal)
- Required conditions (e.g., session tags, MFA, source identity)
- Permissions scope (what it can do)

3) Write the trust policy JSON for each role (pseudo is acceptable).

## Deliverable

Markdown document describing:
- roles, trust conditions, and permission boundaries
- what you would log/alert on (CloudTrail + IAM Access Analyzer)


