# E-Commerce Sales and Customer Analysis Using SQL

## Project Overview
This project uses MySQL to design a relational e-commerce database and analyze sales, customer spending, product performance, and order cancellations. The sample dataset represents an online store selling programming-themed clothing, accessories, and stationery.

## Objectives
- Design a relational database with primary and foreign keys.
- Calculate total revenue from recorded payments.
- Analyze product-wise revenue and customer spending.
- Identify best-selling products and count cancelled orders.

## Tools and Technologies
- MySQL 8.0
- SQL
- MySQL Workbench (recommended)
- GitHub

## Database Structure

| Table | Description | Records |
|---|---|---:|
| customers | Customer profiles and signup dates | 20 |
| products | Product categories, prices and stock | 20 |
| orders | Order dates and statuses | 20 |
| order_items | Products and quantities per order | 22 |
| payments | Payment amounts, methods and dates | 15 |

## Entity Relationships
```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
    ORDERS ||--o{ PAYMENTS : receives
```

The diagram represents intended relationships; the schema uses foreign keys with cascading deletes, and foreign-key columns are nullable.

## Business Questions
1. What is the total revenue recorded in payments?
2. How much revenue does each product generate from delivered orders?
3. Which customers spend the most?
4. Which products have the highest ordered quantities?
5. How many orders were cancelled?

## Key Findings

| Metric | Result |
|---|---:|
| Total recorded revenue | 21,225 |
| Delivered orders | 15 |
| Cancelled orders | 3 |
| Pending orders | 2 |
| Top spending customer | Simran Kaur (3,198) |
| Highest revenue product | Python Hoodie (3,998) |

Amounts are in dataset currency units (currency is not explicitly specified). Findings are calculated from the supplied sample records, not a live MySQL execution. The original best-selling products query includes all order statuses; filter for delivered orders to measure completed sales.

## SQL Concepts Used
- CREATE TABLE and INSERT INTO
- Primary keys, foreign keys and AUTO_INCREMENT
- UNIQUE and NOT NULL constraints
- ON DELETE CASCADE
- INNER JOIN
- SUM and COUNT
- WHERE, GROUP BY and ORDER BY
- Table aliases and arithmetic expressions

## Repository Structure
```text
ecommerce-sql-analysis/
├── 01_Database_Design.sql
├── 02_Insert_Data.sql
├── 03_Analysis.sql
└── README.md
```

## How to Run
1. Install MySQL Server and open MySQL Workbench.
2. Execute `01_Database_Design.sql` to create a database and a table.
3. Execute `02_Insert_Data.sql` once to populate the tables.
4. Execute `03_Analysis.sql` to get the analysis.

## Author
**Aaditya Prasad**

[GitHub](https://github.com/aaditya-data) | [Portfolio](https://aadityaprasad.me)
