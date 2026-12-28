use olist_ecommerce;

create or replace view view_delivery_performance as
select
c.customer_unique_id,
c.customer_state,
o.order_id,
o.order_status,
o.order_purchase_timestamp,
o.order_delivered_customer_date,
o.order_estimated_delivery_date,
datediff(o.order_delivered_customer_date,o.order_purchase_timestamp) as actual_delivery_days,
datediff(o.order_purchase_timestamp,o.order_estimated_delivery_date) as estimated_delivery_days,
datediff(o.order_delivered_customer_date,o.order_estimated_delivery_date) as delay_days,
case
	when datediff(o.order_delivered_customer_date,o.order_estimated_delivery_date) > 0 then 'late'
    when datediff(o.order_delivered_customer_date,o.order_estimated_delivery_date) = 0 then 'on-time'
    else 'early'
end as delivery_status,
r.review_score
from fact_orders o
join dim_customers c on o.customer_id = c.customer_id
join dim_reviews r on r.order_id = o.order_id
where order_status = 'delivered' and
o.order_delivered_customer_date is not null;