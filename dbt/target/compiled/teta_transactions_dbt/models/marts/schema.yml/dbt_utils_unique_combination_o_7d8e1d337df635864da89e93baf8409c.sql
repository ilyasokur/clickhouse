





with validation_errors as (

    select
        hour, dow
    from `teta_ml_marts`.`mart_hourly_fraud_pattern`
    group by hour, dow
    having count(*) > 1

)

select *
from validation_errors


