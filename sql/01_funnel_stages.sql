-- define sales funnel and different stages 

With funnel_stages as (
SELECT 
 Count(Distinct Case WHEN event_type='page_view' THEN user_id END) as stage_view,
 Count(Distinct Case WHEN event_type='add_to_cart' THEN user_id END) as cart_view,
 Count(Distinct Case WHEN event_type='checkout_start' THEN user_id END) as checkout_view,
 Count(Distinct Case WHEN event_type='payment_info' THEN user_id END) as payment_view,
 Count(Distinct Case WHEN event_type='purchase' THEN user_id END) as purchase_view
FROM 
analytics-1-518919.sql_practice.sales_funnel
--WHERE event_date >= TIMESTAMP(DATE_SUB(CURRENT_DATE(),Interval 30 DAY))
)
-- Checking user conversions per stage 
SELECT 
  stage_view,
  ROUND(cart_view*100/stage_view) stage_to_cart_view,
  cart_view,
  ROUND(checkout_view*100/cart_view) cart_to_checkout_view,
  checkout_view,
  ROUND(payment_view*100/checkout_view) checkout_to_payment_view,
  payment_view,
  ROUND(purchase_view*100/payment_view) payment_to_purchase_view

FROM funnel_stages
