{{config ( materialized = 'incremental', 
unique_key = 'listing_id'
)}}
SELECT listing_id,
        host_id,
       property_type,
       room_type,
       city,
       country,
       accommodates,
       bathrooms,
       bedrooms,
       PRICE_PER_NIGHT,
       {{tag('PRICE_PER_NIGHT')}} as price_per_night_tag,
       created_at
FROM {{ref("bronze_listings")}}
{% if is_incremental() %}
where created_at > (select coalesce(max(created_at), '1900-01-01') from {{this}})
{% endif %}