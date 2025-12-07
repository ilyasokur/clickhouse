select
    toHour(transaction_time) as hour,
    toDayOfWeek(transaction_time) as dow,
    count(*) as total_tx,
    sum(target) as fraud_tx,
    sum(target) / count(*) as fraud_rate
from `teta_ml_staging`.`stg_transactions`
group by hour, dow