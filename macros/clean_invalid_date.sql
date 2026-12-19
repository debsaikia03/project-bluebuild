
{% macro clean_invalid_date(date_column, reference_date) %}

    CASE
        WHEN {{ date_column }} < {{ reference_date }}
            THEN NULL
        ELSE {{ date_column }}
    END

{% endmacro %}
