WITH

source AS (

  SELECT * FROM {{ source('ecom', 'raw_customers') }}

),

renamed AS (

  SELECT

    ----------  ids
    source.id AS customer_id,

    ---------- text
    source.name AS customer_name

  FROM source

)

SELECT * FROM renamed
