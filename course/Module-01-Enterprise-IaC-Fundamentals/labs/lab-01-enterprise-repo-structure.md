# Lab 1 — Enterprise repo structure (mono vs multi, ownership, blast radius)

## Objective

Explain and implement a repo layout that supports:
- multiple environments
- reusable modules with clear interfaces
- independent planning/applying with small blast radius

## What “toy” repos do (and why it fails)

- One folder, one state file, everything in it
- No separation between reusable modules and environment composition
- No opinionated promotion path (dev → stage → prod)
- Manual applies from laptops with no audit trail

## Enterprise patterns you’ll use here

- **`infra/modules`**: reusable building blocks, versioned and consumed by environment roots.
- **`infra/live/<env>`**: “stacks” that compose modules and own state.
- **Remote backend**: state is shared, durable, encrypted, and locked.
- **CI validation**: `fmt`/`validate` always run; plans are review artifacts.

## Tasks

1) Review the repo structure in `infra/` and explain what each folder owns:

- `infra/bootstrap`
- `infra/live/dev`
- `infra/live/stage`
- `infra/live/prod`
- `infra/modules/demo_s3`

2) Explain (in 5–10 bullet points) when you would choose:

- **monorepo** for infra
- **multi-repo** per team/platform

3) Confirm blast radius boundaries:

- What changes can impact *only* `dev`?
- What changes could impact all envs (and why)?

## Deliverable

Submit a short write-up (markdown) answering:
- Why `modules/` and `live/` are separated
- How state keys are named and why
- How you would allow many teams to ship safely


