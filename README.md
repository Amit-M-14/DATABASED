# Databased

A progression of SQL practice scripts moving from basic single-table CRUD and constraints to relational schema design, joins, subqueries, views, indexing, transactions, and stored procedures.

## Repository Structure

```text
Databased/
├── .vscode/
│   └── settings.json        # SQLTools connection config (SQLite -> Proj_1/proj_1.db)
├── Proj_1/
│   ├── proj_1.sql           # Library CRUD & constraints
│   └── proj_1.db            # Local database file (not documented here)
├── Proj_2/
│   ├── Company.sql          # Employee aggregations & GROUP BY
│   └── comapany.db          # Local database file (not documented here)
├── Proj_3/
│   └── LIbrary.sql          # Bookstore filtering, HAVING, ORDER BY & LIMIT
└── Proj_4/
    └── ecombusiness.sql     # E-commerce relational DB, analytics & stored procedures
```

## SQL Dialect & Environment

- All `.sql` files are written in **MySQL** syntax (using features such as `CREATE DATABASE`, `USE`, `AUTO_INCREMENT`, `VALUE`, `CREATE OR REPLACE VIEW`, `EXPLAIN`, `LAST_INSERT_ID()`, `CURDATE()`, `DELIMITER //`, and stored procedures).
- [settings.json](.vscode/settings.json) configures the VS Code **SQLTools** extension with a **SQLite** driver pointing to `Proj_1/proj_1.db`. Running the scripts as written requires MySQL (or minor syntax adjustments for SQLite).

## Projects Overview

### 1. Library Basics — [Proj_1/proj_1.sql](Proj_1/proj_1.sql)

Creates the `library` database with a single `books` table.

- **Schema:** `books` (`book_id` PK, `title` NOT NULL, `author_name`, `price` `CHECK (price > 0)`, `stock` `CHECK (stock >= 0)`)
- **Concepts covered:**
  - DDL with `PRIMARY KEY`, `NOT NULL`, and `CHECK` constraints
  - Inserting records (`INSERT INTO ... VALUE`)
  - Filtered reads (`SELECT ... WHERE`)
  - Conditional updates (`UPDATE ... SET ... WHERE`)
  - Row counting (`SELECT COUNT(*) ... WHERE`)

### 2. Company Aggregations — [Proj_2/Company.sql](Proj_2/Company.sql)

Creates the `company` database with an `employees` table to practice grouping and summary statistics.

- **Schema:** `employees` (`emp_id` PK NOT NULL, `emp_name` NOT NULL, `department` NOT NULL, `salary` `CHECK (salary > 0)`, `city`)
- **Concepts covered:**
  - Aggregate functions: `SUM`, `COUNT`, `MIN`, `MAX`, `AVG`
  - Single-column grouping (`GROUP BY department`, `GROUP BY city`)
  - Multi-column grouping (`GROUP BY department, city`)
  - Column aliasing (`AS`) and combined summary queries

### 3. Bookstore Analytics — [Proj_3/LIbrary.sql](Proj_3/LIbrary.sql)

Creates the `book_store` database with a `books` table (note: the filename is `LIbrary.sql`, while the database name is `book_store`).

- **Schema:** `books` (`id` PK NOT NULL, `title` NOT NULL, `author`, `category`, `price` `CHECK (price > 0)`, `stock` `CHECK (stock > 0)`, `rating` `DECIMAL(2,1)`)
- **Concepts covered:**
  - Filtering rows with `WHERE`
  - Grouped aggregates (`COUNT`, `AVG`, `MAX`, `MIN`, `SUM`)
  - Filtering groups with `HAVING`
  - Combining `WHERE` + `GROUP BY` + `HAVING`
  - Sorting (`ORDER BY ASC/DESC`) and top-N queries (`LIMIT`)

### 4. E-Commerce Database — [Proj_4/ecombusiness.sql](Proj_4/ecombusiness.sql)

Builds a normalized 6-table `E_COM` database and walks through end-to-end querying and programmability.

#### Schema

```mermaid
erDiagram
    CUSTOMER ||--o{ ORDERS : places
    CATEGORIES ||--o{ PRODUCT : classifies
    ORDERS ||--o{ ORDER_ITEM : contains
    PRODUCT ||--o{ ORDER_ITEM : listed_in
    ORDERS ||--o{ PAYMENT : "paid_by (no FK constraint)"

    CUSTOMER {
        INT C_ID PK
        VARCHAR NAME
        VARCHAR EMAIL UK
        VARCHAR PHONE UK
        VARCHAR CITY
        DATE CREATED_AT
    }
    CATEGORIES {
        INT CAT_ID PK
        VARCHAR CAT_NAME
    }
    PRODUCT {
        INT P_ID PK
        VARCHAR P_NAME
        INT PRICE
        INT CAT_ID FK
        INT STOCK
        VARCHAR SUPPLIER
    }
    ORDERS {
        INT O_ID PK
        INT C_ID FK
        DATE ORDER_DATE
        VARCHAR STATUS
    }
    ORDER_ITEM {
        INT ORDER_ITEM_ID PK
        INT O_ID FK
        INT P_ID FK
        INT QUANTITY
        INT PRICE
    }
    PAYMENT {
        INT PAY_ID PK
        INT O_ID
        VARCHAR PAY_METHOD
        INT AMOUNT
        DATE PAY_DATE
        VARCHAR STATUS
    }
```

#### Sections Covered

