-- revenue funnel 

WITH revenue_funnel as (
SELECT 
  COUNT(DISTINCT CASE WHEN event_type='page_view' THEN user_id END) as total_visitors,
  COUNT(DISTINCT CASE WHEN event_type='purchase' THEN user_id END) as total_buyers,
  SUM(CASE WHEN event_type='purchase' THEN amount END) as total_revenue,
  Count(CASE WHEN event_type='purchase' THEN 1 END) as total_orders
FROM 
  analytics-1-518919.sql_practice.sales_funnel
)
SELECT
total_visitors,
total_buyers,
total_revenue,
total_orders,
ROUND(total_revenue/total_orders,2) avg_order_value,
ROUND(total_revenue/total_visitors,2) revenue_per_visitor,
ROUND(total_revenue/total_buyers,2) revenue_per_buyer
FROM revenue_funnel
