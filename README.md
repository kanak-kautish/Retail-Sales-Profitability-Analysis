# Retail Sales & Profitability Analysis
### Business Performance Intelligence Dashboard

A business-focused retail analytics project exploring sales performance, profitability, regional trends, product performance, discounts, and returns using **Microsoft Excel, MySQL, and Power BI**.

---

## 1. Project Overview

This project analyses the Tableau Sample Superstore dataset to understand retail business performance through structured data analysis and interactive reporting.

The project follows a business-first analytical approach, beginning with business questions and data understanding before moving into data validation, KPI calculations, SQL analysis, and Power BI dashboard development.

It demonstrates how transactional data can be examined and transformed into meaningful business performance information.

## 2. Business Problem

Sales performance alone does not provide a complete picture of retail business health. High sales do not necessarily indicate strong profitability, while discounting, product performance, regional differences, and returns can influence overall results.

The project examines retail performance across multiple business dimensions to identify patterns, understand profitability, and highlight areas that may require further investigation.

### Key Business Questions

- What are the overall sales, profit, and profitability levels?
- How does performance vary across regions?
- Which product categories and sub-categories contribute most to sales and profit?
- Which products or product groups generate negative profit?
- How do sales and profit change over time?
- How do discounts relate to profitability?
- What patterns can be observed in returned orders?
- Which business dimensions deserve further attention?

## 3. Project Objectives

- Understand and profile the available retail dataset.
- Perform data-quality checks and validation.
- Define and calculate relevant business KPIs.
- Analyse sales and profitability across different dimensions.
- Use SQL for structured business analysis and validation.
- Develop a Power BI data model and interactive dashboard.
- Compare key analytical outputs across Excel, SQL, and Power BI.
- Document data-quality considerations and analytical limitations.

## 4. Tools & Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Data inspection, profiling, validation, calculations, and exploratory analysis |
| MySQL | SQL querying, data validation, KPI calculations, and business analysis |
| Microsoft Power BI | Data modelling, DAX measures, interactive dashboards, and reporting |
| SQL | Data retrieval, filtering, aggregation, joins, and analytical queries |
| DAX | Business calculations and measures in Power BI |
| Markdown | Project documentation and GitHub presentation |

## 5. Dataset

**Source:** Tableau Sample Superstore

The dataset contains fictional retail transaction information and includes three main components:

- **Orders:** Sales, profit, quantity, product, customer, discount, and shipping information.
- **Returns:** Information identifying returned orders.
- **People:** Regional personnel information associated with the sample dataset.

The primary Orders dataset is maintained at the order-line level. Therefore, an individual order can contain multiple transaction rows.

The dataset is used for educational and portfolio analysis. It does not represent actual operational data from a real retail organisation.

## 6. Project Workflow

The project follows a structured analytical workflow:

**Business Understanding → Data Profiling → Data Validation → Excel Analysis → SQL Analysis → Power BI Modelling → Dashboard Reporting**

### Excel Analysis

- Data inspection and profiling.
- Data-quality validation.
- Overall sales and profitability calculations.
- Regional and product analysis.
- Customer and segment analysis.
- Discount and returns analysis.
- Time-based and cross-dimensional analysis.

### SQL Analysis

- Database and table understanding.
- Data profiling and quality checks.
- Keys and relationship analysis.
- Core KPI calculations.
- Time and trend analysis.
- Regional and product analysis.
- Discount and profitability analysis.
- Returns and cross-dimensional analysis.
- Excel-to-SQL reconciliation.

### Power BI Development

- Data preparation and modelling.
- Relationship configuration.
- Date table development.
- DAX measure creation.
- Interactive report development.
- Dashboard validation and quality checks.

## 7. Key Performance Indicators

The project examines the following performance indicators:

| KPI | Definition |
|---|---|
| Total Sales | Sum of sales across transactions |
| Total Profit | Sum of recorded profit |
| Total Quantity | Total quantity sold |
| Total Orders | Distinct count of Order IDs |
| Profit Margin | Total Profit / Total Sales |
| Returned Orders | Distinct count of returned Order IDs |
| Regional Sales | Sales aggregated by region |
| Regional Profit | Profit aggregated by region |
| Product Sales | Sales aggregated by product category and sub-category |
| Product Profitability | Profit and margin across product dimensions |
| Sales Trend | Sales performance over time |
| Profit Trend | Profit performance over time |

Profit margin is calculated using aggregated profit divided by aggregated sales rather than summing row-level margin percentages.

## 8. Power BI Dashboard Preview

The Power BI report contains six main report pages and two additional hidden drill-through pages designed to support more detailed analysis.

### Main Report Pages

The six main pages provide an overview of retail performance across key business dimensions:

1. **Executive Overview**
2. **Sales Trends**
3. **Regional Performance**
4. **Product Performance**
5. **Customer & Order Analysis**
6. **Discount & Profitability Analysis**

### Hidden Drill-Through Pages

