
  
    
    
    
        
         


        insert into `teta_ml_marts`.`mart_fraud_by_state__dbt_backup`
        ("us_state", "total_tx", "fraud_tx", "fraud_rate", "unique_customers", "unique_merchants")select
    us_state,
    count(*) as total_tx,
    sum(target) as fraud_tx,
    sum(target) / count(*) as fraud_rate,
    count(distinct name_1 || name_2) as unique_customers,
    count(distinct merch) as unique_merchants
from `teta_ml_staging`.`stg_transactions`
group by us_state
  