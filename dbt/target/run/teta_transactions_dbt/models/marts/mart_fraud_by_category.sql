
  
    
    
    
        
         


        insert into `teta_ml_marts`.`mart_fraud_by_category__dbt_backup`
        ("cat_id", "total_tx", "fraud_tx", "fraud_rate", "total_amount")select
    cat_id,
    count(*) as total_tx,
    sum(target) as fraud_tx,
    sum(target) / count(*) as fraud_rate,
    sum(amount) as total_amount
from `teta_ml_staging`.`stg_transactions`
group by cat_id
  