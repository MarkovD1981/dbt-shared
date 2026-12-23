
    
    

with all_values as (

    select
        customer_type as value_field,
        count(*) as n_records

    from "dwh"."dbt_shared_stg_shared"."stg_customers"
    group by customer_type

)

select *
from all_values
where value_field not in (
    'b2b','retail'
)


