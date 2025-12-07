


    


/* Bigquery won't let us `where` without `from` so we use this workaround */
with dummy_cte as (
    select 1 as foo
)

select 

    cast(null as String) as unique_id,
    cast(null as String) as name,
    cast(null as String) as resource_type,
    cast(null as String) as file_path,
    cast(True as boolean) as is_enabled,
    cast(null as String) as materialized,
    cast(null as String) as on_schema_change,
    cast(null as String) as model_group,
    cast(null as String) as access,
    cast(null as String) as latest_version,
    cast(null as String) as version,
    cast(null as String) as deprecation_date,
    cast(True as boolean) as is_contract_enforced,
    cast(0 as Int32) as total_defined_columns,
    cast(0 as Int32) as total_described_columns,
    cast(null as String) as database,
    cast(null as String) as schema,
    cast(null as String) as package_name,
    cast(null as String) as alias,
    cast(True as boolean) as is_described,
    cast(null as String) as column_name,
    cast(null as String) as meta,
    cast(null as String) as hard_coded_references,
    cast(null as Int32) as number_lines,
    cast(null as Float32) as sql_complexity,
    cast(null as String) as macro_dependencies,
    cast(True as boolean) as is_generic_test,
    cast(True as boolean) as is_excluded

from dummy_cte
where false