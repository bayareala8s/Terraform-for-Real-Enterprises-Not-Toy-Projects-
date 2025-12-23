# Module 1 — Enterprise IaC Fundamentals

## Goal

Understand why Terraform “breaks” at scale — and implement the baseline patterns enterprises use:
remote state, locking, repo structure, and safe workflows.

## Prereqs

- Terraform CLI installed (>= 1.6)
- AWS account + credentials for a sandbox account
- Basic Git/GitHub comfort

## What you’ll build

- An enterprise-style repo layout (`infra/bootstrap`, `infra/live/*`, `infra/modules/*`)
- A hardened remote backend (S3 + DynamoDB + KMS)
- An environment root that can be planned/applied independently
- CI templates for fmt/validate/plan and gated apply

## Labs

- Lab 1: `labs/lab-01-enterprise-repo-structure.md`
- Lab 2: `labs/lab-02-remote-backend-bootstrap.md`
- Lab 3: `labs/lab-03-state-locking-failure-modes.md`

## Instructor materials

- `instructor/guide.md`
- `instructor/grading-rubric.md`


