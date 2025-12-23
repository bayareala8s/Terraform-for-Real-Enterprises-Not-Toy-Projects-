# Module 6 — Rollback, Recovery & DR

## Goal

Recover safely when Terraform breaks: handle failed applies, repair state, and design DR workflows.

## What students will learn

- Common failure modes (locks, partial applies, dependency deletes)
- Safe rollback patterns (Git revert + re-apply, forward fixes)
- State repair toolbox (import, state mv/rm, force-unlock) and when to use each
- DR tabletop: region failure and recovery plan

## Labs

- Lab 1: `labs/lab-01-failed-apply-and-safe-retry.md`
- Lab 2: `labs/lab-02-state-repair-toolbox.md`
- Lab 3: `labs/lab-03-rollback-patterns.md`
- Lab 4: `labs/lab-04-dr-tabletop-region-failure.md`

## Runbooks (templates)

- `runbooks/terraform-incident-runbook.md`
- `runbooks/state-surgery-checklist.md`


