WITH

orders AS (

  SELECT * FROM {{ ref('stg_orders') }}

),

order_items AS (

  SELECT * FROM {{ ref('order_items') }}

),

order_items_summary AS (

  SELECT
    order_items.order_id,

    SUM(order_items.supply_cost) AS order_cost,
    SUM(order_items.product_price) AS order_items_subtotal,
    COUNT(order_items.order_item_id) AS count_order_items,
    SUM(
      CASE
        WHEN order_items.is_food_item THEN 1
        ELSE 0
      END
    ) AS count_food_items,
    SUM(
      CASE
        WHEN order_items.is_drink_item THEN 1
        ELSE 0
      END
    ) AS count_drink_items

  FROM order_items

  GROUP BY 1

),

compute_booleans AS (

  SELECT
    orders.*,

    order_items_summary.order_cost,
    order_items_summary.order_items_subtotal,
    order_items_summary.count_food_items,
    order_items_summary.count_drink_items,
    order_items_summary.count_order_items,
    order_items_summary.count_food_items > 0 AS is_food_order,
    order_items_summary.count_drink_items > 0 AS is_drink_order

  FROM orders

  LEFT JOIN
    order_items_summary
    ON orders.order_id = order_items_summary.order_id

),

customer_order_count AS (

  SELECT
    *,

    ROW_NUMBER() OVER (
      PARTITION BY compute_booleans.customer_id
      ORDER BY compute_booleans.ordered_at ASC
    ) AS customer_order_number

  FROM compute_booleans

)

SELECT * FROM customer_order_count
