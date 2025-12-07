


    

/* Bigquery won't let us `where` without `from` so we use this workaround */
with dummy_cte as (
    select 1 as foo
) 

select 
    cast(null as String) as node_unique_id,
    cast(null as String) as name,
    cast(null as String) as description,
    cast(null as String) as data_type,
    cast(null as String) as constraints,
    cast(True as boolean) as has_not_null_constraint,
    cast(0 as Int32) as constraints_count,
    cast(null as String) as quote

from dummy_cte
where false