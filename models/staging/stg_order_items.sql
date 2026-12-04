WITH

source AS (

  SELECT * FROM {{ source('ecom', 'raw_items') }}

),

renamed AS (

  SELECT

    ----------  ids
    source.id AS order_item_id,
    source.order_id,
    source.sku AS product_id

  FROM source

)

SELECT * FROM renamed
