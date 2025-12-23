# Lab 4 — Policy as code guardrails

## Objective

Define and enforce policies that prevent insecure or non-compliant infrastructure.

## Tasks

1) Pick 3 policies and define pass/fail rules, for example:
- S3 buckets must block public access
- Security groups must not allow 0.0.0.0/0 to sensitive ports
- Mandatory tags must exist

2) Decide enforcement points:
- pre-commit (developer laptop)
- PR checks (CI)
- apply gate (policy must pass to apply)

3) Define exceptions:
- how to request an exception
- how to document and time-box it

## Deliverable

Policy document (markdown) + an enforcement plan.


