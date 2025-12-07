
  
    
    
    
        
         


        insert into `teta_ml_marts`.`mart_merchant_analytics__dbt_backup`
        ("merch", "tx_count", "turnover", "fraud_tx", "fraud_rate", "suspicious_flag")select
    merch,
    count(*) as tx_count,
    sum(amount) as turnover,
    sum(target) as fraud_tx,
    sum(target) / count(*) as fraud_rate,
    case when sum(target) / count(*) > 0.2 then 1 else 0 end as suspicious_flag
from `teta_ml_staging`.`stg_transactions`
group by merch
  