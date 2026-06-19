{{config(materialized = 'ephemeral')}}
WITH hosts AS (
    SELECT
        host_id,
        host_name,
        host_since,
        is_superhost,
        hosts_created_at
    FROM {{ ref('obt') }}
)
select * from hosts