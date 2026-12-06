
# Project Documentation & Methodology

# Retail Sales & Profitability Analysis — Business Performance Intelligence Dashboard

**Project Type:** Business Analysis & Data Analytics Portfolio Project  
**Project Level:** Beginner / Fresher Portfolio Project  
**Dataset:** Tableau Sample Superstore  
**Tools:** Microsoft Excel, MySQL, Microsoft Power BI  
**Documentation Status:** Portfolio Documentation  
**Data Classification:** Sample / Fictional Retail Data  

---

## 1. Project Overview

### 1.1 Background

Retail businesses generate substantial amounts of transactional data through customer orders, product sales, discounts, shipping activities, and returns.

However, raw transaction data does not automatically provide a clear understanding of business performance. It must be examined, structured, validated, and analysed to identify meaningful patterns and potential areas of concern.

This project uses the Tableau Sample Superstore dataset to examine retail sales and profitability performance through a structured analytical process.

The project follows a business-first approach: understanding the business context, identifying relevant performance measures, analysing the data, and presenting the results through an interactive Power BI dashboard.

### 1.2 Project Purpose

The purpose of this project is to demonstrate how business and data analysis techniques can be applied to a retail business scenario.

The project focuses on:

- Understanding overall sales and profitability.
- Examining performance across regions, product categories, and customer segments.
- Identifying products and areas associated with weaker profitability.
- Analysing sales and profit trends over time.
- Examining discounting and product returns.
- Presenting relevant business performance information through an interactive dashboard.

### 1.3 Project Approach

The project follows the principle:

**Business First → Data Understanding → Data Preparation → Analysis → Reporting**

The work was carried out using three primary tools:

1. **Excel:** Initial data inspection, profiling, validation, calculations, and exploratory analysis.
2. **MySQL:** Structured querying, analytical calculations, data validation, and reconciliation.
3. **Power BI:** Data modelling, DAX calculations, interactive reporting, and dashboard development.

---

## 2. Business Problem

Retail management needs a clear view of sales and profitability to understand how the business is performing across different dimensions.

Looking only at total sales can provide an incomplete picture. High sales do not necessarily indicate strong profitability, and discounting or product returns may influence financial performance.

The project therefore examines the following business questions:

1. What are the overall sales, profit, quantity, and profitability levels?
2. How does performance vary across regions?
3. Which product categories and sub-categories contribute most to sales and profit?
4. Are there products or product groups generating negative profit?
5. How does business performance change over time?
6. How do discounts relate to sales and profitability?
7. What patterns can be observed in returned orders?
8. Which business dimensions deserve further management attention?

These questions provide the analytical direction for the project.

---

## 3. Project Objectives

The main objectives are:

- Establish a reliable understanding of the supplied retail dataset.
- Inspect and validate the underlying data before analysis.
- Calculate relevant business performance indicators.
- Analyse performance across time, geography, products, and customers.
- Use SQL to perform structured analysis and validate analytical results.
- Develop a Power BI data model and interactive dashboard.
- Maintain consistency between analytical outputs from Excel, SQL, and Power BI.
- Document important data-quality observations and analytical limitations.

---

## 4. Project Scope

### 4.1 Included in Scope

The project covers:

- Retail transaction data analysis.
- Sales and profit analysis.
- Profit margin analysis.
- Order and quantity analysis.
- Regional performance analysis.
- Product category and sub-category analysis.
- Customer segment analysis.
- Discount analysis.
- Returned-order analysis.
- Time-based performance analysis.
- Data profiling and quality checks.
- Excel-based calculations and analysis.
- SQL-based data analysis.
- Power BI data modelling and dashboard reporting.
- Cross-tool validation of key metrics.

### 4.2 Excluded from Scope

The project does not cover:

- Inventory management or stock-level analysis.
- Supplier and procurement performance.
- Employee performance analysis.
- Warehouse and logistics optimisation.
- Real-time retail monitoring.
- Predictive sales forecasting.
- Machine learning models.
- Customer lifetime value modelling.
- A production-ready enterprise reporting system.
- Implementation of operational or commercial business changes.

These areas are outside the scope of the available dataset and the objectives of this portfolio project.

---

## 5. Dataset Overview

### 5.1 Dataset Source

