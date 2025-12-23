# Module 4 — CI/CD for Terraform

## Goal

Make Terraform safe to run automatically:
reviewable plans, gated applies, secrets hygiene, and policy guardrails.

## What students will build

- CI pipeline that runs `fmt` + `validate` + `plan`
- “Gated apply” using environment protections
- A secure auth approach (OIDC recommended)
- Plan artifact retention for audits

## Labs

- Lab 1: `labs/lab-01-plan-in-ci-and-review-artifacts.md`
- Lab 2: `labs/lab-02-approval-gates-and-environment-protection.md`
- Lab 3: `labs/lab-03-secrets-and-oidc-auth.md`
- Lab 4: `labs/lab-04-policy-enforcement-and-guardrails.md`

## Repo templates

- `.github/workflows/terraform-plan.yml`
- `.github/workflows/terraform-apply.yml`
- `.github/workflows/terraform-plan-artifact.yml` (added in this module)


