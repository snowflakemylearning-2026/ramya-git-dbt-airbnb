{{config(materialized = 'ephemeral')}}
WITH listings AS (
    SELECT
        listing_id,
        property_type,
        city,
        price_per_night_tag,
        listings_created_at
    FROM {{ ref('obt') }}
)
select * from listings