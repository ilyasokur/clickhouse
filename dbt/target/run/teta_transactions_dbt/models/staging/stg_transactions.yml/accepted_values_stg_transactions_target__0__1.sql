
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        target as value_field,
        count(*) as n_records

    from `teta_ml_staging`.`stg_transactions`
    group by target

)

select *
from all_values
where value_field not in (
    '0','1'
)



  
  
    ) dbt_internal_test