# Grading rubric — Module 1 (100 points)

## Lab 1 (30 points)

- **Repo structure explanation (10)**: clearly explains ownership of `bootstrap`, `live`, `modules`
- **Mono vs multi repo reasoning (10)**: tradeoffs, org constraints, change velocity
- **Blast radius analysis (10)**: identifies which changes are env-scoped vs shared

## Lab 2 (40 points)

- **Bootstrap successful (15)**: state bucket, lock table, KMS key created
- **Secure defaults verified (10)**: versioning + encryption + public access blocked
- **Env configured correctly (15)**: `dev` init uses backend; state stored in correct key

## Lab 3 (30 points)

- **Locking observed (10)**: demonstrates and explains concurrent apply prevention
- **Recovery explanation (10)**: when to force-unlock, operational safety
- **Rollback story (10)**: Git-driven rollback + re-apply; state history awareness


