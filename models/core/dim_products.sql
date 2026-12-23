{{ config(materialized='table') }}

select
    p.product_id,
    p.sku,
    p.name,
    p.brand_id,
    p.category_id,
    c.name as category_name,
    p.unit_id,
    u.code as unit_code,
    u.name as unit_name,
    p.weight,
    p.volume,
    p.is_active
from {{ ref('stg_products') }} p
left join {{ ref('stg_categories') }} c on p.category_id = c.category_id
left join {{ ref('stg_units') }} u on p.unit_id = u.unit_id
