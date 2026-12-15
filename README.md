Customer Segmentation & Behaviour Analysis

Customer Segmentation and Behaviour Analysis using SQL, PostgreSQL and Power BI

1. Project Overview

This project analyses customer purchasing behaviour using transactional data from the UCI Online Retail dataset. The objective is to understand customer value, identify distinct customer segments, examine purchasing patterns and provide actionable business recommendations.

The project combines SQL-based data cleaning and analysis, RFM (Recency, Frequency, Monetary) customer segmentation, and an interactive Power BI dashboard.

2. Business Objectives

The analysis aims to answer the following business questions:

Who are the most valuable customers?

How are customers distributed across RFM segments?

Which customer segments contribute the most historical monetary value?

How frequently do customers make purchases?

Which previously valuable customers may require attention?

How are customers and gross sales distributed geographically?

What actions could the business consider based on customer behaviour?

3. Dataset

Source:[UCI Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)

The dataset contains retail transaction records from 1 December 2010 to 9 December 2011.

Original dataset characteristics:

541,909 transaction records

8 original columns

Customer, invoice, product, quantity, pricing and country information

The dataset was examined and prepared for analysis, including consideration of missing customer identifiers, duplicate records, cancellations and invalid transaction values.

4. Tools & Technologies

PostgreSQL: Data cleaning, transformation, querying and customer-level analysis.

SQL: Aggregations, filtering, joins, CTEs, calculations and business analysis.

Power BI: Dashboard development and data visualisation.

DAX: Measures and calculated columns for dashboard metrics.

GitHub: Project documentation, SQL scripts and portfolio organisation.

5. Project Workflow

Phase 1 — Data Preparation

Examined the original transaction dataset.

Investigated data quality issues.

Prepared cleaned transaction data.

Distinguished sales transactions from other transaction types.

Phase 2 — RFM Analysis

Calculated customer-level Recency, Frequency and Monetary values.

Evaluated customer eligibility for RFM scoring.

Applied the project's RFM scoring and classification logic.

Created six customer segments.

Phase 3 — Business Analysis

Investigated:

Highest-spending customers.

Purchase frequency and customer spending.

Repeat-purchase behaviour.

Previously valuable inactive customers.

High-value customers within the At Risk segment.

Revenue contribution by RFM segment.

Geographic customer distribution and gross sales.

Phase 4 — Power BI Dashboard
customer-segmentation-analysis/screenshots
/customer_segmentation_dashboard.png

Developed a dashboard to communicate customer behaviour and segment performance through KPI cards and visual comparisons.

6. Key Findings

4,338 customers were included in the final RFM segmentation.

£8,887,208.89 in gross sales was recorded from identified customers.

Champions contributed approximately 72.8% of total RFM monetary value.

Hibernating was the largest segment by customer count, with 1,597 customers.

470 customers were classified as At Risk.

The average purchase frequency was 4.27 orders per customer.

The United Kingdom accounted for approximately 82% of identified-customer gross sales.

7. Power BI Dashboard
 ![Customer Segmentation Dashboard](screenshots/%20customer_segmentation_dashboard.png)

The dashboard includes:

RFM-scored customer count.

Gross sales from identified customers.

Average orders per customer.

At-risk customer count.

Average monetary value per customer.

Customer distribution by RFM segment.

Revenue contribution by RFM segment.

Customer distribution by purchase frequency.

Identified customers by country (Top 10).



8. Business Recommendations

Based on the observed customer behaviour:

Champions: Focus on retention and maintaining strong customer relationships.

Hibernating: Investigate re-engagement opportunities, prioritising customers with meaningful historical value.

At Risk: Review high-value inactive customers and consider targeted retention efforts.

Potential Loyalists: Encourage repeat purchases and strengthen customer engagement.

Loyal Customers: Monitor purchasing activity and maintain loyalty.

Recent Frequent Customers: Encourage continued purchasing and monitor their developing customer value.

These are proposed actions based on historical descriptive analysis, not measured campaign outcomes.

9. Repository Structure

customer-segmentation-analysis/
│
├── documentation/
│   └── Business findings and project documentation
│
├── power-bi/
│   ├── dashboard flagship project.pbix
│   └── README.md
│
├── screenshots/
│   └── customer_segmentation_dashboard.png
│
├── sql/
│   ├── SQL scripts
│   ├── analysis/
│   └── README.md
│
└── README.md

10. Limitations

The analysis is based on historical transaction data.

Historical monetary value does not represent profit or predict future revenue.

The At Risk segment is based on the project's RFM classification and does not confirm customer churn.

Country-level customer value should be interpreted cautiously where customer populations are small.

The analysis is descriptive and does not establish causation or measure the impact of marketing campaigns.

11. Project Deliverables

SQL scripts for data preparation, RFM segmentation and business analysis.

Power BI dashboard file.

Dashboard screenshot.

Project and methodology documentation.

Project focus: Turning transactional data into customer-level insights that support business understanding and decision-making.
