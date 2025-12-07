
    
    

select
    customer as unique_field,
    count(*) as n_records

from `teta_ml_marts`.`mart_customer_risk_profile`
where customer is not null
group by customer
having count(*) > 1


