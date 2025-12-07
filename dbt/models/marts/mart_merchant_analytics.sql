select
    merch,
    count(*) as tx_count,
    sum(amount) as turnover,
    sum(target) as fraud_tx,
    sum(target) / count(*) as fraud_rate,
    case when sum(target) / count(*) > 0.2 then 1 else 0 end as suspicious_flag
from {{ ref('stg_transactions') }}
group by merch