
  
    

  create  table "dwh"."dbt_shared_core_shared"."dim_dates__dbt_tmp"
  
  
    as
  
  (
    

select
    date_day::date                                as date_id,
    extract(year from date_day)::int              as year,
    extract(quarter from date_day)::int           as quarter,
    extract(month from date_day)::int             as month,
    to_char(date_day, 'YYYY-MM')                  as year_month,
    extract(week from date_day)::int              as week,
    extract(dow from date_day)::int               as day_of_week,
    case when extract(dow from date_day) in (0, 6) then true else false end as is_weekend
from generate_series(
    '2023-01-01'::date,
    current_date,
    interval '1 day'
) as date_day
  );
  