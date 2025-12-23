# Instructor guide — Module 1

## Teaching goals

Students should be able to explain:
- why local state fails in teams
- what locking prevents
- how repo structure controls blast radius
- how CI makes infra changes reviewable and auditable

## Suggested pacing (2.5–3 hours)

- 20 min: lecture + discussion (why IaC breaks at scale)
- 30 min: Lab 1 (repo structure)
- 45 min: Lab 2 (bootstrap backend + configure dev)
- 30 min: Lab 3 (locking + recovery scenarios)
- 15 min: recap + Q&A

## Common student issues

- Missing AWS auth or wrong region/account
- Confusing bucket name vs bucket ARN
- Forgetting `terraform init -backend-config=backend.hcl`
- Trying to commit `backend.hcl` / `terraform.tfvars` (explain why secrets/env-specific config stays out of git)

## “Enterprise realism” talking points

- Bootstrap is often separated and owned by platform/security.
- CI runners use short-lived credentials (OIDC) and scoped roles.
- Production applies require approvals, policy checks, and change tickets.


