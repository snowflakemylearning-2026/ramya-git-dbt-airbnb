{{config(materialized = 'incremental', unique_key = 'host_id')}}

SELECT host_id,
        REPLACE(host_name, ' ','_') host_name,
         host_since,
         CASE WHEN is_superhost = true THEN 'Yes' ELSE 'No' END AS is_superhost,
         CASE WHEN response_rate > 95  THEN 'Excellent'
              WHEN response_rate > 80 THEN 'Good'
              WHEN response_rate > 60 THEN 'Fair'
              ELSE 'Poor' END AS response_quality,
              created_at
FROM {{ref("bronze_hosts")}}  