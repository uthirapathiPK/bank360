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

from {{ref('bronze_loans')}}

where loan_status ='ACTIVE'