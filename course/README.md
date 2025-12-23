# Course contents

Each module is self-contained in its own folder under `course/`.

## Modules

- `Module-01-Enterprise-IaC-Fundamentals/`
- `Module-02-AWS-Multi-Account-Landing-Zones/`
- `Module-03-Terraform-Modules-Done-Right/`
- `Module-04-CICD-for-Terraform/`
- `Module-05-Environment-Promotion-and-Drift/`
- `Module-06-Rollback-Recovery-and-DR/`
- `Module-07-Security-Cost-Compliance-as-Code/`
- `Module-08-Capstone-Enterprise-Terraform-Platform/`

## Standard module layout

Each module contains:

- `README.md`
- `labs/` (student labs)
- `assignments/` (graded deliverables/prompts)
- `solutions/` (instructor solutions or references; keep private if needed)
- `quizzes/` (knowledge checks)
- `slides/` (slide source or outline)
- `assets/` (images/diagrams for that module)
- `instructor/` (guide + rubric)

## Build PDFs (labs)

If you have `pandoc` installed locally, you can generate PDFs from labs:

```bash
./scripts/build_all_pdfs.sh
```

Outputs are written under each module’s `pdfs/` folder (ignored by git).


