select
    cat_id,
    count(*) as total_tx,
    sum(target) as fraud_tx,
    sum(target) / count(*) as fraud_rate,
    sum(amount) as total_amount
from `teta_ml_staging`.`stg_transactions`
group by cat_id