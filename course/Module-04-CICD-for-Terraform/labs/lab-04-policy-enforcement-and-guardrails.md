# Lab 4 — Policy enforcement (linting + guardrails)

## Objective

Add automated checks so unsafe Terraform never reaches apply.

## Suggested guardrails

- `terraform fmt` / `validate`
- static analysis (tfsec/checkov)
- linting (tflint)
- policy as code (OPA/Conftest or Sentinel-style rules)

## Tasks

1) Pick 3 checks to enforce on PRs.

2) Define what happens on failure:
- block merge
- allow override with justification

3) Identify “highest leverage” enterprise policies:
- public S3 buckets forbidden
- security groups must not allow 0.0.0.0/0 to sensitive ports
- mandatory tags

## Deliverable

Write-up describing:
- chosen checks + rationale
- examples of policies
- how developers get fast feedback


