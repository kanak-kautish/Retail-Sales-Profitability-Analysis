# Retail Sales & Profitability Analysis
## Business Performance Intelligence Dashboard

**Project Category:** Business Analysis & Business Intelligence  
**Project Type:** Independent Portfolio Project  
**Dataset:** Tableau Sample Superstore  
**Tools:** Microsoft Excel, MySQL, Microsoft Power BI

---

## 1. Executive Summary

This project explores retail sales and profitability using the Tableau Sample Superstore dataset.

The objective was to examine business performance beyond total sales by analysing profitability, regional differences, product performance, customer and order dimensions, discounts, and returns.

A structured analytical approach was followed, combining business-question definition, data profiling, data-quality validation, KPI calculations, SQL analysis, and Power BI reporting.

Microsoft Excel was used for initial data examination and analysis, MySQL for structured querying and validation, and Power BI for data modelling and interactive dashboard development.

The result is a multi-tool retail analytics project that demonstrates how transactional data can be organised, analysed, validated, and presented to support business understanding.

## 2. Business Context

Retail performance is influenced by several interconnected factors.

A business may generate high sales while experiencing weak profitability in certain product groups or regions. Discounts can affect profit margins, and returned orders add another dimension to performance analysis.

Reviewing only overall sales figures may therefore provide an incomplete understanding of business performance.

This project examines the available retail data across multiple dimensions to develop a more structured view of sales and profitability.

**Central business question:**

How can retail transaction data be analysed to understand sales performance, profitability, and variations across important business dimensions?

## 3. Business Objectives

The project was designed to:

- Understand the structure and quality of the available retail data.
- Establish relevant business performance indicators.
- Examine sales and profitability across regions and product categories.
- Analyse performance over time.
- Explore discount and returns patterns.
- Examine customer and order dimensions within the limitations of the dataset.
- Develop an interactive Power BI report.
- Validate important analytical calculations across different tools.

## 4. Scope of Analysis

The analysis covered the following areas:

| Analytical Area | Focus |
|---|---|
| Overall Performance | Sales, profit, quantity, orders, and profit margin |
| Time and Trends | Changes in sales and profit over time |
| Regional Performance | Comparison of performance across regions |
| Product Performance | Category, sub-category, and product-level analysis |
| Customer and Orders | Available customer and order dimensions |
| Discount and Profitability | Discount patterns and their relationship with profit |
| Returns | Returned-order analysis |
| Cross-Dimensional Analysis | Performance across combinations of business dimensions |

The project focuses on descriptive and diagnostic analysis rather than predictive modelling.

## 5. Dataset Understanding

### Dataset Source

Tableau Sample Superstore.

The dataset represents fictional retail transactions and is used for educational and analytical purposes.

### Dataset Components

| Dataset | Description |
|---|---|
| Orders | Transaction-level information covering sales, profit, products, customers, discounts, and shipping |
| Returns | Information identifying returned orders |
| People | Regional personnel information |

### Data Grain

The Orders dataset is maintained at the order-line level.

An individual Order ID may therefore appear across multiple rows when an order contains multiple products or order lines.

This distinction was important when calculating order counts and analysing returns.

## 6. Analytical Approach

The project followed a business-first workflow.

### Stage 1 — Data Understanding and Profiling

The initial work focused on understanding the available data before performing business analysis.

Activities included:

- Reviewing the dataset structure and columns.
- Understanding the available datasets.
- Examining data types and formats.
- Checking missing and blank values.
- Reviewing duplicates and categorical consistency.
- Understanding the relationships between datasets.

### Stage 2 — Data Quality and Validation

Data-quality checks were performed to establish whether the data was suitable for the planned analysis.

The process included:

- Reviewing data completeness.
- Checking field consistency.
- Examining identifiers and relationships.
- Validating calculations and aggregation logic.
- Identifying limitations that could affect interpretation.

### Stage 3 — Excel Analysis

Excel was used for initial analysis and calculation.

