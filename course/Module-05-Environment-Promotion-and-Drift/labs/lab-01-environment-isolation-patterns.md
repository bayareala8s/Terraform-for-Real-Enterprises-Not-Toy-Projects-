# Lab 1 — Environment isolation patterns

## Objective

Choose an isolation pattern that matches enterprise risk and team scale.

## Patterns to compare

- **Separate state only** (same account): fastest, weakest isolation
- **Separate accounts per environment**: strong blast-radius boundaries
- **Separate regions**: resilience and latency tradeoffs

## Tasks

1) Pick an isolation pattern for a regulated system and justify:
- access control model
- blast radius
- operational cost

2) Identify what must be environment-specific:
- state key / backend config
- variable values
- IAM roles
- DNS / certificates

## Deliverable

One-page write-up explaining your chosen pattern and tradeoffs.


