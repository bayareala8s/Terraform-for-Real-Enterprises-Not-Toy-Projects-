# Terraform for Real Enterprises (Not Toy Projects)

Enterprise-ready Terraform repository template + **full course content (Modules 1–8)** (BayAreaLa8s).

## Course modules (separate folders)

- **Module 1**: `course/Module-01-Enterprise-IaC-Fundamentals/`
- **Module 2**: `course/Module-02-AWS-Multi-Account-Landing-Zones/`
- **Module 3**: `course/Module-03-Terraform-Modules-Done-Right/`
- **Module 4**: `course/Module-04-CICD-for-Terraform/`
- **Module 5**: `course/Module-05-Environment-Promotion-and-Drift/`
- **Module 6**: `course/Module-06-Rollback-Recovery-and-DR/`
- **Module 7**: `course/Module-07-Security-Cost-Compliance-as-Code/`
- **Module 8 (Capstone)**: `course/Module-08-Capstone-Enterprise-Terraform-Platform/`

## Repo structure (enterprise-style)

- **`infra/bootstrap/`**: creates remote-state primitives (S3 + DynamoDB + KMS)
- **`infra/live/`**: environment roots (`dev/`, `stage/`, `prod/`) with isolated state
- **`infra/modules/`**: reusable Terraform modules (Module 1 demo, Module 3 VPC scaffold)
- **`infra/examples/`**: module consumer examples (safe `init/plan`)
- **`policies/`**: placeholder for policy-as-code implementations
- **`.github/workflows/`**: CI templates (validate, plan artifacts, gated apply, drift detection, security hooks)

## Quickstart (Module 1)

1) Read: `course/Module-01-Enterprise-IaC-Fundamentals/README.md`

2) Bootstrap remote state (one-time per AWS org/account/region):

```bash
cd infra/bootstrap
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform apply
```

3) Configure an environment (example: `dev`) and run init/plan:

```bash
cd infra/live/dev
cp backend.hcl.example backend.hcl
cp terraform.tfvars.example terraform.tfvars
terraform init -backend-config=backend.hcl
terraform plan
```

> This repo is a template: fill in account/region-specific values in `*.example` files. Backend configs (`backend.hcl`) and env-specific `terraform.tfvars` are intentionally excluded from git.

## Generate lab PDFs

- **Local**: see `scripts/README.md` and run `./scripts/build_all_pdfs.sh`
- **CI template**: `.github/workflows/build-course-pdfs.yml` (manual run, uploads PDFs as artifacts)


