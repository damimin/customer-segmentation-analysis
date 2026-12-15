Power BI Dashboard — Customer Segmentation & Behaviour Analysis

Overview

This Power BI dashboard presents customer segmentation and purchasing behaviour using customer-level RFM data and cleaned transaction data.

Dashboard Components

RFM-scored customer count

Gross sales from identified customers

Average orders per customer

At-risk customer count

Average monetary value per customer

Customer distribution by RFM segment

Revenue contribution by RFM segment

Customer distribution by purchase frequency

Identified customers by country (Top 10)

Key Findings

4,338 customers were included in the final RFM segmentation.

Gross sales from identified customers totalled £8,887,208.89.

Champions contributed the largest share of historical monetary value.

Hibernating customers represented the largest RFM segment by customer count.

470 customers were classified as At Risk.

Validation

Dashboard metrics were checked against SQL query outputs to verify customer counts, gross sales, average purchase frequency and segment-level revenue.

Tools Used

Power BI

DAX

PostgreSQL

SQL

Important Considerations

Historical monetary value is not a prediction of future revenue.

Gross sales should not be interpreted as profit.

At Risk classification does not establish confirmed customer churn.

Country-level sales per customer should be interpreted cautiously, especially for countries with small customer populations.
