select
    transaction_date,
    us_state,
    count(*) as tx_count,
    sum(amount) as total_amount,
    avg(amount) as avg_amount,
    quantile(0.95)(amount) as p95_amount,
    sum(amount > 200) / count(*) as large_tx_rate
from `teta_ml_staging`.`stg_transactions`
group by 1, 2