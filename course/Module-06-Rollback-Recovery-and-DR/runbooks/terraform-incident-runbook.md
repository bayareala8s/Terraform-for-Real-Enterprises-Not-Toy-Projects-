# Terraform incident runbook (template)

## 1) Triage

- **Impact**: what is broken, who is affected, severity
- **Scope**: which env/account/region
- **Recent changes**: PRs, applies, manual changes

## 2) Containment

- Freeze applies to impacted stacks (lock down CI / approvals)
- Confirm no parallel applies are running
- Capture logs (CI run logs, plan/apply output)

## 3) Diagnosis

- Re-run `terraform plan` (read-only) to understand desired vs actual
- Check state backend health (S3 object, DynamoDB locks)
- Check cloud provider events (CloudTrail, service health)

## 4) Recovery options

- Retry apply (transient error)
- Forward fix (preferred if it reduces risk)
- Git revert + re-apply (if safe)
- State repair (only with approvals; see checklist)

## 5) Post-incident

- Root cause summary
- Action items (guardrails, tests, policies)
- Evidence retention (plans, approvals, logs)


