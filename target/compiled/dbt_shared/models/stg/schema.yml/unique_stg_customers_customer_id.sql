
    
    

select
    customer_id as unique_field,
    count(*) as n_records

from "dwh"."dbt_shared_stg_shared"."stg_customers"
where customer_id is not null
group by customer_id
having count(*) > 1


