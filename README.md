# ClickHouse + Kafka Pipeline

## Описание проекта

Проект реализует конвейер обработки данных:

1. Загрузка данных из CSV в Kafka с помощью Python-сервиса (producer).
2. Потребление данных ClickHouse через `Kafka Engine`.
3. Автоматическая загрузка в MergeTree-таблицу через Materialized View.
4. SQL-запрос для получения категории с максимальной транзакцией по каждому штату.
5. Экспорт результата в CSV.

Все компоненты запускаются в Docker через `docker compose`.

---
## Запуск проекта

Файл должен находиться по пути:
data/train.csv 
Запуск всех сервисов:
````
docker compose up --build -d
````
## Таблицы ClickHouse

Таблицы создаются автоматически:
transactions_kafka — Kafka Engine (читает сообщения из Kafka)
transactions — основная таблица (MergeTree)
mv_transactions — Materialized View, перегоняет данные из Kafka в MergeTree

## Проверка загрузки данных
```
docker compose exec clickhouse clickhouse-client -q "
    USE teta_ml;
    SELECT count() FROM transactions;
"
```

### SQL-запрос: максимальная транзакция по каждому штату

````
SELECT
    us_state,
    argMax(cat_id, amount) AS cat_id,
    max(amount)            AS max_amount
FROM transactions
GROUP BY us_state
ORDER BY us_state;
````

## Экспорт результата в CSV
````
docker compose exec clickhouse clickhouse-client \
  --query="USE teta_ml; SELECT us_state, argMax(cat_id, amount) AS cat_id, max(amount) AS max_amount FROM transactions GROUP BY us_state ORDER BY us_state FORMAT CSV" \
  > data/max_category_by_state.csv
````


