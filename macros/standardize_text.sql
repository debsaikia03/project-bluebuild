
{% macro standardize_text(column_name, case_type='lower') %}

    {% if case_type == 'upper' %}
        UPPER(TRIM({{ column_name }}))

    {% elif case_type == 'initcap' %}
        INITCAP(TRIM({{ column_name }}))

    {% else %}
        LOWER(TRIM({{ column_name }}))

    {% endif %}

{% endmacro %}
