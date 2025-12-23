# Lab 2 — Build a production-style VPC module (scaffold)

## Objective

Create a reusable VPC module with an enterprise-grade interface.

## What “production-style” means here

- small surface area (inputs/outputs)
- safe defaults
- validations that catch foot-guns
- consistent tagging
- does not embed environment decisions (keeps reuse possible)

## Tasks

1) Review the scaffolded module in `infra/modules/vpc`.

2) Implement or extend:
- public and private subnets across AZs
- optional NAT gateways (cost tradeoff)
- route tables and associations

3) Consume the module from an example root in `infra/examples/vpc`.

## Deliverable

- `infra/modules/vpc` implemented
- `infra/examples/vpc` can `init/plan` (apply is optional)


