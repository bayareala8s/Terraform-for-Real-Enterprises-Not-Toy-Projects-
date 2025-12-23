# Lab 1 — Module boundaries & interfaces

## Objective

Practice drawing module boundaries that prevent “god-modules” and enable safe reuse.

## Tasks

1) Given this list of resources, group them into modules and justify why:
- VPC, subnets, NAT gateways
- security groups
- ALB + target groups + listeners
- ECS/EKS cluster
- IAM roles/policies for apps
- CloudWatch logs + alarms

2) Define module interfaces for 2 modules:
- Inputs (with types, defaults, validations)
- Outputs (stable, minimal)
- What must *not* be in the interface (to avoid coupling)

3) Explain the enterprise failure mode:
- “We changed a module and broke 12 consumers”
- How does semantic versioning + interface stability reduce this?

## Deliverable

Markdown doc with:
- module grouping diagram/table
- 2 module interface specs
- 5–8 bullet points on “module anti-patterns”