The project uses the Tableau Sample Superstore dataset.

The dataset represents fictional retail transactions and is intended for analytical and demonstration purposes.

It is not actual operational data from a real retail organisation.

### 5.2 Dataset Components

The dataset contains three main data components:

| Dataset | Purpose |
|---|---|
| Orders | Transaction-level sales, product, customer, shipping, discount, and profit information |
| Returns | Information identifying returned orders |
| People | Regional personnel information associated with the sample dataset |

### 5.3 Data Grain

The primary Orders dataset is maintained at the order-line level.

This means an order may contain multiple rows when multiple products or order lines are involved.

This distinction is important when calculating order counts and joining related datasets.

For example, the number of orders should be calculated using distinct Order IDs rather than simply counting transaction rows.

### 5.4 Dataset Limitations

The dataset provides a useful foundation for retail performance analysis, but it has limitations:

- It represents sample rather than real-world operational data.
- It does not contain inventory or supplier information.
- It does not provide a complete operational view of the retail business.
- Its customer and product identifiers contain data-quality considerations that must be respected during analysis.
- It cannot support conclusions about actual business performance outside the supplied sample.

All conclusions must therefore remain within the evidence available in the dataset.

---

## 6. Tools and Technologies

| Tool | Role in the Project |
|---|---|
| Microsoft Excel | Data inspection, profiling, validation, calculations, and exploratory analysis |
| MySQL | Structured data querying, analytical calculations, QA checks, and reconciliation |
| Microsoft Power BI | Data modelling, DAX measures, interactive dashboards, and reporting |
| DAX | Business calculations and measures within Power BI |
| SQL | Data retrieval, aggregation, filtering, joins, and analytical validation |
| Markdown | Project documentation and portfolio publishing |

---

## 7. Analytical Methodology

The project was completed through a structured analytical workflow.

### 7.1 Data Understanding and Profiling

The initial stage involved examining the dataset to understand:

- Available columns and their meanings.
- Data types and formats.
- Dataset size and structure.
- Missing or blank values.
- Duplicate records.
- Consistency of categorical values.
- Relationships between the available datasets.

The purpose was to understand the data before using it for business analysis.

### 7.2 Data Preparation and Validation

The data was inspected and prepared for analysis.

This included:

- Reviewing column structures and data types.
- Checking data completeness.
- Examining duplicate records.
- Reviewing categorical consistency.
- Checking relevant date and numeric fields.
- Establishing validation checks for analytical outputs.

### 7.3 Excel Analysis

Excel was used for initial calculations and exploratory analysis.

The analysis included:

- Overall performance metrics.
- Time-based performance.
- Regional performance.
- Product performance.
- Customer and segment analysis.
- Discount analysis.
- Returns analysis.
- Cross-dimensional analysis.

Excel also provided an initial reference for validating results generated in SQL and Power BI.

### 7.4 SQL Analysis

MySQL was used to perform structured analysis on the prepared datasets.

The primary transaction table was orders_final, supported by the returns and people tables.

SQL analysis included:

- Data profiling and quality checks.
- Aggregation and grouping.
- Sales and profitability calculations.
- Regional and product analysis.
- Time-based analysis.
- Discount and returns analysis.
- Cross-dimensional analysis.
- Excel-to-SQL reconciliation.

A key consideration was avoiding duplicated transaction values when joining the Returns dataset.

Returned orders were identified using Order IDs, with distinct order counting used where appropriate.

### 7.5 Power BI Reporting

Power BI was used to create the analytical data model and interactive reporting experience.

The work included:

- Loading and preparing the required datasets.
- Establishing data relationships.
- Creating a date table.
- Developing DAX measures.
- Building report visuals.
- Organising report pages.
- Validating key dashboard calculations.

The primary reporting focus was sales, profit, profitability, regional performance, product performance, and other supported retail dimensions.

### 7.6 Cross-Tool Validation

A major part of the methodology was checking consistency between Excel, SQL, and Power BI.

Important metrics were compared across the tools to identify calculation or modelling discrepancies.

The validation process considered:

- Consistent definitions of KPIs.
- Correct aggregation methods.
- Distinct order counting.
- Correct treatment of returned orders.
- Discount data types and percentage formatting.
- Correct relationship behaviour in the Power BI model.

