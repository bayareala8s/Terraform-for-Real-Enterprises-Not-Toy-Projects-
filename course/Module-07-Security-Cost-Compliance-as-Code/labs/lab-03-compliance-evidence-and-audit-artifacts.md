# Lab 3 — Compliance evidence & audit artifacts

## Objective

Produce evidence an auditor would accept: “who changed what, when, and why”.

## Evidence sources

- PRs (approvals, reviews, change rationale)
- CI logs (plan/apply output)
- Plan artifacts (retained outputs)
- CloudTrail (API calls)
- Tagging reports (cost allocation)

## Tasks

1) Define what evidence you retain for 90 days for production changes.

2) Define where evidence lives:
- GitHub artifacts
- S3 retention bucket (optional)
- ITSM ticketing system (optional)

3) Define a “minimum audit packet” for a Terraform change:
- PR link
- plan artifact
- apply run link
- approver identity

## Deliverable

One-page audit evidence checklist (markdown).


