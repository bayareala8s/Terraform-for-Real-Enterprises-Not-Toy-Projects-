.PHONY: bootstrap-init bootstrap-apply env-init env-plan env-apply env-validate

ENV ?= dev

bootstrap-init:
	terraform -chdir=infra/bootstrap init

bootstrap-apply:
	terraform -chdir=infra/bootstrap apply

env-init:
	terraform -chdir=infra/live/$(ENV) init -backend-config=backend.hcl

env-validate:
	terraform -chdir=infra/live/$(ENV) fmt -check
	terraform -chdir=infra/live/$(ENV) init -backend=false
	terraform -chdir=infra/live/$(ENV) validate

env-plan:
	terraform -chdir=infra/live/$(ENV) plan

env-apply:
	terraform -chdir=infra/live/$(ENV) apply


