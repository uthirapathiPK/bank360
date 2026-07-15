{{
    config(
        materialized='table'
    )
}}

SELECT
card_id,
customer_id,
card_type,
card_number,
expiry_date,
status

from {{ref('bronze_cards')}}

where status = 'ACTIVE'