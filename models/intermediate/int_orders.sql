{{
        config(
                materialized='incremental', unique_key='order_id'
        )
}}
 
with orders as (
select
order_id, location_id, customer_id, order_total,
tax_paid, ordered_at
,{{ inr_eur('order_total',3)}} as order_total_euro,
{{ inr_yen('order_total',3) }}as order_total_yen
from {{ ref('stg_orders') }}
{% if is_incremental() %}
{% endif %}
)
 
select * from orders