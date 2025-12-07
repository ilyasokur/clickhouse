
    
    

select
    merch as unique_field,
    count(*) as n_records

from `teta_ml_marts`.`mart_merchant_analytics`
where merch is not null
group by merch
having count(*) > 1


