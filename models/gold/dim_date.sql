{{
    config(
        materialized='table'
    )
}}

SELECT DISTINCT

    CAST(transaction_date AS DATE) AS date_key,

    YEAR(transaction_date) AS year,

    MONTH(transaction_date) AS month,

    DAY(transaction_date) AS day,

    DAYNAME(transaction_date) AS day_name

FROM {{ ref('silver_transactions') }}