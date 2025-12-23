# Module 8 — Capstone: Enterprise Terraform Platform

## Goal

Deliver a resume-grade Terraform “platform” that looks like real enterprise work:
modules, environment workflows, governance, and auditability.

## Choose one capstone track

1) **Enterprise Landing Zone (AWS Organizations baseline)**
2) **Shared Services Platform** (central logging, CI runners, networking primitives)
3) **Multi-Region DR Infrastructure**
4) **Internal Terraform Platform for Teams** (golden paths + guardrails)

## Required deliverables

- Terraform code:
  - reusable modules (versioned)
  - environment roots (dev/stage/prod) with isolated state
- CI/CD:
  - plan on PR
  - gated apply (with approvals)
  - drift detection (scheduled)
- Governance:
  - security/cost guardrails (lint + scanner + policy)
  - tagging strategy
- Documentation:
  - architecture diagram
  - runbooks (rollback, incident response)
  - cost + risk analysis
- Demo:
  - recorded walkthrough or live demo script

## Starter templates

- `templates/architecture-diagram.mmd`
- `templates/demo-script.md`
- `templates/cost-risk-analysis.md`

## Capstone milestone labs

- Lab 1: `labs/lab-01-capstone-scope-and-architecture.md`
- Lab 2: `labs/lab-02-module-design-and-interfaces.md`
- Lab 3: `labs/lab-03-cicd-governance-and-drift.md`
- Lab 4: `labs/lab-04-demo-and-handoff.md`

## Grading

See `instructor/grading-rubric.md`.