The work covered:

- Overall business performance.
- Time-based trends.
- Regional performance.
- Product analysis.
- Customer and segment analysis.
- Discount analysis.
- Returns analysis.
- Cross-dimensional analysis.

Excel also provided a reference for comparing important results generated through SQL.

### Stage 4 — SQL Analysis

MySQL was used to perform structured analysis using the prepared datasets.

The primary transaction table was `orders_final`, supported by the `returns` and `people` tables.

SQL activities included:

- Data profiling.
- Data-quality validation.
- Keys and relationships analysis.
- KPI calculations.
- Time and trend analysis.
- Regional analysis.
- Product analysis.
- Discount and profitability analysis.
- Returns analysis.
- Cross-dimensional analysis.
- Excel-to-SQL reconciliation.

SQL was used to apply consistent aggregation logic and examine business performance through structured queries.

### Stage 5 — Power BI Development

Power BI was used to develop the reporting layer.

The work included:

- Loading the required datasets.
- Configuring data relationships.
- Developing a date table.
- Creating DAX measures.
- Building report visuals.
- Organising report pages.
- Validating important calculations.

The final report contains six main report pages and two hidden drill-through pages for more detailed exploration.

## 7. KPI Definitions

The following KPIs were used throughout the project:

| KPI | Calculation or Definition |
|---|---|
| Total Sales | Sum of Sales |
| Total Profit | Sum of Profit |
| Total Quantity | Sum of Quantity |
| Total Orders | Distinct count of Order IDs |
| Profit Margin | Total Profit / Total Sales |
| Returned Orders | Distinct count of returned Order IDs |
| Regional Sales | Sales aggregated by region |
| Regional Profit | Profit aggregated by region |
| Product Sales | Sales aggregated by product dimensions |
| Product Profitability | Profit and margin across product dimensions |

### Important Calculation Considerations

**Profit Margin:** Calculated from total profit divided by total sales rather than by summing row-level margin percentages.

**Total Orders:** Calculated using distinct Order IDs because transaction rows and orders have different levels of granularity.

**Returned Orders:** Counted using distinct returned Order IDs, with care taken to avoid duplicated values when joining returns information to order-line data.

## 8. Power BI Reporting

The Power BI report presents retail performance through six main report pages and two hidden drill-through pages.

### Main Report Pages

The six main pages cover the following areas:

1. 01_Executive_Overview
2. 02_Sales_Trends
3. 03_Profitability_Discounts
4. 04_Customer_Order_Analysis
5. 05_Regional_Performance
6. 06_Customer_Analysis

### Hidden Drill-Through Pages

The report also contains two hidden pages:

1. Customer_ID_Detail_Analysis
2. Product_Detail_Analysis
 
These pages provide additional detail through drill-through navigation from relevant report visuals.

### Dashboard Evidence

The `Screenshots` folder contains selected screenshots of the final report pages.

The complete interactive report is available as a Power BI `.pbix` file in the `Power_BI` folder.

## 9. Cross-Tool Validation

An important part of the project was maintaining consistency across Excel, MySQL, and Power BI.

Key analytical calculations were compared to identify discrepancies arising from aggregation logic, joins, data modelling, or calculation definitions.

The validation approach considered:

- Consistent KPI definitions.
- Distinct order counting.
- Correct handling of returned orders.
- Aggregated profit margin calculations.
- Discount data types and percentage formatting.
- Power BI relationship behaviour.

This helped establish consistency between the analytical outputs produced by the three tools.

## 10. Data Quality Observations and Limitations

The project identified several considerations that affect how the data should be interpreted.

### Order-Line Granularity

An order can contain multiple transaction rows. Order counts must therefore use distinct Order IDs.

### Returns Analysis

Returned Order IDs may relate to multiple order lines. Joins must be handled carefully to avoid duplication in aggregated results.

### Product Identifier Anomaly

Some Product IDs map to multiple product names in the supplied dataset. This affects the interpretation of product-level analysis.

