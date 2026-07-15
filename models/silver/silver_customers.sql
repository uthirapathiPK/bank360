{{
    config(
        materialized='table'
    )
}}

WITH customer_clean AS (

    SELECT
        customer_id,
        UPPER(TRIM(first_name)) AS first_name,
        UPPER(TRIM(last_name)) AS last_name,
        dob,
        gender,
        phone,
        LOWER(email) AS email,
        address,
        city,
        state,
        pincode,
        updated_date,

        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY updated_date DESC
        ) AS rn

    FROM {{ ref('bronze_customers') }}

)

SELECT
    customer_id,
    first_name,
    last_name,
    dob,
    gender,
    phone,
    email,
    address,
    city,
    state,
    pincode,
    updated_date

FROM customer_clean

QUALIFY rn = 1