{{
    config(
        materialized='table'
    )
}}

SELECT

    c.customer_id,

    c.first_name,

    c.last_name,

    c.city,

    a.account_number,

    a.account_type,

    a.balance,

    l.loan_type,

    l.loan_amount

FROM {{ ref('dim_customer') }} c

LEFT JOIN {{ ref('dim_account') }} a

ON c.customer_id = a.customer_id

LEFT JOIN {{ ref('fact_loan') }} l

ON c.customer_id = l.customer_id