{{
    config(
        materialized='table'
    )
}}

SELECT

    branch_id,
    branch_name,
    city,
    state,
    manager_name

FROM {{ ref('bronze_branch') }}