
  
    

  create  table "dwh"."dbt_shared_core_shared"."dim_products__dbt_tmp"
  
  
    as
  
  (
    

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
from "dwh"."dbt_shared_stg_shared"."stg_products" p
left join "dwh"."dbt_shared_stg_shared"."stg_categories" c on p.category_id = c.category_id
left join "dwh"."dbt_shared_stg_shared"."stg_units" u on p.unit_id = u.unit_id
  );
  