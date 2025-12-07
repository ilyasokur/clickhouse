

  create or replace view `teta_ml_staging`.`stg_transactions` 
  
    
  
  
    
    
  as (
    with src as (
    select *
    from `teta_ml`.`transactions`
)

select
    toDate(transaction_time) as transaction_date,
    transaction_time,
    merch,
    cat_id,
    amount,
    
    case
        when amount < 50 then 'low'
        when amount < 200 then 'medium'
        else 'high'
    end
 as amount_segment,
    name_1,
    name_2,
    gender,
    us_state,
    lat,
    lon,
    merchant_lat,
    merchant_lon,
    target
from src
    
  )
      
      
                    -- end_of_sql
                    
                    