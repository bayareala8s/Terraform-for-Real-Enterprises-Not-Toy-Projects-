# Lab 2 — Approval gates & environment protection

## Objective

Prevent accidental production changes by enforcing approvals and separation of duties.

## Tasks

1) Configure GitHub Environments: `dev`, `stage`, `prod`.

2) Add protection rules:
- required reviewers for `prod`
- optional reviewers for `stage`
- no manual approval for `dev` (optional; justify)

3) Use a `workflow_dispatch` apply workflow that targets an environment and is blocked by those protections.

## Deliverable

Markdown write-up describing:
- your approval model
- who can apply to prod and why
- what evidence is retained (plans, logs, approvals)


