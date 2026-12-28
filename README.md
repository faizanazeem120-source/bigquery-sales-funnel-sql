# BigQuery Sales Funnel SQL Analysis

SQL queries written for **Google BigQuery** against `analytics-1-518919.sql_practice.sales_funnel` to evaluate user progression, acquisition channels, conversion speed, and monetization.

## Repository Structure

```text
├── README.md
├── sql/
│   ├── 01_funnel_stages.sql
│   ├── 02_funnel_by_traffic_source.sql
│   ├── 03_time_to_conversion.sql
│   └── 04_revenue_funnel.sql
└── docs/
```

## Queries Included

1. **Funnel Stages (`sql/01_funnel_stages.sql`)**
   - Counts distinct users across `page_view`, `add_to_cart`, `checkout_start`, `payment_info`, and `purchase`.
   - Calculates step-to-step conversion percentages.
2. **Funnel by Traffic Source (`sql/02_funnel_by_traffic_source.sql`)**
   - Breaks down `page_view`, `add_to_cart`, and `purchase` users by `traffic_source`.
   - Computes cart-to-view, purchase-to-view, and purchase-to-cart ratios, ordered by purchases descending.
3. **Time to Conversion (`sql/03_time_to_conversion.sql`)**
   - Uses a `user_journey` CTE with `MIN(event_date)` per stage and `HAVING` to isolate users who completed a purchase.
   - Computes average `TIMESTAMP_DIFF` (in minutes) across funnel steps.
4. **Revenue Funnel (`sql/04_revenue_funnel.sql`)**
   - Aggregates visitors, buyers, orders, and total revenue from `purchase` events.
   - Calculates **Average Order Value (AOV)**, **Revenue per Visitor (RPV)**, and **Revenue per Buyer**.

## Notes & Caveats

- **Identifier quoting:** BigQuery project IDs containing hyphens should be wrapped in backticks (`` `analytics-1-518919.sql_practice.sales_funnel` ``).
- **Division & rounding:** Depending on column types, prefer `100.0` and `SAFE_DIVIDE()` to avoid truncation or divide-by-zero issues.
- **First-touch attribution:** `03_time_to_conversion.sql` uses first-ever timestamps per `user_id`, which can overstate durations for returning buyers with cross-visit carts.
- **Alias naming:** In `03_time_to_conversion.sql`, double-check the output aliases so `cart_to_purchase` and `view_to_purchase` match the `TIMESTAMP_DIFF` argument order.
