use olist_ecommerce;

SELECT 
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM rfm_segments), 2) AS '%_of_base',
    ROUND(AVG(monetary), 2) AS avg_spend,
    ROUND(AVG(recency_value), 0) AS avg_recency_days
FROM rfm_segments
GROUP BY customer_segment
ORDER BY total_customers DESC;