
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    customer as unique_field,
    count(*) as n_records

from `teta_ml_marts`.`mart_customer_risk_profile`
where customer is not null
group by customer
having count(*) > 1



  
  
    ) dbt_internal_test