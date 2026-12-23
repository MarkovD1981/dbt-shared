
    
    

select
    date_id as unique_field,
    count(*) as n_records

from "dwh"."dbt_shared_core_shared"."dim_dates"
where date_id is not null
group by date_id
having count(*) > 1


