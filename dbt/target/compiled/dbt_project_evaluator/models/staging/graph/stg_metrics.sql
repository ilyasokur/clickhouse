


    

/* Bigquery won't let us `where` without `from` so we use this workaround */
with dummy_cte as (
    select 1 as foo
)

select 

    cast(null as String) as unique_id,
    cast(null as String) as name,
    cast(null as String) as resource_type,
    cast(null as String) as file_path,
    cast(True as boolean) as is_described,
    cast(null as String) as metric_type,
    cast(null as String) as label,
    cast(null as String) as package_name,
    cast(null as String) as metric_filter,
    cast(null as String) as metric_measure,
    cast(null as String) as metric_measure_alias,
    cast(null as String) as numerator,
    cast(null as String) as denominator,
    cast(null as String) as expr,
    cast(null as String) as metric_window,
    cast(null as String) as grain_to_date,
    cast(null as String) as meta

from dummy_cte
where false