- **Filtering & Pattern Matching:** `WHERE`, `BETWEEN`, `DISTINCT`, `ORDER BY`, `LIMIT`, and `LIKE` wildcard filters.
- **Aggregations:** `COUNT`, `AVG`, `MAX`, `MIN`, `SUM`, `ROUND`, `GROUP BY`, and `HAVING`.
- **Joins:** Multi-table `JOIN` queries connecting `CUSTOMER`, `ORDERS`, `ORDER_ITEM`, `PRODUCT`, `CATEGORIES`, and `PAYMENT`, including computed revenue/billing totals (`QUANTITY * PRICE`).
- **Subqueries:**
  - Scalar subqueries (`MIN`, `MAX`, `AVG`)
  - Anti-joins using `NOT IN` (customers without orders, unsold products)
  - Nested/derived-table subqueries (above-average spenders, top category by product count, 2nd and 3rd highest-priced products, buyers of a specific product)
- **Views (`CREATE OR REPLACE VIEW`):**
  - `CUSTOMERORDERS` — customer, order, and product line-item details
  - `PRODUCTSALES` — total quantity sold and revenue per product (`LEFT JOIN`)
  - `REVENUEREPORT` — per-order revenue ordered by date descending
  - `TOPCUSTOMERS` — total orders and spending per customer, ordered descending
  - `PENDINGORDERS` — orders currently in `Pending` status
- **Indexes & Query Plans (`CREATE INDEX`, `EXPLAIN`):**
  - `IDX_EMAIL` on `CUSTOMER(EMAIL)`
  - `IDX_CITY` on `CUSTOMER(CITY)` (after `ALTER TABLE CUSTOMER MODIFY CITY VARCHAR(100)`)
  - `IDX_P_NAME` on `PRODUCT(P_NAME)`
  - `IDX_O_DATE` on `ORDERS(ORDER_DATE)`
- **Transactions (`START TRANSACTION` / `COMMIT`):**
  - Order creation flow using `@O_ID = LAST_INSERT_ID()`, inserting order items, decrementing product stock, and logging payment
  - Order cancellation flow creating a cancelled order record, deleting items, restoring stock, and logging a cancelled payment
- **Stored Procedures (`DELIMITER //`):**
  - `ADDCUSTOMER(P_NAME, P_EMAIL, P_PHONE, P_CITY, P_CREATED_AT)` — inserts a customer (later removed via `DROP PROCEDURE ADDCUSTOMER`)
  - `ADDPRODUCT(P_NAME, P_CATEGORY_ID, P_STOCK, P_PRICE, P_SUPPLIER)` — inserts a product
  - `PLACEORDER(O_CUSTOMER_ID, O_PRODUCT_ID, O_QUANTITY, O_STATUS, O_PAYMENT_METHOD)` — transactional order creation, price lookup, stock decrement, and payment insertion
  - `CANCELORDER(O_ORDER_ID)` — transactional order cancellation, stock restoration, and payment refund update
  - `UPDATEPRICE(P_PRODUCT_ID, P_PRICE)` — updates a product's price
  - `INCREASESTOCK(P_PRODUCT_ID, P_STOCK)` — increments a product's stock
  - `SEARCHCUSTOMER(P_CUSTOMER_ID)` — fetches a customer by ID
  - `SEARCHPRODUCT(P_PRODUCT_ID)` — fetches a product by ID

## How to Run

Each script starts with `CREATE DATABASE` and `USE`, creates its tables, seeds sample rows, and executes queries/objects sequentially:

```sql
SOURCE Proj_1/proj_1.sql;
SOURCE Proj_2/Company.sql;
SOURCE Proj_3/LIbrary.sql;
SOURCE Proj_4/ecombusiness.sql;
```

## Notes on Existing SQL Quirks

A few minor issues exist in the current scripts if executed strictly in MySQL:

- **SQLite vs. MySQL:** `.vscode/settings.json` points to SQLite, while all `.sql` files use MySQL syntax.
- **`Proj_4/ecombusiness.sql`:**
  - `PAYMENT.O_ID` does not declare a `FOREIGN KEY` constraint referencing `ORDERS(O_ID)`.
  - The city-orders join matches `C.C_ID = O.O_ID` instead of `C.C_ID = O.C_ID`.
  - The top-category subquery selects `CAT_ID` from a derived table that only selects `COUNT(*) AS NPRODUCTS`.
  - The `EXPLAIN` after `IDX_CITY` filters `WHERE EMAIL = "Hyderabad"` instead of `WHERE CITY = "Hyderabad"`.
  - `REVENUEREPORT` and `PENDINGORDERS` (and some `GROUP BY O.O_ID` queries) omit non-aggregated columns from `GROUP BY`, which requires `ONLY_FULL_GROUP_BY` to be disabled in MySQL.
  - The manual place-order transaction inserts `AMOUNT = 65000` for `QUANTITY = 2` at unit price `65000`.
  - The manual cancel-order transaction deletes from `ORDER_ITEM` using the newly inserted `LAST_INSERT_ID()` before adjusting stock.
  - `ADDPRODUCT` declares `P_CATEGORY_ID` as `VARCHAR(50)` while `PRODUCT.CAT_ID` is `INT`, and `ADDCUSTOMER` declares `P_PHONE` as `VARCHAR(50)` while `CUSTOMER.PHONE` is `VARCHAR(10)`.
  - `CANCELORDER` uses scalar subqueries on `ORDER_ITEM` filtered by `O_ID`, which only works when an order has a single line item.
  - `ADDCUSTOMER` is dropped via `DROP PROCEDURE ADDCUSTOMER` after being called.
