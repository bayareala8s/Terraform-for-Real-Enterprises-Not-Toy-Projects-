# Lab 1 — Failed apply & safe retry

## Objective

Understand what happens when applies fail mid-flight and how to recover without making it worse.

## Scenario

An apply fails due to:
- missing permissions
- dependency not found
- throttling / transient AWS error

## Tasks

1) Explain the difference between:
- a transient failure (safe to retry)
- a deterministic failure (retry will repeat the error)

2) Define a safe retry checklist:
- confirm no other apply is running
- confirm lock state
- re-run plan to understand current intent
- retry apply

3) Describe what evidence you capture for incident review:
- plan output
- apply logs
- PR/change ticket

## Deliverable

Short runbook section (markdown) for “failed apply recovery”.


