{% set configs = [
    {
        "table": "airbnb.gold.obt",
        "columns": "gold_obt.booking_id, gold_obt.listing_id, gold_obt.total_booking_amount, gold_obt.host_id,gold_obt.price_per_night",
        "alias": "gold_obt"
    },
    {
        "table": "AIRBNB.GOLD.DIM_LISTINGS",
        "columns": "",
        "alias": "dim_listings",
        "join_condition" : "gold_obt.listing_id = dim_listings.listing_id"
   },
   {
        "table": "AIRBNB.GOLD.DIM_HOSTS",
        "columns": "",
        "alias": "dim_hosts",
        "join_condition" : "gold_obt.host_id = dim_hosts.host_id"
   } ] %}


SELECT 
{{configs[0]['columns']}}
FROM
{% for config in configs%}
{% if loop.first%}
{{config['table']}} AS {{config['alias']}}
{% else %}
LEFT JOIN {{config['table']}} AS {{config['alias']}}
ON {{config['join_condition']}}
{% endif %} 
{% endfor %}