
{{
    config(
        materialized='table'
    )
}}

WITH date_spine AS (

    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="to_date('2016-01-01')",
        end_date="to_date('2021-01-01')"
    ) }}

)

SELECT
    TO_NUMBER(TO_CHAR(date_day, 'YYYYMMDD')) AS date_key,

    date_day AS full_date,

    YEAR(date_day) AS year,
    QUARTER(date_day) AS quarter,
    MONTH(date_day) AS month,
    MONTHNAME(date_day) AS month_name,

    DAY(date_day) AS day_of_month,
    DAYNAME(date_day) AS day_name,
    DAYOFWEEKISO(date_day) AS day_of_week,

    WEEKOFYEAR(date_day) AS week_of_year,

    CASE
        WHEN DAYOFWEEKISO(date_day) IN (6, 7)
            THEN TRUE
        ELSE FALSE
    END AS is_weekend

FROM date_spine
