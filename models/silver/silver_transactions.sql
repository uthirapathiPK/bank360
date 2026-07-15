{{
    config(
        materialized='incremental',
        unique_key='transaction_id'
    )
}}

SELECT
transaction_id,
account_id,
transaction_date,
transaction_type,
amount,
channel,
status

from {{ref('bronze_transactions')}}
where status = 'SUCCESS'
{% if is_incremental() %}
and
 TRANSACTION_DATE > (select max(TRANSACTION_DATE) from {{this}})

{% endif %}