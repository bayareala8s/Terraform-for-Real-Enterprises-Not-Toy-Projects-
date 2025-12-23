# Lab 1 — Least privilege IAM patterns

## Objective

Design IAM for Terraform and workloads so access is minimal, auditable, and recoverable.

## Tasks

1) Define three roles:
- CI deploy role (per environment)
- human operator role (break-glass, time-bound)
- workload runtime role (app permissions)

2) For each role, specify:
- trust conditions
- permissions boundaries
- logging requirements (CloudTrail, session tags, source identity)

## Deliverable

Role design doc (markdown) with trust policy snippets and permission scoping notes.


