WITH

source AS (

  SELECT * FROM {{ source('ecom', 'raw_supplies') }}

),

renamed AS (

  SELECT

    ----------  ids
    {{ dbt_utils.generate_surrogate_key(['id', 'sku']) }} AS supply_uuid,
    source.id AS supply_id,
    source.sku AS product_id,

    ---------- text
    source.name AS supply_name,

    ---------- numerics
    {{ cents_to_dollars('cost') }} AS supply_cost,

    ---------- booleans
    source.perishable AS is_perishable_supply

  FROM source

)

SELECT * FROM renamed
