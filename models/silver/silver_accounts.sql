{{
    config(
        materialized='table'
    )
}}

SELECT

    account_id,
    customer_id,
    account_number,
    account_type,
    open_date,
    balance,
    status

FROM {{ ref('bronze_accounts') }}