# E-commerce Sales and Delivery Analysis

An analysis of about 100,000 orders from a Brazilian online store, built with **MySQL** and **Power BI**.

**Main question:** do late deliveries lead to worse customer reviews?

## Key findings

- **6,535 orders arrived late**, about 6.8% of the 96,476 orders with a delivery date.
- **Late orders averaged 2.27 stars**, compared with **4.29 for on-time orders**.
- **Orders that never arrived scored lowest**, at 1.76 stars.
- **São Paulo (SP) placed about 42% of all orders.**
- **Sales grew strongly through 2017** and peaked in November 2017, then levelled off in 2018.

Late delivery is linked to lower reviews. This data shows that the two go together, but it does not prove the cause.

**Suggestion:** warn customers early about delays, and find out which areas have the most late deliveries.

## Dashboard

### Page 1: Sales overview
![Sales overview](screenshots/page1_sales_overview.png)

### Page 2: Delivery and reviews
![Delivery and reviews](screenshots/page2_delivery_reviews.png)

## How I built it

1. **Designed four MySQL tables** (customers, orders, order items and reviews) with primary keys, including two-column keys where one column alone repeats.
2. **Loaded about 310,000 rows** from CSV files, turning blank delivery dates into `NULL`.
3. **Checked every load** by comparing the row counts with the source files.
4. **Answered business questions in SQL** using `JOIN`, `GROUP BY`, `SUM`, `AVG`, `COUNT(DISTINCT)` and `WHERE`.
5. **Connected Power BI to MySQL** and built a two-page dashboard. I checked every dashboard number against my SQL results.

## A mistake I found and fixed

My first count gave **7,827 late orders**. Then I noticed that every promised date has the time 00:00, so a parcel that arrived on the promised day, but in the afternoon, was counted as late.

I changed the query to compare **days only**, using `DATE()` in SQL and `DATEDIFF(..., DAY)` in Power BI. The correct count is **6,535**.

## Files

| File | What it contains |
|---|---|
| `01_create_tables.sql` | The database and four tables |
| `02_load_data.sql` | Loading the CSV files into MySQL |
| `03_analysis.sql` | 12 business questions, each with its result |
| `olist_dashboard.pbix` | The Power BI dashboard |
| `screenshots/` | Pictures of both dashboard pages |

## Data

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), from Kaggle. The data is not included here; download it from Kaggle to run the project. Amounts are in Brazilian reais (R$).

## Tools

MySQL 8.4, MySQL Workbench, Power BI Desktop
