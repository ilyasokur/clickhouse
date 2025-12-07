install:
	pip install dbt-core dbt-clickhouse sqlfluff pre-commit

run:
	dbt deps
	dbt seed
	dbt run
	dbt test

docs:
	dbt docs generate && dbt docs serve