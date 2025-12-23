# Lab 3 — Landing zone baseline guardrails

## Objective

Define (and optionally implement) baseline controls that prevent common enterprise failures.

## Baseline controls checklist

- Centralized logging (CloudTrail org trail to log archive)
- Security baseline (Config rules / Security Hub enablement strategy)
- Network baseline (egress controls, shared DNS, VPC endpoints strategy)
- SCPs (deny-by-default patterns, protect log archive, protect IAM/root)
- Tagging strategy (mandatory tags, cost allocation)

## Tasks

1) Select 5 “must-have” guardrails and explain:
- the failure mode they prevent
- who owns them
- how violations are handled (block vs alert)

2) Propose 2 SCP examples (high-level is ok):
- One that protects logging/security accounts
- One that prevents risky actions (e.g., disabling CloudTrail)

## Deliverable

One-page write-up (markdown) with:
- guardrails list
- SCP examples
- enforcement vs detection rationale


