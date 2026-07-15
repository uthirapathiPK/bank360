{{
    config(
        materialized='table'
    )
}}

SELECT

    loan_id,

    customer_id,

    loan_type,

    loan_amount,

    interest_rate,

    loan_status,

    start_date,

    end_date

FROM {{ ref('silver_loans') }}