
  create view "dwh"."dbt_shared_stg_shared"."stg_units__dbt_tmp"
    
    
  as (
    

select
    unit_id::bigint              as unit_id,
    code::text                   as code,
    name::text                   as name,
    conversion_factor::numeric(18,3) as conversion_factor,
    _loaded_at::timestamp        as loaded_at
from "dwh"."raw"."units"
where unit_id is not null
  );