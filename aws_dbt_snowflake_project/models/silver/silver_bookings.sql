{{config (materialized = 'incremental', 
unique_key = 'booking_id'
)}}

SELECT booking_id,
       listing_id,
       booking_date,
       {{multiply('nights_booked','booking_amount', 2)}} + cleaning_fee + service_fee as total_booking_amount,
       booking_status,
       created_at
FROM {{ref("bronze_bookings")}}
{%if is_incremental() %}
WHERE created_at > (SELECT MAX(created_at) FROM {{ this }})
{%endif%}