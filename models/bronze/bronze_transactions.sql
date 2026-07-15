{{
    config(
        materialized='view'
    )
}}

SELECT * FROM {{ source('stage', 'transactions') }}