# E-Commerce Snowflake Data Engineering Pipeline

## Project Overview
An end-to-end batch data engineering project that processes synthetic e-commerce data using Python, SQL, Snowflake and Microsoft Excel.

The project demonstrates data cleaning, ETL, cloud data warehousing, data quality validation and business intelligence.

## Technologies Used
- Python (Pandas, NumPy)
- SQL
- Snowflake
- Microsoft Excel
- GitHub

## Project Architecture

Raw CSV Data
    ↓
Python Data Cleaning and Validation
    ↓
Cleaned CSV Data
    ↓
Snowflake RAW Schema
    ↓
SQL Transformation
    ↓
Snowflake MART Schema
    ↓
Excel Analytics Dashboard

## Project Results

| Metric | Result |
|---|---:|
| Orders Processed | 6,000 |
| Rejected Records | 3 |
| Customers | 500 |
| Products | 50 |
| Delivered Orders | 4,833 |
| Cancelled Orders | 617 |
| Returned Orders | 550 |
| Total Revenue | INR 41,040,842 |
| Average Delivered Order Value | INR 8,491.79 |
| Delivery Rate | 80.55% |

## Excel Sales Dashboard

![E-Commerce Sales Dashboard](dashboard.png)

The dashboard visualizes total revenue, total orders, average order value, delivery performance, monthly revenue trends, category-wise sales and city-wise sales.

## Key Features

### Python Data Processing
- Data cleaning using Pandas
- Missing value and invalid record validation
- Separation of accepted and rejected records
- Export of cleaned datasets

### Snowflake Data Warehouse
- Virtual warehouse configuration
- RAW and MART schema creation
- Relational table design
- CSV data ingestion
- Analytical view creation

### Advanced SQL
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Window functions
- RANK, ROW_NUMBER and LAG
- Subqueries and aggregations
- Monthly revenue growth analysis
- Customer spending analysis

### Data Quality
- Duplicate detection
- Null value validation
- Invalid quantity checks
- Referential integrity checks
- Record count reconciliation

### Excel Dashboard
- PivotTables and PivotCharts
- XLOOKUP, VLOOKUP and INDEX-MATCH
- SUMIFS and COUNTIFS
- KPI cards
- Monthly revenue trends
- Category and city-level sales analysis
- Order status visualization

## Repository Structure

    ecommerce-snowflake-data-pipeline/
    ├── data/
    │   ├── raw/
    │   └── clean/
    ├── python/
    │   └── clean_data.py
    ├── sql/
    │   ├── 01_setup.sql
    │   ├── 02_load.sql
    │   ├── 03_transform.sql
    │   ├── 04_analysis.sql
    │   └── 05_quality.sql
    ├── ecommerce-sales_dashboard.xlsx
    ├── requirements.txt
    ├── .gitignore
    └── README.md

## How to Run

1. Clone or download this repository.
2. Install Python dependencies:

       python -m pip install -r requirements.txt

3. Execute the Python data cleaning script:

       python python/clean_data.py

4. Configure a Snowflake warehouse and database.
5. Create tables and load the cleaned CSV datasets.
6. Execute the transformation and analytical SQL queries.
7. Export the analytical dataset to Excel.
8. Open the Excel dashboard to explore business insights.

## Learning Outcomes

- Practical understanding of batch ETL pipelines
- Cloud data warehouse implementation
- Advanced SQL and analytical queries
- Data quality and validation techniques
- Business intelligence and dashboard development

## Dataset

This project uses synthetic e-commerce data for educational and portfolio purposes.

## Author

Sri Rajeshwari Kanukanti

Aspiring Data Engineer | SQL | Python | Snowflake | Excel
