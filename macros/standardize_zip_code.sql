
{% macro standardize_zip_code(column_name) %}

    LPAD(
        TRIM(TO_VARCHAR({{ column_name }})),
        5,
        '0'
    )

{% endmacro %}
