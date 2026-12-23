select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select unit_id
from "dwh"."raw"."products"
where unit_id is null



      
    ) dbt_internal_test