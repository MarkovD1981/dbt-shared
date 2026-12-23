select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    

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



      
    ) dbt_internal_test