### Customer Identifier Anomaly

Customer identifier limitations affect the reliability of certain customer-level calculations.

For this reason, metrics such as customer lifetime value, customer return rate, and unique-person counts should not be presented as reliable outputs without resolving the underlying identifier issues.

### Dataset Scope

The available data does not support analysis of inventory, suppliers, employee performance, or several other operational areas.

All conclusions must remain within the scope of the supplied dataset.

## 11. Key Findings and Business Insights

The analysis identified several patterns across overall performance, time trends, regional profitability, product performance, and returns.

### 1. Overall Business Performance

- Total sales: 2,326,534.35
- Total profit: 292,296.81
- Overall profit margin: 12.56%

**Business insight:** Sales volume alone does not provide a complete picture of business performance. Profitability and profit margin must also be considered when evaluating performance.

### 2. Sales and Profit Trends

The analysis identified differences between sales and profit growth across the reporting period.

- In 2024, sales decreased by approximately 4.26%, while profit increased by approximately 20% compared with the previous year.
- Sales and profit increased during 2025 and 2026.
- In 2026, sales grew by approximately 21.44%, while profit grew by approximately 16.04%.

**Business insight:** Sales and profit do not always move at the same rate. In 2026, profit growth lagged behind sales growth, indicating that revenue expansion did not translate into proportional profit growth. This difference warrants further investigation.

### 3. Annual Profitability

- 2025 recorded the highest annual profit margin at approximately 13.46%.

**Business insight:** Evaluating annual performance through profit margin, in addition to sales and profit, helps identify differences in profitability across years.

### 4. Regional Profitability

The regional analysis showed variation in profit margins:

- Central: approximately 12.62%
- West: approximately 6.68%

Central recorded the highest regional profit margin, while West recorded the lowest.

**Business insight:** Regional performance varies in terms of profitability. Comparing sales, profit, and margin together provides a more complete view than evaluating regional sales alone.

### 5. Product Sub-Category Profitability

The Bookcases sub-category recorded:

- Sales: 115,361.20
- Profit: -3,632.07
- Profit margin: approximately -3.15%

**Business insight:** Bookcases generated sales but recorded an overall loss. This makes it a specific product sub-category requiring further investigation into its profitability.

### 6. Returns Analysis

- Total distinct orders: 5,111
- Returned orders: 296
- Return rate: approximately 5.79%

**Business insight:** Returns represent an additional dimension of business performance that should be monitored alongside sales and profitability. The calculated return rate is a baseline; the available analysis does not establish whether it is high or low against an industry benchmark.

### Overall Analytical Interpretation

The findings highlight several areas that deserve management attention:

- Revenue growth should be evaluated alongside profit growth and margin.
- Differences in annual and regional profitability warrant further investigation.
- The negative profitability recorded by Bookcases is a specific product-level concern.
- Returns should be monitored as part of overall business performance.

These observations are based on the analysis of the available sample dataset. They identify patterns and areas for further investigation but do not establish the causes behind the observed results.

## 12. Project Deliverables

| Deliverable | Description |
|---|---|
| Excel Workbook | Data profiling, validation, calculations, and business analysis |
| SQL Scripts | Structured queries for profiling, validation, KPIs, and business analysis |
| Power BI Report | Data model, DAX measures, and interactive reporting |
| Dashboard Screenshots | Selected visual evidence from the final report |
| Project Documentation | Methodology, scope, KPI definitions, and analytical limitations |


## 13. Skills Demonstrated

This project demonstrates practical application of:

### Business Analysis

- Business problem understanding.
- Business-question definition.
- Scope identification.
- KPI definition.
- Analytical requirements interpretation.
- Data-quality consideration.
- Business-oriented reporting.

### Data Analysis and SQL

- Data profiling.
- Data validation.
- SQL querying.
- Aggregation and filtering.
- Joins and relationship understanding.
- KPI calculations.
- Time-based and dimensional analysis.
- Cross-tool reconciliation.

