{{
    config(
        materialized = 'table'
    )
}}

SELECT
emp_id,
emp_name,
branch_id,
designation,
salary
from {{ref('bronze_employee')}}