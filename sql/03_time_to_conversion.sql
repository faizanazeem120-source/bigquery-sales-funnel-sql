--- time to conversion analysis 

WITH user_journey as (
SELECT 
  user_id,
  MIN(CASE WHEN event_type='page_view' THEN event_date END) as stage_time,
  MIN(CASE WHEN event_type='add_to_cart' THEN event_date END) as cart_time,
  MIN(CASE WHEN event_type='purchase' THEN event_date END) as purchase_time
FROM 
  analytics-1-518919.sql_practice.sales_funnel
GROUP BY 
  user_id
HAVING 
  MIN(CASE WHEN event_type='purchase' THEN event_date END) IS NOT NULL
)

SELECT 
COUNT(*) as total_user,
AVG(TIMESTAMP_DIFF(cart_time,stage_time,MINUTE)) as avg_view_to_cart,
AVG(TIMESTAMP_DIFF(purchase_time,cart_time,MINUTE)) as avg_purchase_to_cart,
AVG(TIMESTAMP_DIFF(purchase_time,stage_time,MINUTE)) as avg_purchase_to_view
FROM user_journey
