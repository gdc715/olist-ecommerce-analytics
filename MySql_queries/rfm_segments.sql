use olist_ecommerce;
create or replace view rfm_segments as
with reference_point as (
select date_add(max(order_purchase_timestamp),interval 1 day) as snapshot_date
from fact_orders
where order_status='delivered'
),
raw_rfm as(
select
c.customer_unique_id,
datediff((select snapshot_date from reference_point),max(o.order_purchase_timestamp)) as recency_value,
count(distinct o.order_id) as frequency,
round(sum(oi.price + oi.freight_value),2) as monetary
from dim_customers c
join fact_orders o on o.customer_id = c.customer_id
join fact_order_items oi on o.order_id = oi.order_id
where o.order_status='delivered'
group by c.customer_unique_id
order by monetary desc
),
rfm_scores as (
select
customer_unique_id,
recency_value,
frequency,
monetary,
ntile(5) over(order by recency_value desc ) as r_score,
ntile(5) over(order by frequency asc) as f_score,
ntile(5) over(order by monetary asc) as m_score
from raw_rfm
)
select 
customer_unique_id,
recency_value,
frequency,
monetary,
r_score,
f_score,
m_score,
case
when r_score >=4 and f_score >=4 and m_score >=4 then 'champions'
when r_score >=3 and f_score >=3 then 'loyal customers'
when r_score >=4 and f_score =1 then 'new customers'
when r_score <=2 and f_score <=2 then 'churned customers'
when r_score <=2 and f_score >=3 then 'lost customers'
else 'potential loyalist'
end as customer_segment
from rfm_scores;



