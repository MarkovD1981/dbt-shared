.PHONY: help install deps run test build lint sqlfluff ruff clean vault-run

-include .env
export

DBT = $(PWD)/.venv/bin/dbt
TARGET ?= dev

help:
	@echo "make install   — создать venv и установить зависимости"
	@echo "make deps      — dbt deps"
	@echo "make run       — dbt run --target $(TARGET)"
	@echo "make test      — dbt test --target $(TARGET)"
	@echo "make build     — dbt build --target $(TARGET)"
	@echo "make lint      — sqlfluff + ruff"
	@echo "make clean     — удалить target/logs/dbt_packages"
	@echo "make vault-run — dbt run с паролем из Vault"

install:
	python3 -m venv .venv
	.venv/bin/pip install --upgrade pip
	.venv/bin/pip install -r requirements-dev.txt

deps:
	$(DBT) deps --profiles-dir .

run:
	$(DBT) run --profiles-dir . --target $(TARGET)

test:
	$(DBT) test --profiles-dir . --target $(TARGET)

build:
	$(DBT) build --profiles-dir . --target $(TARGET)

	sqlfluff:
	sqlfluff lint models

	ruff:
	ruff check .

lint: sqlfluff ruff

clean:
	rm -rf target logs dbt_packages package-lock.yml

vault-run:
	@DBT_SHARED_PASSWORD=$$(docker compose -f ../infra/docker-compose.dev.yaml exec -T -e VAULT_ADDR=http://127.0.0.1:8200 -e VAULT_TOKEN=root vault vault kv get -field=password secret/dwh/dbt-shared) \
	$(DBT) run --profiles-dir . --target $(TARGET)
