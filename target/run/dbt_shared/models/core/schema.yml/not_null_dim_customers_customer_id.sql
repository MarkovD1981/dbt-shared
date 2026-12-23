select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select customer_id
from "dwh"."dbt_shared_core_shared"."dim_customers"
where customer_id is null



      
    ) dbt_internal_test