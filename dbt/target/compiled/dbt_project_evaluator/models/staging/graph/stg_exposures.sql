


    

/* Bigquery won't let us `where` without `from` so we use this workaround */
with dummy_cte as (
    select 1 as foo
)

select 

    cast(null as String ) as unique_id,
    cast(null as String ) as name,
    cast(null as String ) as resource_type,
    cast(null as String ) as file_path,
    cast(True as boolean) as is_described,
    cast(null as String ) as exposure_type,
    cast(null as String ) as maturity,
    cast(null as String ) as package_name,
    cast(null as String ) as url,
    cast(null as String ) as owner_name,
    cast(null as String ) as owner_email,
    cast(null as String ) as meta

from dummy_cte
where false