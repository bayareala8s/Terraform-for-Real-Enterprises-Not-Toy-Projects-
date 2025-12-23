# Lab 3 — State + locking failure modes (and safe recovery)

## Objective

Experience the common failure modes enterprises design for:
- concurrent applies
- stuck locks
- “someone edited state manually”
- safe recovery using state history + force unlock

## Safety

Run this only in a sandbox account/environment (`dev`). Do not experiment in production.

## Part A — Observe locking

1) In terminal A:

```bash
cd infra/live/dev
terraform apply
```

2) While apply is running, in terminal B run:

```bash
cd infra/live/dev
terraform plan
```

### Expected result

Terraform should refuse with a lock error (DynamoDB lock).

## Part B — Simulate a stuck lock (controlled)

1) Start an apply.
2) Interrupt it mid-run (Ctrl+C).
3) Immediately try a plan.

### Expected result

Sometimes the lock remains for a short period; if it persists:

```bash
terraform force-unlock <LOCK_ID>
```

> Only use `force-unlock` when you’re certain no other apply is running. In real enterprises this is an incident process.

## Part C — State recovery and “oops” scenarios

### Scenario 1: Bad change merged

- Identify a commit that introduced a bad change.
- Revert the commit (git revert) and re-run plan/apply.

**Key concept**: Terraform doesn’t “rollback” automatically; rollback is a combination of Git + re-apply.

### Scenario 2: State object deleted or corrupted

- Explain how S3 versioning makes recovery possible.
- Describe the process to restore the previous version (do not do it unless instructed).

## Deliverable

- Short write-up:
  - What locking prevented
  - When `force-unlock` is appropriate
  - How you would recover from a bad apply in production (process + tools)


