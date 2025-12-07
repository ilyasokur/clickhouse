
  
    
    
    
        
         


        insert into `teta_ml_marts`.`mart_hourly_fraud_pattern__dbt_backup`
        ("hour", "dow", "total_tx", "fraud_tx", "fraud_rate")select
    toHour(transaction_time) as hour,
    toDayOfWeek(transaction_time) as dow,
    count(*) as total_tx,
    sum(target) as fraud_tx,
    sum(target) / count(*) as fraud_rate
from `teta_ml_staging`.`stg_transactions`
group by hour, dow
  