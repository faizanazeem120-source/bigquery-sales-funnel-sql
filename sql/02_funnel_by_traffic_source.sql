-- checking funnel traffic source 

With source_funnel as (
SELECT 
  traffic_source,
  Count(Distinct Case WHEN event_type='page_view' THEN user_id END) as stage,
  Count(Distinct Case WHEN event_type='add_to_cart' THEN user_id END) as cart,
  Count(Distinct Case WHEN event_type='purchase' THEN user_id END) as purchase
FROM 
  analytics-1-518919.sql_practice.sales_funnel
GROUP BY traffic_source
)
-- conversion of traffic over sources 
SELECT 
traffic_source,
stage,
cart,
purchase,
ROUND(cart*100/stage) cart_over_stage,
ROUND(purchase*100/stage) purchase_over_stage,
ROUND(purchase*100/cart) purchase_over_cart
FROM source_funnel
ORDER BY purchase DESC
