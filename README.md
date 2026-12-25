# SWYNEX – Design Schema (Order Database Simulation)

A small relational database project for a simulated online order workflow.

## Scope
This implementation models customers, products, orders, and order items. It uses standard SQL with SQLite-compatible syntax so it can be run locally without a database server.

> **Important:** The SWYNEX task screen mentions supplied Dataset Guide, Mock Input, Practice Data, and Validation File. Those source files were not provided when this project was created. The sample records and validation checks below are illustrative; replace/extend them to match the official supplied files before submitting.

## Files
- `schema.sql` – tables, keys, constraints, and indexes
- `insert_data.sql` – illustrative sample data
- `queries.sql` – demonstration/report queries
- `validation.sql` – integrity and business-rule checks
- `assumptions.md` – design decisions and limitations
- `data/sample_orders.json` – sample mock input
- `data/practice_data.csv` – sample practice data

## Run with SQLite
1. Install DB Browser for SQLite or SQLite on your computer.
2. Create/open a database named `orders.db`.
3. Run `schema.sql`.
4. Run `insert_data.sql`.
5. Run statements from `queries.sql`.
6. Run `validation.sql`; expected checks are documented in comments.

## Entity relationship
`customers 1 ── many orders 1 ── many order_items many ── 1 products`

Each order item stores the product quantity and unit price at the time of purchase, preserving historical order totals if the current product price changes.
