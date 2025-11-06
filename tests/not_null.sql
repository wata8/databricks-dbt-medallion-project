{% set model_name = source('silver', 'silver_data') %}

select *
from {{ model_name }}
where
    (
        {% for col in adapter.get_columns_in_relation(model_name) %}
            {{ col.column }} is null
            {% if not loop.last %} or {% endif %}
        {% endfor %}
    )
