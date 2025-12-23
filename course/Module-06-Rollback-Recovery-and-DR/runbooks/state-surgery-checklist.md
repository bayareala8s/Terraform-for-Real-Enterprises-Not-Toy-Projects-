# State surgery checklist (template)

> Use only with appropriate approvals. State operations can cause outages.

## Before you touch state

- Confirm no apply is running (CI, local, other teams)
- Create an incident record / change ticket
- Take a backup:
  - if S3 backend: identify previous object version(s)
  - save current plan output and state metadata

## Decide the least invasive tool

- Prefer `terraform import` / `state mv` over destructive changes
- Avoid `state rm` unless you understand the consequences
- Avoid manual JSON edits unless you have no alternative

## Execution

- Pair up (two-person rule) for prod
- Run commands with `-lock-timeout` where appropriate
- Record every command executed

## Verification

- Run `terraform plan` to confirm expected state
- Validate service health
- Close out approvals and attach evidence


