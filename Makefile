.PHONY: bootstrap up down destroy ansible deploy loadtest nuke

bootstrap:
	@echo "TODO: terraform/bootstrap"

up:
	terraform -chdir=terraform/env init
	terraform -chdir=terraform/env apply

down:
	terraform -chdir=terraform/env init
	terraform -chdir=terraform/env destroy

destroy: down

ansible:
	@echo "TODO: configure k3s nodes"

deploy:
	@echo "TODO: deploy Kubernetes manifests"

loadtest:
	@echo "TODO: run k6 load test"

nuke:
	@echo "TODO: remove all persistent infrastructure"
