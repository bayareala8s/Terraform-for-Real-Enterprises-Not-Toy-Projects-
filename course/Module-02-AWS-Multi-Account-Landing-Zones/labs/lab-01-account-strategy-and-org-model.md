# Lab 1 — Account strategy & AWS Organizations model

## Objective

Design an AWS multi-account model that supports enterprise needs: isolation, compliance, shared services, and clear ownership.

## Prompt (realistic scenario)

You are creating AWS foundations for a company with:
- 2 product teams shipping weekly
- regulated workloads (audit requirements)
- a platform team that runs shared services (CI runners, centralized logging, security tooling)

## Tasks

1) Create an account map (diagram or table) including at minimum:
- Management account
- Log archive account
- Security tooling account
- Shared services account
- 2+ workload accounts (dev/stage/prod split is optional; justify choice)

2) Define Organizational Units (OUs):
- Which accounts go in which OU and why?
- Which OUs need tighter guardrails?

3) Define trust boundaries:
- What must never be allowed cross-account?
- What cross-account access is required?

4) Terraform placement decision:
- What gets managed by Terraform immediately?
- What gets bootstrapped manually or by a one-time “foundation” pipeline first?

## Deliverable

- One-page design doc (markdown) with:
  - Account map + OUs
  - Guardrails (high-level)
  - Terraform ownership boundaries


