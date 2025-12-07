

  create or replace view `teta_ml`.`stg_naming_convention_prefixes` 
  
    
  
  
    
    
  as (
    





  

  

  

  

  


with vars_prefix_table as (
    
            select 'base_prefixes' as var_name, 'base_' as var_value
            union all
            select 'staging_prefixes' as var_name, 'stg_' as var_value
            union all
            select 'intermediate_prefixes' as var_name, 'int_' as var_value
            union all
            select 'marts_prefixes' as var_name, 'fct_' as var_value
            union all
            select 'marts_prefixes' as var_name, 'dim_' as var_value
            union all
            select 'other_prefixes' as var_name, 'rpt_' as var_value
            
),

parsed as (

select
    var_name as prefix_name, 
    
   replaceAll(var_name,'
  
    '_prefixes'
  
','''')
 as model_type,
    var_value as prefix_value
from vars_prefix_table

),

final as (

    select
        lower(hex(MD5(toString(coalesce(cast(model_type as String), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(prefix_value as String), '_dbt_utils_surrogate_key_null_') )))) as unique_id,
        *
    from parsed

)

select * from final
    
  )
      
      
                    -- end_of_sql
                    
                    