{{ config(materialized="table") }}
 
with cte as (select ID as Order_ID, store_id as location_id,customer_id,
order_total/100  as order_total,
(tax_paid*100)/subtotal as tax_paid,
TO_DATE(ordered_at) as Ordered_at from {{ source("src", "orders") }})
select * from cte  where order_total>0