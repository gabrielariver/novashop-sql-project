
# NovaShop — SQL Database Project

![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Development-blue)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange)

## Overview

NovaShop is a relational database project designed to simulate
the core data management operations of an e-commerce business.

The project focuses on solving real-world business requirements
through SQL, including product catalog management, inventory
analysis, customer relationships, and sales reporting.

It is being developed incrementally to strengthen practical
database development and problem-solving skills.

## Technologies

- MySQL
- MySQL Workbench
- SQL
- Git and GitHub
- Visual Studio Code

## Project Objectives

- Design a relational database for an e-commerce business.
- Write efficient and readable SQL queries.
- Implement product filtering and pagination.
- Generate inventory and sales reports.
- Manage relationships between database entities.
- Apply database constraints and normalization principles.
- Explore intermediate SQL techniques and transactions.

## Database Design

The planned database model includes four main entities:

| Table | Description | Status |
|---|---|---|
| products | Product catalog and inventory | Implemented |
| customers | Customer information | Planned |
| orders | Customer orders | Planned |
| order_details | Products associated with each order | Planned |

The SQL implementation uses Spanish table and column names.

## Current Features

- Database initialization.
- Product catalog with sample data.
- Basic data retrieval using SELECT.
- Duplicate removal using DISTINCT.
- Column and table aliases.
- Calculated columns.
- Inventory valuation.
- Price discount calculations.
- Inventory projections.

## Project Structure

```text
novashop-sql-project/
├── README.md
├── .gitignore
├── sql/
│   ├── 01_setup.sql
│   ├── 02_seed_data.sql
│   └── 03_basic_queries.sql
├── docs/
│   └── database_design.md
└── learning_log.md
```

## Getting Started

### Prerequisites

- MySQL Server
- MySQL Workbench or another MySQL client

### Installation

1. Clone this repository.
2. Open MySQL Workbench.
3. Connect to your MySQL server.
4. Execute the scripts in the following order:

   - `sql/01_setup.sql`
   - `sql/02_seed_data.sql`
   - `sql/03_basic_queries.sql`

Run the seed script only once on a newly initialized database.

## Example Query

Calculate the total inventory value for each product:

```sql
SELECT
    nombre AS product,
    precio AS unit_price,
    stock AS available_units,
    precio * stock AS inventory_value
FROM productos;
```

## Development Roadmap

- [x] Database fundamentals and basic queries
- [ ] Filtering, sorting, and pagination
- [ ] Aggregation functions and business reports
- [ ] Table relationships and JOIN operations
- [ ] CRUD operations and database constraints
- [ ] Subqueries, CTEs, and transactions
- [ ] Window functions and advanced reporting

## Project Status

Work in progress.

New SQL scripts and documentation will be added
as the project evolves.

## Author

Gabriela Rivera
