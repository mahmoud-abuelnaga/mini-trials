.ONESHELL:
SHELL := /bin/bash
.SHELLFLAGS := -eu -c


.PHONY: apply
apply: init
	terraform apply -auto-approve

.PHONY: plan
plan: init
	terraform plan

.PHONY: init
init: bootstrap
	terraform init


.PHONY: bootstrap
bootstrap:
	cd bootstrap || exit 0
	terraform init
	terraform apply -auto-approve
	cd ..
	mv bootstrap/{*,.[^.]*} .
	rm -rf bootstrap
	sed -i 's/#//g' providers.tf
	terraform fmt
