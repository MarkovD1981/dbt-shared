
  create view "dwh"."dbt_shared_stg_shared"."stg_categories__dbt_tmp"
    
    
  as (
    

select
    category_id::bigint     as category_id,
    parent_id::bigint       as parent_id,
    name::text              as name,
    _loaded_at::timestamp   as loaded_at
from "dwh"."raw"."categories"
where category_id is not null
  );