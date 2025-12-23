# Bootstrap: remote backend (S3 + DynamoDB + KMS)

This stack creates the primitives Terraform needs for **remote state, encryption, and locking**.

## What it creates

- **S3 bucket** for state (versioned, encrypted with KMS, public access blocked)
- **DynamoDB table** for state locking
- **KMS key + alias** used by the bucket default encryption

## Run it

```bash
cd infra/bootstrap
terraform init
terraform apply
```

## Outputs you’ll use in `infra/live/*/backend.hcl`

- `state_bucket_name`
- `state_dynamodb_table_name`
- `state_kms_key_arn`

## Notes (enterprise reality)

- Bootstrapping is often done once per account/region by a platform team.
- In production, apply via CI with an admin role; day-to-day runners use a restricted role.


