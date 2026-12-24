# E-commerce Product Analytics

## Project Overview

I built this project to understand customer shopping behavior,
product performance and marketing channel results using Python,
PostgreSQL and Power BI.

The project covers the complete analytics workflow from data
cleaning to interactive reporting.

## Dataset

- 40,000 customer activity events
- 25 attributes
- 3,456 unique users
- 4,096 purchase events
- Analysis period: January–June 2025
- Data type: Synthetic practice dataset

## Tools Used

- Python
- Pandas
- Matplotlib
- PostgreSQL
- Power BI
- VS Code

## Project Workflow

### 1. Data Cleaning
- Checked missing values and duplicate records.
- Converted date and numeric columns.
- Preserved blank order IDs for non-purchase events.

### 2. Python Analysis
- Calculated revenue, profit and orders.
- Compared product categories and regions.
- Created visualizations for exploratory analysis.

### 3. SQL Analysis
- Business KPI analysis
- Product performance
- Customer conversion funnel
- Monthly cohort retention
- A/B conversion comparison
- Traffic source analysis

### 4. Power BI Dashboards

#### Dashboard 1 — Sales & Product Performance
- Total Revenue
- Total Profit
- Total Orders
- Total Users
- Monthly Revenue Trend
- Revenue by Category
- Top Products

#### Dashboard 2 — Customer Funnel & Retention
- Total Sessions
- Cart Sessions
- Purchase Sessions
- Session Conversion
- Customer Conversion Funnel
- Monthly Cohort Retention

#### Dashboard 3 — A/B Testing & Traffic Analysis
- Control Conversion
- Treatment Conversion
- Conversion Lift
- Revenue by Traffic Source

## Key Findings

- Electronics generated the highest category revenue.
- The dataset recorded approximately 20.8% session conversion.
- Customers in the Treatment group showed a higher observed
  purchase conversion rate than the Control group.

The A/B results are based on simulated data. Statistical
significance has not been established.

## Folder Structure

Ecommerce_Product_Analytics/
- data/
- python_analysis/
- SQL_Queries/
- power_bi/
- visualizations/
- README.md

## Author

Shreyanshi Chavan

GitHub: https://github.com/shreyanshichavan

Email: shreyanshichavan27@gmail.com


## Dashboard Gallery

### 1. Sales & Product Performance
![Sales Dashboard](power_bi/01_sales_overview.png)

### 2. Customer Funnel & Retention
![Retention Dashboard](power_bi/02_customer_retention.png)

### 3. A/B Testing & Traffic Analysis
![A/B Dashboard](power_bi/03_ab_traffic.png)