### Business Intelligence

- Power BI data modelling.
- DAX measure development.
- Interactive dashboard reporting.
- Data visualisation.
- Report validation.

## 14. Recommendations

Based on the analytical findings, the following recommendations are proposed for management consideration.

### 1. Review Bookcases Profitability

**Finding:** The Bookcases sub-category generated sales of 115,361.20 but recorded a loss of 3,632.07, resulting in a negative profit margin of approximately -3.15%.

**Recommendation:**
- Review the pricing and discounting patterns of Bookcases products.
- Examine product-level profitability to identify products contributing to the overall loss.
- Evaluate whether changes to pricing, discount policies, or product mix could improve profitability.

**Expected business value:** Better visibility into loss-making products and opportunities to improve product-level profitability.

### 2. Investigate Regional Profitability Differences

**Finding:** Central recorded the highest regional profit margin at approximately 12.62%, while West recorded the lowest at approximately 6.68%.

**Recommendation:**
- Compare regional product mix, discount patterns, and shipping-related costs.
- Investigate the factors contributing to the profitability difference between regions.
- Use regional profit margin alongside sales and profit when reviewing regional performance.

**Expected business value:** Improved understanding of regional performance differences and better-informed regional business decisions.

### 3. Monitor Sales Growth Against Profit Growth

**Finding:** In 2026, sales increased by approximately 21.44%, while profit increased by approximately 16.04%.

**Recommendation:**
- Monitor sales growth and profit growth together.
- Track profit margin over time to identify periods when revenue growth is not translating into proportional profit growth.
- Investigate changes in discounts, product mix, and other profitability-related factors when such differences occur.

**Expected business value:** More balanced performance monitoring, with greater attention to profitable growth rather than revenue growth alone.

### 4. Monitor Return Performance

**Finding:** The analysis identified 296 returned orders out of 5,111 distinct orders, representing a return rate of approximately 5.79%.

**Recommendation:**
- Monitor return rates regularly.
- Analyse returns by product, category, and region to identify potential concentration patterns.
- Where return reasons are available, examine them to understand possible causes and identify improvement opportunities.

**Expected business value:** Better visibility into return patterns and potential opportunities to improve customer and operational outcomes.

### 5. Strengthen Annual Performance Monitoring

**Finding:** In 2024, sales decreased by approximately 4.26%, while profit increased by approximately 20%. In 2025, both sales and profit increased, and 2026 recorded further sales and profit growth.

**Recommendation:**
- Evaluate annual performance using sales, profit, and profit margin together.
- Investigate significant differences between revenue and profit growth.
- Use year-over-year comparisons to identify changes that require further analysis.

**Expected business value:** More informed performance evaluation and earlier identification of changes in business performance.

### Recommendation Limitations

These recommendations are analytical proposals based on the available dataset. The analysis identifies patterns requiring investigation but does not establish their root causes.

The recommendations have not been implemented or tested in a live business environment. Therefore, no actual financial improvement, cost reduction, or operational impact is claimed.

## 15. Project Status

**Status: Completed**

The Retail Sales & Profitability Analysis project has been completed within its defined scope as an end-to-end business analysis and reporting portfolio project.

The completed work includes:

- Business problem understanding and project scope definition.
- Dataset understanding, data profiling, and data quality validation.
- Excel-based data analysis and business performance calculations.
- SQL-based data exploration, KPI analysis, and cross-dimensional analysis.
- Power BI data modelling, DAX calculations, and interactive dashboard development.
- Analysis of sales, profit, profitability, regional performance, product performance, discounts, returns, and time trends.
- Documentation of key findings and business insights.
- Development of evidence-based business recommendations.
- Cross-tool validation and preparation of portfolio deliverables.

The project demonstrates the application of analytical and business analysis techniques to a fictional retail dataset. Recommendations are proposed for management consideration and have not been implemented or evaluated against real-world business outcomes.

