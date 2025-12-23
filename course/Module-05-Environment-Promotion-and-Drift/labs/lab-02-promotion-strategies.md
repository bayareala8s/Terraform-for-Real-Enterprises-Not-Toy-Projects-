# Lab 2 — Promotion strategies (dev → stage → prod)

## Objective

Promote infrastructure changes safely and predictably.

## Strategies

- **Branch-based promotion**: merge to `main` applies to dev; tagged releases apply to prod
- **Artifact-based promotion**: build once, promote the same artifact (plan output or module version)
- **Version pinning**: prod pins module versions; dev tracks latest

## Tasks

1) Pick one strategy and define:
- how changes move from dev to prod
- where approvals occur
- what gets pinned (module versions, provider versions, etc.)

2) Describe how you prevent:
- “dev worked but prod broke”
- “prod drifted from Git”

## Deliverable

Promotion process doc (markdown) with a simple diagram (optional).


