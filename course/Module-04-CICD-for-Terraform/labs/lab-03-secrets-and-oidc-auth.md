# Lab 3 — Secrets management & OIDC auth

## Objective

Stop using long-lived cloud keys in CI. Use short-lived auth (OIDC) and scoped roles.

## Tasks

1) Explain the risk of long-lived access keys in CI.

2) Design a GitHub Actions OIDC approach:
- one role per environment
- minimal permissions (least privilege)
- session tagging / source identity

3) Identify secrets that must still exist:
- backend bucket/table names
- KMS key ARN
- (optionally) Terraform variables

## Deliverable

One-page design doc:
- OIDC trust conditions
- role permissions boundaries
- how you rotate/monitor access


