select *
from `teta_ml_marts`.`mart_fraud_by_category`
where fraud_rate < 0 or fraud_rate > 1