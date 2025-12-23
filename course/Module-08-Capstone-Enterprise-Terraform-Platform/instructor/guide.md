# Instructor guide — Module 8

## Evaluation principles

- Reward **operational realism** (guardrails, runbooks, evidence), not just resource count.
- Penalize risky patterns:
  - shared prod state across stacks
  - applies from laptops with no approvals
  - missing tagging and audit evidence

## Suggested capstone review format

- 10 min: architecture + goals
- 10 min: code walkthrough (modules + env roots)
- 5 min: CI/CD walkthrough
- 5 min: governance + drift + rollback plan

## Common gaps

- No story for rollback or failed apply recovery
- No plan artifact retention / audit packet
- Modules with unstable interfaces


