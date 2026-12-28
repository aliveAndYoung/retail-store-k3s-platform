.PHONY: bootstrap up ansible deploy loadtest destroy nuke

bootstrap:
    @echo "TODO: terraform/bootstrap"

up:
    @echo "TODO: bootstrap and deploy"

ansible:
    @echo "TODO: configure k3s nodes"

deploy:
    @echo "TODO: deploy Kubernetes manifests"

loadtest:
    @echo "TODO: run k6 load test"

destroy:
    @echo "TODO: terraform destroy"

nuke:
    @echo "TODO: remove all persistent infrastructure"