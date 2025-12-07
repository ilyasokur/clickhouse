


    


/* Bigquery won't let us `where` without `from` so we use this workaround */
with dummy_cte as (
    select 1 as foo
)

select 

    cast(null as String) as unique_id,
    cast(null as String) as name,
    cast(null as String) as file_path,
    cast(null as String) as alias,
    cast(null as String) as resource_type,
    cast(null as String) as source_name,
    cast(True as boolean) as is_source_described,
    cast(True as boolean) as is_described,
    cast(True as boolean) as is_enabled,
    cast(null as String) as loaded_at_field,
    cast(True as boolean) as is_freshness_enabled,
    cast(null as String) as database,
    cast(null as String) as schema,
    cast(null as String) as package_name,
    cast(null as String) as loader,
    cast(null as String) as identifier,
    cast(null as String)  as meta,
    cast(True as boolean) as is_excluded

from dummy_cte
where false