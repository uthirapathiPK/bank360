{{
    config(
        materialized='table'
    )
}}

SELECT DISTINCT

    channel

FROM {{ ref('silver_transactions') }}