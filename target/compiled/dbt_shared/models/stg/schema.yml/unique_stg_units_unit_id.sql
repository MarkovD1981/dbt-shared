
    
    

select
    unit_id as unique_field,
    count(*) as n_records

from "dwh"."dbt_shared_stg_shared"."stg_units"
where unit_id is not null
group by unit_id
having count(*) > 1


