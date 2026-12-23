{{ config(materialized='table') }}

select
    customer_id,
    customer_type,
    name,
    inn,
    kpp,
    phone,
    email,
    created_at
from {{ ref('stg_customers') }}
