# Food Delivery Data Pipeline

An end-to-end data engineering project built on 50,000 food delivery orders,
using Python and SQL on Google BigQuery (free sandbox).

## Architecture

CSV -> Python (validate + load) -> BigQuery Bronze -> Silver -> Gold (star schema)

| Layer  | Dataset       | Contents                                            |
|--------|---------------|-----------------------------------------------------|
| Bronze | `food_bronze` | Raw data exactly as in the CSV (`orders_raw`)       |
| Silver | `food_silver` | Cleaned data with correct types (`orders_clean`)    |
| Gold   | `food_gold`   | `fact_orders`, `dim_customer`, `dim_restaurant`, `dim_driver` |

## Repository structure

- `python/ingest_to_bigquery.py` - validates the CSV and loads it into Bronze
- `sql/01_silver_orders_clean.sql` - builds the Silver table
- `sql/02_gold_star_schema.sql` - builds the star schema
- `sql/03_analysis.sql` - business questions

## How to run

1. Create a BigQuery sandbox project and set `PROJECT_ID` in the script.
2. Run `python/ingest_to_bigquery.py`.
3. Run the SQL files in order (01, 02, 03) in the BigQuery console.

## Data quality notes

- 868 cancelled orders have NULL delivery time, tip and rating by design.
  NULLs are kept instead of imputed, since these deliveries never happened.
- Customer, restaurant and driver attributes are constant per ID,
  so they can safely form dimension tables.

## Key findings

- Going from Low to High traffic adds about 9 minutes (~30%) to the
  average delivery time.
- Cancellation rate is similar across customer types (1.6-1.9%).
- Late rate varies only slightly by restaurant category (34-38%),
  so cuisine is not the main driver of lateness.

## Tools

Python, pandas, Google BigQuery (SQL), GitHub

## Data source

Food delivery orders dataset (kaggle).

## Dashboard

![Dashboard](dashboard.JPG)

Live report: [Open in Looker Studio](https://datastudio.google.com/s/uNoUnKC1wA8)
> Note: the BigQuery sandbox expires tables after 60 days, so the live report
> may stop showing data. See `dashboard.JPG` for a snapshot.
