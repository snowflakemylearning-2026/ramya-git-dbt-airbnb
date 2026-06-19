{% macro tag(col) %}
case when {{ col }} < 100 then 'low'
     when {{ col }} < 200 then 'moderate'
     else 'expensive' end
{% endmacro %}