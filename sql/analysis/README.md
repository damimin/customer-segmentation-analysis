Business Analysis SQL Queries

Overview

This folder contains SQL queries used to investigate customer behaviour, purchasing patterns, customer value, and revenue contribution as part of the Customer Segmentation Analysis project.

The analysis uses the customer-level RFM data and cleaned transaction data developed in the main SQL workflow.

Business Questions Investigated

The queries address the following business questions:

Customer spending: Who are the highest-spending customers?

Purchase frequency: How does customer spending vary across purchase-frequency groups?

Repeat purchasing: How many customers make repeat purchases, and how much historical revenue is associated with them?

Customer inactivity: Which previously valuable customers have become inactive?

At-risk customers: What is the historical monetary value of customers in the upper quartile of the At Risk segment?

Segment contribution: How much revenue does each RFM customer segment contribute?

Geographic performance: How are customers and gross sales distributed across countries?

SQL Files:

                File                                                                            Purpose

Add purchase frequency and spending analysis.sql                        Examines customer spending across purchase-frequency groups.

Add top 10 highest-spending customer analysis.sql                       Identifies the ten highest-spending customers.

Repeat-purchase customers.sql                                           Identifies customers with more than one purchase.

repeat_customer_revenue.sql                                             Calculates historical revenue associated with repeat customers.

top_20_high_value_inactive_customers.sql                                Identifies high-value customers within the inactive/At Risk group.

at_risk_upper_quartile_analysis.sql                                     Quantifies the upper-quartile monetary-value cohort within the At Risk segment.

segment_revenue_contribution.sql                                        Summarises revenue contribution by RFM segment.

country level revenue analysis.sql                                      Analyses customer counts, gross sales, and gross sales per customer by country.

Data and Methodology:

- Cleaned transaction data is used for transaction-level and geographic analysis.

- Customer-level RFM data is used for customer spending, purchase frequency, and segmentation analysis.

- Repeat purchases are identified using purchase frequency greater than one.

- Revenue calculations distinguish sales transactions from other transaction types where applicable.

- The At Risk upper-quartile analysis uses the 75th percentile of monetary value within that segment.

Important Considerations:

- Historical monetary value is not a prediction of future revenue.

- The At Risk classification identifies customers based on the project's RFM scoring and segment rules; it does not establish confirmed churn.

- Gross sales should not be interpreted as profit.

- Country-level sales per customer should be interpreted carefully, particularly for countries with small customer populations.

Project Context

These queries form the business-analysis stage of the Customer Segmentation Analysis project. Their findings support the interpretation of customer segments and the Power BI dashboard.
