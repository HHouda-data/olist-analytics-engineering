WITH source AS (

    SELECT * FROM {{ source('olist', 'Orders') }}

),

renamed AS (

    SELECT
        -- Identifiants (clés primaire et étrangère)
        order_id,
        customer_id,

        -- Statut de la commande
        order_status,

        -- Dates (conversion explicite en TIMESTAMP propre)
        CAST(order_purchase_timestamp AS TIMESTAMP) AS purchased_at,
        CAST(order_approved_at AS TIMESTAMP) AS approved_at,
        CAST(order_delivered_carrier_date AS TIMESTAMP) AS delivered_carrier_at,
        CAST(order_delivered_customer_date AS TIMESTAMP) AS delivered_customer_at,
        CAST(order_estimated_delivery_date AS TIMESTAMP) AS estimated_delivery_at

    FROM source

)

SELECT * FROM renamed