Source Data Quality Issue Log – Project Bluebuild

{% docs data_quality_issue_001 %}

Title: Invalid Product Measurements

Model: stg_raw__products

Description: During data quality testing, some records were identified with zero in a physical measurement columnn

Affected column: product_weight_g

{% enddocs %}

{% docs data_quality_issue_002 %}

Title: Invalid Carrier Delivery Timestamps

Model: stg_raw__orders

Description: During Bronze layer data-quality testing, records were identified where the carrier delivery timestamp occurred before the order purchase timestamp.

Affected column:

order_delivered_carrier_date
order_purchase_timestamp

{% enddocs %}