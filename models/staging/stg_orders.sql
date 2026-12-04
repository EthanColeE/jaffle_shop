WITH

source AS (

  SELECT * FROM {{ source('ecom', 'raw_orders') }}

),

renamed AS (

  SELECT

    ----------  ids
    source.id AS order_id,
    source.store_id AS location_id,
    source.customer AS customer_id,

    ---------- numerics
    source.subtotal AS subtotal_cents,
    source.tax_paid AS tax_paid_cents,
    source.order_total AS order_total_cents,
    {{ cents_to_dollars('subtotal') }} AS subtotal,
    {{ cents_to_dollars('tax_paid') }} AS tax_paid,
    {{ cents_to_dollars('order_total') }} AS order_total,

    ---------- timestamps
    {{ dbt.date_trunc('day','ordered_at') }} AS ordered_at

  FROM source

)

SELECT * FROM renamed
