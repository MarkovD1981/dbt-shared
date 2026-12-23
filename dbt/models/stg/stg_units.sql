{{ config(materialized='view') }}

select
    unit_id::bigint              as unit_id,
    code::text                   as code,
    name::text                   as name,
    conversion_factor::numeric(18,3) as conversion_factor,
    _loaded_at::timestamp        as loaded_at
from {{ source('raw_shared', 'units') }}
where unit_id is not null
