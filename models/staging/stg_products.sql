WITH

source AS (

  SELECT * FROM {{ source('ecom', 'raw_products') }}

),

renamed AS (

  SELECT

    ----------  ids
    source.sku AS product_id,

    ---------- text
    source.name AS product_name,
    source.type AS product_type,
    source.description AS product_description,

    ---------- numerics
    {{ cents_to_dollars('price') }} AS product_price,

    ---------- booleans
    COALESCE(source.type = 'jaffle', FALSE) AS is_food_item,

    COALESCE(source.type = 'beverage', FALSE) AS is_drink_item

  FROM source

)

SELECT * FROM renamed
