# Olist E-Commerce Analytics Dashboard (MySQL • Python • Power BI)

End-to-end analytics project built on the **Olist Brazilian E-Commerce dataset** (**96K orders**, **93K unique customers**, **15.42M revenue**) to evaluate executive revenue growth, cohort retention, RFM customer segmentation, and logistics SLA impact on customer reviews.

## Tech Stack
* **Database & Modeling:** MySQL (Star Schema)
* **Data Processing:** Python
* **BI & Visualization:** Power BI Desktop (DAX, Cohort Matrix, RFM Segmentation)

## Dashboard Preview

### 1. Executive Performance & Revenue Overview
![Executive Overview](dashboard/screenshots/page1_executive_overview.png)
* **KPIs:** 96K Total Orders | 93K Unique Customers | 15.42M Total Revenue | 6.65% Late Delivery % | 4.16 Avg Review Score.
* **Key Insights:** Health & Beauty (`beleza_saude`), Watches & Gifts (`relogios_presentes`), and Bed Bath & Table (`cama_mesa_banho`) lead total revenue. Monthly order volume scaled sharply through 2017–2018, with noticeable review-score dips during peak volume spikes.

### 2. Cohort Retention & RFM Customer Segmentation
![Retention & RFM](dashboard/screenshots/page2_retention_rfm.png)
* **Cohort Heatmap:** Tracks monthly retention across acquisition cohorts.
* **RFM Breakdown:** Segments the customer base across 6 groups (`lost customers`, `loyal customers`, `new customers`, `potential loyalist`, `churned customers`, `champions`).
* **Key Insight:** **Champions** average **123.69 days** recency, **1.70** frequency, and **340.71** spend—more than double the average spend of lost customers (**166.72**).

### 3. Logistics & Fulfillment SLA Analysis
![Logistics & Fulfillment](dashboard/screenshots/page3_logistics_fulfillment.png)
* **KPIs:** 6.65% Late Delivery % | 9.76% 1-Star Reviews | 4.16 Avg Review Score.
* **Key Insights:** Late deliveries drive **53.74%** 1-star reviews and drop average review scores from **4.29** (early) / **4.03** (on-time) down to **2.27**. Regional bottlenecks hit states like **AL (20.85%)**, **MA (17.04%)**, and **SE (14.97%)** hardest.

## Key Business Recommendations
1. **Fix Regional Fulfillment Bottlenecks:** Prioritize carrier SLA audits in high-delay states (`AL`, `MA`, `SE`, `PI`, `CE`).
2. **Protect High-Value Champions:** Launch targeted retention offers for `loyal customers` and `potential loyalist` cohorts to migrate them into the `champions` tier.
3. **Peak-Season Buffer Planning:** Add estimated delivery buffers during high-volume spikes (e.g., Black Friday) to reduce late-delivery-driven 1-star reviews.
