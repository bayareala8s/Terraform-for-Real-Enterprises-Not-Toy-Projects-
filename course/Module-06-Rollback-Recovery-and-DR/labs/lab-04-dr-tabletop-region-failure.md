# Lab 4 — DR tabletop: region failure

## Objective

Design a realistic DR approach and practice incident decision-making.

## Scenario

Your primary region is down for 4 hours. Critical shared services and one production workload must recover.

## Tasks

1) Define:
- RTO and RPO targets (pick plausible numbers)
- what is “critical” vs “best effort”

2) Identify DR strategies:
- multi-region active/active vs active/passive
- warm standby vs cold standby
- DNS failover approach

3) Terraform implications:
- separate state per region?
- promotion strategy for DR changes
- how to prevent “dual writers” (two regions active accidentally)

## Deliverable

One-page DR plan (markdown) + a short incident timeline (tabletop notes).


