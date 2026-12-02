# E-commerce Snowflake Data Pipeline

Portfolio project using synthetic Indian e-commerce data (not real company data). One row per order, 6,003 raw order rows including three intentionally invalid/duplicate records; 6,000 accepted. Revenue means delivered order value, not profit; returns are excluded. No cost data is available.

## Run locally
1. Install Python and VS Code. Open this folder in VS Code. Run `python -m pip install -r requirements.txt` then `python python/clean_data.py`. Expect 6000 accepted and 3 rejected.
2. Create a Snowflake trial account, choose a small warehouse with auto-suspend, and open a SQL worksheet. Run `sql/01_setup.sql` using a role permitted to create databases. Select an active warehouse.
3. In Snowsight load the three cleaned CSVs into their matching RAW tables (skip header, map columns in order). Do not load rejected_orders.csv. Alternatively upload to CSV_STAGE and run 02_load.sql. Choose only one method; avoid reloading the same data.
4. Run 03_transform.sql, 05_quality.sql, then 04_analysis.sql. Expect 6000 rows in raw and mart, no duplicate IDs or orphan rows. Snowflake standard table key constraints are informational, so the quality queries matter.
5. Export the last query in 04_analysis.sql as CSV. Open excel/sales_dashboard.xlsx. It contains the expected synthetic sales data and formula-driven dashboard; replace Sales columns A:I with the exported data (keep revenue formulas in J). Recalculate. Create a PivotTable from Sales A1:J6001: rows Category, columns Status, values Sum of Revenue; insert a PivotChart. Add a monthly pivot using Date grouped by month. Practice XLOOKUP or INDEX/MATCH using product IDs and products.csv; add conditional formatting and data validation. Save screenshots of actual Snowflake results and Excel dashboard.
6. Create a public GitHub repository named ecommerce-snowflake-data-pipeline. Upload this folder's contents (not the ZIP itself). Never upload credentials. Add screenshots and actual findings to this README. Stop/suspend your warehouse when finished.

## Status
Python cleaning and synthetic data are included. Snowflake execution and Excel PivotTables/lookup exercises must be completed by the learner. Workbook is a starter dashboard; no claim of live Snowflake execution is made. No profit KPI because costs are unavailable.

## Resume (after completion)
Built an end-to-end e-commerce ETL pipeline using Python, Pandas, Snowflake SQL and Excel, processing 6,003 synthetic order records with duplicate and referential-integrity checks. Developed SQL analytics using joins, CTEs and window functions, and an Excel KPI dashboard for revenue and returns.
