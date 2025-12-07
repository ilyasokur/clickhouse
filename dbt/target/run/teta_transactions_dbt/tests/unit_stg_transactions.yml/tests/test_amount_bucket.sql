-- Build actual result given inputs
with dbt_internal_unit_test_actual as (
  select
    "amount_segment", 'actual' as "actual_or_expected"
  from (
    with  __dbt__cte__transactions as (

-- Fixture for transactions
select CAST('2020-01-01 10:00:00' AS DateTime) as transaction_time, CAST(defaultValueOfTypeName('Date') AS Date) as transaction_date, CAST('X' AS LowCardinality(String)) as merch, CAST('food' AS LowCardinality(String)) as cat_id, CAST(30 AS Float64) as amount, CAST(defaultValueOfTypeName('String') AS String) as name_1, CAST(defaultValueOfTypeName('String') AS String) as name_2, CAST(defaultValueOfTypeName('LowCardinality(String)') AS LowCardinality(String)) as gender, CAST(defaultValueOfTypeName('String') AS String) as street, CAST(defaultValueOfTypeName('LowCardinality(String)') AS LowCardinality(String)) as one_city, CAST(defaultValueOfTypeName('LowCardinality(String)') AS LowCardinality(String)) as us_state, CAST(defaultValueOfTypeName('String') AS String) as post_code, CAST(defaultValueOfTypeName('Float64') AS Float64) as lat, CAST(defaultValueOfTypeName('Float64') AS Float64) as lon, CAST(defaultValueOfTypeName('Int32') AS Int32) as population_city, CAST(defaultValueOfTypeName('LowCardinality(String)') AS LowCardinality(String)) as jobs, CAST(defaultValueOfTypeName('Float64') AS Float64) as merchant_lat, CAST(defaultValueOfTypeName('Float64') AS Float64) as merchant_lon, CAST(0 AS Float64) as target
), src as (
    select *
    from `__dbt__cte__transactions`
)

select
    toDate(transaction_time) as transaction_date,
    transaction_time,
    merch,
    cat_id,
    amount,
    
    case
        when amount < 50 then 'low'
        when amount < 200 then 'medium'
        else 'high'
    end
 as amount_segment,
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
  ) _dbt_internal_unit_test_actual
),
-- Build expected result
dbt_internal_unit_test_expected as (
  select
    "amount_segment", 'expected' as "actual_or_expected"
  from (
    select CAST('low' AS String) as amount_segment
  ) _dbt_internal_unit_test_expected
)
-- Union actual and expected results
select * from dbt_internal_unit_test_actual
union all
select * from dbt_internal_unit_test_expected