The purpose was to improve confidence in the analytical outputs rather than relying on a single tool's calculations.

---

## 8. Key Findings and Business Insights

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

---

## 9. Key Performance Indicators

The following KPIs were used to examine retail performance.

| KPI | Definition |
|---|---|
| Total Sales | Sum of sales generated by the transactions |
| Total Profit | Sum of profit recorded across the transactions |
| Total Quantity | Total quantity of products sold |
| Total Orders | Count of distinct Order IDs |
| Profit Margin | Total Profit divided by Total Sales |
| Returned Orders | Count of distinct Order IDs identified as returned |
| Sales by Region | Sales aggregated by geographical region |
| Profit by Region | Profit aggregated by geographical region |
| Sales by Category | Sales aggregated by product category |
| Profit by Category | Profit aggregated by product category |
| Sales Trend | Sales examined over time |
| Profit Trend | Profit examined over time |
| Average Discount | Average discount across the relevant transaction records |

### 9.1 Important Calculation Rules

**Profit Margin**

Profit Margin = Total Profit / Total Sales

The margin should be calculated from aggregated profit and sales values, not by summing individual row-level percentages.

**Total Orders**

Total Orders = Distinct Count of Order IDs

The number of transaction rows should not be treated as the number of orders.

**Returned Orders**

Returned Orders = Distinct Count of Order IDs identified in the Returns dataset.

Returns analysis must account for the possibility of duplicated order-line records when joining datasets.

**Average Discount**

Discount values are stored as decimal values. They should be formatted as percentages when presented as percentage measures.

---

## 10. Data Quality and Analytical Considerations

Data quality and interpretation were considered throughout the project.

Important considerations include:

1. **Order-level counting:** Transaction rows and orders represent different levels of data.
2. **Returns joins:** Joining returned Order IDs to multiple order lines can duplicate records if the join is not handled carefully.
3. **Profit margin:** Overall margin must be calculated using total profit divided by total sales.
4. **Discount calculations:** Discount values must be interpreted using their underlying decimal representation.
5. **Product identifiers:** Some product IDs map to more than one product name in the supplied dataset. Product-level analysis must account for this anomaly.
6. **Customer identifiers:** Customer-ID anomalies limit the reliability of certain customer-level calculations.
7. **Dataset limitations:** Findings must not be extended beyond what the available data supports.

In particular, customer lifetime value, customer return rate, and unique-person calculations should not be presented as reliable outputs without resolving the underlying identifier limitations.

---

## 11. Project Deliverables

The project contains analytical work across three main platforms.

| Area | Deliverable |
|---|---|
| Excel | Data profiling, validation, calculations, and analytical workbooks |
| MySQL | SQL setup, data-quality checks, analytical queries, and reconciliation |
| Power BI | Data model, DAX measures, and interactive report |
| Documentation | Project methodology, scope, KPI definitions, and limitations |

The public portfolio will contain selected and relevant deliverables rather than every internal working file.

Supporting scripts, temporary files, duplicate versions, and internal working documents will not automatically be published.

---

## 12. Recommendations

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

---

## 13. Project Status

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

### Conclusion

The Retail Sales & Profitability Analysis project demonstrates an end-to-end analytical approach to understanding business performance using Microsoft Excel, MySQL, and Microsoft Power BI.

The project progresses from understanding the business problem and examining the dataset to validating data quality, analysing performance, developing KPIs, building an interactive dashboard, interpreting findings, and proposing business recommendations.

The analysis highlights why business performance should be evaluated through multiple measures rather than sales alone. Profitability, regional differences, product-level performance, annual trends, and returns all contribute to a more complete understanding of the business.

The project also demonstrates the importance of data quality, appropriate KPI definitions, consistent calculations, and cross-tool validation when producing reliable analytical outputs.

Overall, this project showcases practical skills in business understanding, data analysis, SQL querying, data modelling, dashboard development, analytical interpretation, and business recommendation development.

**Project completion:** The defined analysis, reporting, documentation, and portfolio deliverables are complete. Recommendations are proposed based on the available evidence and are not presented as implemented business solutions.

**Dataset disclaimer:** This project uses the Tableau Sample Superstore dataset for educational and portfolio purposes. It does not represent actual company data or a live business engagement.
