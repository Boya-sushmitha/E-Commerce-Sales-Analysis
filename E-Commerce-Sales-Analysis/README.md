# E-Commerce Sales Analysis Using MySQL

Analysis of an e-commerce database (customers, products, orders, payments) using MySQL 8.0:
joins, subqueries, CASE, CTEs, window functions, views, stored procedures, triggers, indexing,
business analysis and data-quality checks.

**Tools:** MySQL 8.0, MySQL Workbench, SQL, GitHub

## Database (`ecommerce_db`)
| Table | Purpose |
|---|---|
| Customers | Customer details |
| Products | Product information |
| Orders | Customer orders |
| Order_Items | Products purchased in each order |
| Payments | Payment transactions |
| Product_Price_Audit | Log of product price changes (filled by a trigger) |

## How to run
1. Open MySQL Workbench.
2. Open `Database/00_Setup_All.sql` and run it (lightning bolt). This creates the database, tables and data.
   (Or run `01_...`, `02_...`, `03_...` one by one.)
3. Open any file in `SQL_Queries/` and run it. Files are numbered in learning order.

Command line alternative:
```bash
mysql -u root -p < Database/00_Setup_All.sql
mysql -u root -p < SQL_Queries/14_Business_Analysis.sql
```

## Project structure
```
Database/        00_Setup_All.sql, 01_Create_Database, 02_Create_Tables, 03_Insert_Data
SQL_Queries/     01 Basic, 02 Aggregates, 03 Group By/Having, 04 Joins, 05 Subqueries,
                 06 CASE, 07 String/Date, 08 CTEs, 09 Window Functions, 10 Views,
                 11 Stored Procedures, 12 Triggers, 13 Indexing, 14 Business Analysis,
                 15 Data Cleaning
Screenshots/     add your result screenshots here
```

## Key business rule
Revenue counts only payments with `payment_status = 'Paid'`. Pending and failed payments are excluded.

## Key findings (sample data)
- Total revenue from paid orders: **Rs 2,16,900**
- Highest-revenue month: **October 2025** (Rs 1,74,100)
- Highest-revenue category: **Electronics**
- Top customers: Rahul, Priya, Arjun
- Most used payment method: **UPI** (by transactions); **Card** earns the most revenue
- Data-quality finding: order 10's payment (26,500) does not match its items total (56,500)

## Skills demonstrated
Joins | Subqueries | CASE | CTEs | Window Functions (RANK, LAG, LEAD, running total) |
Views | Stored Procedures | Triggers | Indexing and EXPLAIN | Data validation
