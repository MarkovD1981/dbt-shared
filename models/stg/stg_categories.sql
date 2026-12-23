{{ config(materialized='view') }}

select
    category_id::bigint     as category_id,
    parent_id::bigint       as parent_id,
    name::text              as name,
    _loaded_at::timestamp   as loaded_at
from {{ source('raw_shared', 'categories') }}
where category_id is not null
