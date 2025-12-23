# Lab 1 — `terraform plan` in CI + review artifacts

## Objective

Make infrastructure changes **reviewable** by generating a plan in CI and attaching it to the PR workflow.

## Tasks

1) Ensure CI always runs:
- `terraform fmt -check`
- `terraform init -backend=false`
- `terraform validate`

2) Add a plan job (template):
- initialize with backend config
- run `terraform plan -no-color`
- upload the plan output as an artifact

3) Decide what’s “required to merge”:
- validate-only vs validate+plan
- per-environment plans vs only `dev`

## Deliverable

Short write-up explaining:
- why plans are valuable in review
- how plan artifacts support audits


