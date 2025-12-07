
  
    
    
    
        
         


        insert into `teta_ml_marts`.`mart_customer_risk_profile__dbt_backup`
        ("customer", "tx_count", "fraud_rate", "avg_amount", "risk_segment")with agg as (
    select
        concat(name_1, ' ', name_2) as customer,
        count(*) as tx_count,
        sum(target) / count(*) as fraud_rate,
        avg(amount) as avg_amount
    from `teta_ml_staging`.`stg_transactions`
    group by customer
)

select
    *,
    case
        when fraud_rate > 0.2 then 'HIGH'
        when fraud_rate > 0.05 then 'MEDIUM'
        else 'LOW'
    end as risk_segment
from agg
  