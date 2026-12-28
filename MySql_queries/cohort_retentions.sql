USE olist_ecommerce;
CREATE OR REPLACE VIEW view_cohort_retention AS
with customer_first_order as (
select c.customer_unique_id,Date_format(MIN(o.order_purchase_timestamp),'%Y-%m-01') as cohort_month
from fact_orders o join dim_customers c on o.customer_id = c.customer_id
where o.order_status = 'delivered'
group by c.customer_unique_id
),
customer_activities as(
	select 
	c.customer_unique_id,date_format(o.order_purchase_timestamp, '%Y-%m-01') as activity_month
    from fact_orders o join  dim_customers c
    on o.customer_id=c.customer_id
    where o.order_status = 'delivered'
    group by c.customer_unique_id,date_format(o.order_purchase_timestamp, '%Y-%m-01')
    ),
cohort_retention as(
select
f.cohort_month,
timestampdiff(MONTH, str_to_date(f.cohort_month, '%Y-%m-%d'), str_to_date(a.activity_month, '%Y-%m-%d')) as month_number,
count(distinct f.customer_unique_id) as active_customer
from customer_first_order f join 
customer_activities a on f.customer_unique_id = a.customer_unique_id
group by f.cohort_month,month_number
)
select
cohort_month,month_number,active_customer from cohort_retention;
    
