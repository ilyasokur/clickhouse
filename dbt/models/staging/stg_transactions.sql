with src as (
    select *
    from {{ source('transactions_db', 'transactions') }}
)

select
    toDate(transaction_time) as transaction_date,
    transaction_time,
    merch,
    cat_id,
    amount,
    {{ amount_bucket('amount') }} as amount_segment,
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