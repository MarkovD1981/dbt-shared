# dbt-shared

Общие измерения (`dim_*`) для всех доменов (`dbt-sales`, `dbt-customers`, `dbt-inventory`, `dbt-logistics`).

## Что внутри

- `stg` — очистка `raw.*` (customers, products, categories, units)
- `core` — общие измерения (`dim_customers`, `dim_products`, `dim_dates`)

## Использование в доменах

В `dbt-sales/dbt/packages.yml` (и в других доменах):

```yaml
packages:
  - git: "https://github.com/MarkovD1981/dbt-shared.git"
    revision: main
Потом в моделях:

sql
select * from {{ ref('dbt_shared', 'dim_customers') }}
Быстрый старт (dev)
bash
cd ~/work/dbt-shared
cp .env.example .env
make install
source .venv/bin/activate
make deps
make run
make test
text

---

## 9. Запуск локально

```bash
cd ~/work/dbt-shared

# 1. .env
cp .env.example .env

# 2. venv + зависимости
make install
source .venv/bin/activate

# 3. dbt deps
make deps

# 4. Дать права (если ещё нет)
cd ~/work/infra
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT CREATE ON DATABASE dwh TO dbt_shared;"
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT SELECT ON ALL TABLES IN SCHEMA raw TO dbt_shared;"

# 5. Запустить
cd ~/work/dbt-shared
make run
make test
Ожидаемо:

make run — 7 моделей (4 stg + 3 core) собраны.

make test — PASS=N WARN=0 ERROR=0.# dbt-shared

Общие измерения (`dim_*`) для всех доменов (`dbt-sales`, `dbt-customers`, `dbt-inventory`, `dbt-logistics`).

## Что внутри

- `stg` — очистка `raw.*` (customers, products, categories, units)
- `core` — общие измерения (`dim_customers`, `dim_products`, `dim_dates`)

## Использование в доменах

В `dbt-sales/dbt/packages.yml` (и в других доменах):

```yaml
packages:
  - git: "https://github.com/MarkovD1981/dbt-shared.git"
    revision: main
Потом в моделях:

sql
select * from {{ ref('dbt_shared', 'dim_customers') }}
Быстрый старт (dev)
bash
cd ~/work/dbt-shared
cp .env.example .env
make install
source .venv/bin/activate
make deps
make run
make test
text

---

## 9. Запуск локально

```bash
cd ~/work/dbt-shared

# 1. .env
cp .env.example .env

# 2. venv + зависимости
make install
source .venv/bin/activate

# 3. dbt deps
make deps

# 4. Дать права (если ещё нет)
cd ~/work/infra
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT CREATE ON DATABASE dwh TO dbt_shared;"
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT SELECT ON ALL TABLES IN SCHEMA raw TO dbt_shared;"

# 5. Запустить
cd ~/work/dbt-shared
make run
make test
Ожидаемо:

make run — 7 моделей (4 stg + 3 core) собраны.

make test — PASS=N WARN=0 ERROR=0.
