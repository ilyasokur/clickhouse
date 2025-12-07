






    with grouped_expression as (
    select
        
        
    
  
( 1=1 and amount >= 0
)
 as expression


    from `teta_ml_staging`.`stg_transactions`
    

),
validation_errors as (

    select
        *
    from
        grouped_expression
    where
        not(expression = true)

)

select *
from validation_errors







