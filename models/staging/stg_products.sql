SELECT
    product_id,
    COALESCE(product_category_name, 'non_categorise') AS category_name,
    CAST(product_weight_g AS FLOAT64) AS weight_g,
    CAST(product_length_cm AS FLOAT64) AS length_cm,
    CAST(product_height_cm AS FLOAT64) AS height_cm,
    CAST(product_width_cm AS FLOAT64) AS width_cm
FROM {{ source('olist', 'products') }}