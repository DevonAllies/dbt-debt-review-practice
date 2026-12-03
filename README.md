# dbt practice: debt-review payments

A small dbt project on simulated, deliberately messy
debt-review data, built with dbt Core and DuckDB.

## What it covers
- **Seeds:** raw clients, payment plans and payments
- **Staging:** type casting, trimming, standardised
  status values, de-duplicated payments
- **Tests:** unique, not_null, accepted_values and
  relationships, plus a singular test for a business
  rule (no zero or negative payments)
- **Mart:** `fct_client_month`, one row per client per
  month: amount due, amount paid, paid in full
- **Incremental:** `fct_payments` merges on
  `payment_id`, with a 3-day window for late data
- **Snapshot:** `clients_snapshot` keeps client status
  history (SCD Type 2)

## What the tests found
- Payment P1009 belongs to client C009, who doesn't
  exist: raise with the source owner, don't drop silently
- Payment P1011 is -2,400: likely a reversal (bounced
  debit order) to confirm with the business

## Run it
pip install dbt-duckdb, add a `profiles.yml` for
DuckDB, then: dbt seed, dbt build, dbt snapshot