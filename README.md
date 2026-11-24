# dbt Fundamentals on Databricks

Hands-on project from the [dbt Fundamentals](https://learn.getdbt.com/courses/dbt-fundamentals) course, built with **dbt platform** on **Databricks Free Edition** (Unity Catalog, Serverless SQL Warehouse).

## Stack

| Layer          | Tool                                      |
|----------------|-------------------------------------------|
| Transformation | dbt platform (Developer plan)             |
| Warehouse      | Databricks Free Edition, Serverless SQL   |
| Storage        | Delta tables in Unity Catalog             |
| VCS            | GitHub                                    |

## Data

Sample data from the course (Jaffle Shop + Stripe), loaded as raw tables:

| Source        | Table                          |
|---------------|--------------------------------|
| `jaffle_shop` | `raw.jaffle_shop.customers`    |
| `jaffle_shop` | `raw.jaffle_shop.orders`       |
| `stripe`      | `raw.stripe.payment`           |

## Project structure

```
models/
  staging/
    jaffle_shop/   # stg_customers, stg_orders
    stripe/        # stg_payments
  marts/
    core/          # dim_customers, fct_orders
```

## Topics covered

- Models, materializations, `ref()` and `source()`
- Source freshness
- Generic and singular tests
- Documentation and `dbt docs`
- Deployment jobs

## Run

```bash
dbt deps
dbt build
dbt docs generate
```

## Status

🚧 In progress
