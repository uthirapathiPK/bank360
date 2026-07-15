{{
    config(
        materialized='table'
    )
}}

SELECT
 customer_id,
    first_name,
    last_name,
    gender,
    dob,
    city,
    state,
    phone,
    email

FROM {{ ref('silver_customers') }}