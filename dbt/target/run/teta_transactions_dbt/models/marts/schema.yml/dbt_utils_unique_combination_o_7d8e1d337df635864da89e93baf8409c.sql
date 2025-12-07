
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  





with validation_errors as (

    select
        hour, dow
    from `teta_ml_marts`.`mart_hourly_fraud_pattern`
    group by hour, dow
    having count(*) > 1

)

select *
from validation_errors



  
  
    ) dbt_internal_test