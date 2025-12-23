# Infrastructure layout (enterprise-style)

This repo uses a common enterprise pattern:

- **`bootstrap/`**: one-time creation of remote state primitives (S3 + DynamoDB + KMS).
- **`live/`**: environment roots with isolated state (`dev/`, `stage/`, `prod/`).
- **`modules/`**: reusable Terraform modules.

## Why this layout

- **Blast radius control**: separate state per environment and per “stack”.
- **Clear ownership**: `modules/` for reusable building blocks, `live/` for compositions.
- **CI/CD friendly**: each environment root can be planned/applied independently.


