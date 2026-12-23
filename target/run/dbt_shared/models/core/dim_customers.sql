
  
    

  create  table "dwh"."dbt_shared_core_shared"."dim_customers__dbt_tmp"
  
  
    as
  
  (
    

select
    customer_id,
    customer_type,
    name,
    inn,
    kpp,
    phone,
    email,
    created_at
from "dwh"."dbt_shared_stg_shared"."stg_customers"
  );
  