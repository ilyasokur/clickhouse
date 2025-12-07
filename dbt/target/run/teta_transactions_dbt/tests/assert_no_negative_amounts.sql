
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  select *
from `teta_ml_staging`.`stg_transactions`
where amount < 0
  
  
    ) dbt_internal_test