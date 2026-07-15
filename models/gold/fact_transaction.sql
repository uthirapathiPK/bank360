{{
    config(
        materialized='incremental',
        unique_key='transaction_id'
    )
}}

SELECT

    t.transaction_id,

    t.account_id,

    a.customer_id,

    CAST(t.transaction_date AS DATE) AS date_key,

    t.transaction_date,

    t.transaction_type,

    t.amount,

    t.channel,

    t.status

FROM {{ ref('silver_transactions') }} t

JOIN {{ ref('silver_accounts') }} a

ON t.account_id = a.account_id

{% if is_incremental() %}

WHERE t.transaction_date >

(
    SELECT COALESCE(MAX(transaction_date),'1900-01-01')

    FROM {{ this }}
)

{% endif %}