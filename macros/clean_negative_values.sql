
{% macro clean_negative_values(column_name) %}

    CASE
        WHEN {{ column_name }} <= 0 THEN NULL
        ELSE {{ column_name }}
    END

{% endmacro %}
