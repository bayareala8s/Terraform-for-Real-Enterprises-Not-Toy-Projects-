# Lab 3 — Rollback patterns (Git + Terraform reality)

## Objective

Practice rollback thinking in Terraform: it’s rarely a one-click “undo”.

## Tasks

1) Compare rollback approaches:
- Git revert + re-apply (most common)
- forward fix (often safer than rollback)
- restore previous state version (rare; dangerous if configs diverged)

2) Write a “bad change in prod” playbook:
- containment steps
- decision tree (rollback vs forward fix)
- communications and evidence collection

## Deliverable

Markdown runbook for a production rollback incident.


