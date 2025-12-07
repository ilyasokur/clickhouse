# Fraud Analytics Pipeline (dbt + ClickHouse)

Этот проект реализует полноценный аналитический конвейер (pipeline) для данных транзакций с признаком фрода.  
Построен на базе **dbt** и **ClickHouse**, включает преобразование данных, слой витрин, тесты качества и документацию.

---

## Функциональность

- Подключение к ClickHouse
- Слой **staging**: очистка и нормализация данных
- Слой **marts**: аналитические витрины
- Макросы (например, `amount_bucket`)
- Тесты:
  - базовые (`not_null`, `unique`, `accepted_values`)
  - **dbt_expectations**
  - **singular tests**
  - **unit tests**
- Автоматически сгенерированный DAG через `dbt docs`

---

## Слоя данных

### **1. Источник (`sources/`)**
Таблица в ClickHouse:

`default.transactions`

Схема описана в `sources.yml`.

### **2. Staging (`staging/`)**
`stg_transactions.sql`:

- приведение типов  
- нормализация полей  
- добавление `amount_bucket = small/medium/large` (через макрос)  

### **3. Marts (`marts/`)**
Созданы витрины:

- `mart_daily_state_metrics`
- `mart_fraud_by_category`
- `mart_fraud_by_state`
- `mart_customer_risk_profile`
- `mart_hourly_fraud_pattern`
- `mart_merchant_analytics`

---

## Макросы

**`macros/amount_bucket.sql`**

Используется в staging для сегментации сумм транзакций.

---

## Тесты

### Базовые:
- `not_null`
- `unique`
- `accepted_values`

### Расширенные:
- `dbt_expectations.expect_column_values_to_be_between`
- `dbt_utils.unique_combination_of_columns`

### Singular tests:
- `assert_no_negative_amounts.sql`
- `assert_fraud_rate_bounds.sql`

### Unit tests:
Выполняются на макросе `amount_bucket`.

---

## Запуск

```bash
cd dbt
```


### 1. Установка зависимостей
```bash
dbt deps
```

### 2. Seed-файлы
```bash
dbt seed --profiles-dir .
```

### 3. Запуск моделей
```bash
dbt run --profiles-dir .
```
![Снимок экрана 2025-12-08 в 00.58.37.png](docs/%D0%A1%D0%BD%D0%B8%D0%BC%D0%BE%D0%BA%20%D1%8D%D0%BA%D1%80%D0%B0%D0%BD%D0%B0%202025-12-08%20%D0%B2%2000.58.37.png)

### 4. Запуск тестов
```bash
dbt test --profiles-dir .
```
![Снимок экрана 2025-12-08 в 00.57.11.png](docs/%D0%A1%D0%BD%D0%B8%D0%BC%D0%BE%D0%BA%20%D1%8D%D0%BA%D1%80%D0%B0%D0%BD%D0%B0%202025-12-08%20%D0%B2%2000.57.11.png)

### 5. Документация (DAG)
```bash
dbt docs generate --profiles-dir .
dbt docs serve
```


## Результат
![Снимок экрана 2025-12-08 в 00.55.20.png](docs/%D0%A1%D0%BD%D0%B8%D0%BC%D0%BE%D0%BA%20%D1%8D%D0%BA%D1%80%D0%B0%D0%BD%D0%B0%202025-12-08%20%D0%B2%2000.55.20.png)