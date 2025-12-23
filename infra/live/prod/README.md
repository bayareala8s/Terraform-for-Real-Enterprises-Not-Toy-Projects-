# prod environment

This environment root owns its own Terraform state and composes reusable modules.

In real orgs, applies here are typically gated by:
- mandatory reviews
- change tickets
- policy checks
- approvals (GitHub Environment protection / ITSM integration)