The report also includes two hidden drill-through pages that provide additional detail when navigating from relevant report visuals:

- **Product Details**
- **Regional Details**

These pages support more focused exploration of product-level and regional performance without adding clutter to the main report navigation.

### Dashboard Screenshots

Selected screenshots of the six main report pages are provided in the `Screenshots` folder. The complete interactive report, including the hidden drill-through pages, is available in the `Power_BI` folder.

To explore the full report and its drill-through functionality, open the `.pbix` file in Microsoft Power BI Desktop.

## 9. Key Analytical Areas

The project covers the following areas:

- **Overall Performance:** Examination of sales, profit, quantity, orders, and profit margin.
- **Time-Based Analysis:** Analysis of sales and profit trends across reporting periods.
- **Regional Performance:** Comparison of sales and profitability across geographical regions.
- **Product Performance:** Analysis of product categories, sub-categories, and profitability.
- **Customer and Segment Analysis:** Examination of available customer and segment dimensions, subject to data-quality limitations.
- **Discount Analysis:** Examination of discount patterns and their relationship with profitability.
- **Returns Analysis:** Examination of returned orders and their relationship with retail transactions.
- **Cross-Dimensional Analysis:** Comparison of performance across combinations of business dimensions.

## 10. Data Quality & Analytical Considerations

Data quality and calculation consistency were considered throughout the project.

Important considerations include:

- Order counts use distinct Order IDs rather than transaction-row counts.
- Returns analysis accounts for potential duplication when returned orders are joined to order-line data.
- Profit margin is calculated from aggregated profit and sales.
- Discount values are stored as decimals and formatted as percentages when presented.
- Some Product IDs map to multiple product names in the supplied dataset.
- Customer identifier anomalies limit the reliability of certain customer-level calculations.

These considerations were taken into account when interpreting the analytical outputs.

## 11. Repository Structure

```text
Retail-Sales-Profitability-Analysis/
│
├── README.md
│
├── Documentation/
│   └── Project_Documentation_and_Methodology.md
│
├── Excel/
│   └── Retail_Sales_Analysis.xlsx
│
├── SQL/
│   ├── 01_Data_Profiling.sql
│   ├── 02_Data_Quality_Validation.sql
│   ├── 03_Keys_and_Relationships.sql
│   ├── 04_Core_KPI_Analysis.sql
│   ├── 05_Time_and_Trend_Analysis.sql
│   ├── 06_Regional_Analysis.sql
│   ├── 07_Product_Analysis.sql
│   ├── 08_Discount_and_Profitability_Analysis.sql
│   ├── 09_Returns_Analysis.sql
│   ├── 10_Cross_Dimensional_Analysis.sql
│   └── 11_Excel_SQL_Reconciliation.sql
│
├── Power_BI/
│   └── Retail_Sales_Profitability_Dashboard.pbix
│
└── Screenshots/
    ├── 01_Executive_Overview_Full_Page.png
    ├── 02_Sales_Trends_Full_Page.png
    ├── 03_Profitability_Discounts_Full_Page.png
    ├── 04_Customer_Order_Analysis_Full_Page.png
    ├── 05_Regional_Performance_Full_Page.png
    ├── 06_customer_analysis_full_page.png 
    ├── Customer_ID_Detail_analysis.png 
    └── Product_detail_analysis.png
```

## 12.Project Status

Status: Completed

The Retail Sales & Profitability Analysis project has been completed within its defined scope as an end-to-end business analysis and reporting portfolio project.

The completed work includes:

Business problem understanding and project scope definition.

Dataset understanding, data profiling, and data quality validation.

Excel-based data analysis and business performance calculations.

SQL-based data exploration, KPI analysis, and cross-dimensional analysis.

Power BI data modelling, DAX calculations, and interactive dashboard development.

Analysis of sales, profit, profitability, regional performance, product performance, discounts, returns, and time trends.

Documentation of key findings and business insights.

Development of evidence-based business recommendations.

Cross-tool validation and preparation of portfolio deliverables.

The project demonstrates the application of analytical and business analysis techniques to a fictional retail dataset. Recommendations are proposed for management consideration and have not been implemented or evaluated against real-world business outcomes.

## 13. How to Explore This Project

- Open the Excel workbook to explore the calculations and analytical worksheets.
- Review the SQL folder to examine the queries used for profiling, validation, and business analysis.
- View the dashboard screenshots for a quick overview of the Power BI report.
- Open the `.pbix` file in Microsoft Power BI Desktop to explore the interactive report.
- Refer to the Documentation folder for the project's methodology, scope, KPI definitions, and limitations.

## 14. Disclaimer

This is an independent educational portfolio project using the Tableau Sample Superstore dataset.

The dataset represents fictional retail transactions and is not actual business data.

The analysis is intended to demonstrate business analysis, data analysis, SQL, and business intelligence reporting skills. Findings should be interpreted only within the scope and limitations of the supplied dataset.

---

**Project Principle: Business First → Technology Second.**