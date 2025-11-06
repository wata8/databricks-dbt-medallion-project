{% macro avg(columns) %}
  {% for col in columns %}
    avg({{ col }}) as avg_{{ col }}
    {% if not loop.last %},{% endif %}
    {% endfor %}
{% endmacro %}