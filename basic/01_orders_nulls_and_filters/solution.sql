SELECT
  order_id,
  customer_code,
  city,
  gross_amount,
  discount_amount
FROM
  orders
WHERE
  (
    customer_code NOT LIKE 'TEST-%'
  )
  AND (
    order_status = 'delivered'
  )
  AND (
    paid_at IS NOT NULL
  )
  AND (
    order_date BETWEEN '2026-10-01' AND '2026-10-12'
  )
  AND (
    city IN ('Bengaluru', 'Mumbai', 'Chennai')
  )
  AND (
    discount_amount IS NULL
    OR discount_amount = 0
  )
  ORDER BY gross_amount DESC, order_date ASC;   
