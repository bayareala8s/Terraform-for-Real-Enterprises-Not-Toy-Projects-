# Lab 2 — Remote backend bootstrap (S3 + DynamoDB + KMS)

## Objective

Create a secure remote backend and configure an environment root to use it.

## Why this matters

In enterprises, Terraform state is:
- **shared** (teams, CI runners)
- **durable** (survives laptops dying)
- **encrypted** (auditable, compliant)
- **locked** (prevents concurrent writes and state corruption)

## Steps

### 1) Bootstrap the backend

1. Copy `infra/bootstrap/terraform.tfvars.example` to `terraform.tfvars` and set:
   - `aws_region`
   - `name_prefix`
2. Run:

```bash
cd infra/bootstrap
terraform init
terraform apply
```

3. Record outputs:
   - `state_bucket_name`
   - `state_dynamodb_table_name`
   - `state_kms_key_arn`

### 2) Configure `dev` to use the backend

1. In `infra/live/dev`, copy:
   - `backend.hcl.example` → `backend.hcl`
   - `terraform.tfvars.example` → `terraform.tfvars`
2. Fill in `backend.hcl` using bootstrap outputs.
3. Run:

```bash
cd infra/live/dev
terraform init -backend-config=backend.hcl
terraform plan
```

### 3) Apply a harmless resource (for learning)

```bash
terraform apply
```

This should create a small demo S3 bucket and store state remotely.

## Verification

- Confirm the state object exists in S3 under the `key` you configured.
- Confirm the DynamoDB lock table has entries during an apply.
- Confirm the S3 bucket has versioning enabled.

## Deliverable

Screenshot or paste the `terraform init` output showing the backend is configured, and the S3 object path for the created state.


