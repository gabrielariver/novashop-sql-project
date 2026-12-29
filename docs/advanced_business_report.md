# NovaShop — Advanced Business Report

## Overview

This report demonstrates the use of advanced MySQL
queries to support business intelligence, inventory
management, and customer segmentation.

## Business Analysis

### 1. Comparative Price Analysis

Identifies active products priced above the average
price of their respective categories.

Business value:
- Supports pricing strategies.
- Identifies premium products.
- Facilitates category-level price comparisons.

### 2. Customer Segmentation

Identifies active customers who have completed at least
one order and have never cancelled an order.

Business value:
- Supports customer retention strategies.
- Identifies customers with a positive order history.
- Facilitates targeted marketing campaigns.

### 3. Inventory Analysis

Calculates inventory indicators by product category:

- Number of active products.
- Available units.
- Average product price.
- Total inventory value at selling prices.

Business value:
- Supports inventory planning.
- Identifies categories with high inventory value.
- Helps prioritize inventory management.

### 4. Commercial Catalog Management

Implements a reusable SQL view that classifies
inventory levels into four categories:

| Stock | Classification |
|---|---|
| 0 | Out of stock |
| 1–9 | Critical |
| 10–29 | Moderate |
| 30+ | Optimal |

Business value:
- Identifies products that require replenishment.
- Simplifies inventory monitoring.
- Provides reusable data for future dashboards.

### 5. Customer Activity Analysis

Classifies customers according to their order history:

- Inactive: No registered orders.
- Frequent: Three or more completed orders.
- Occasional: Other customers with registered orders.

Business value:
- Supports customer loyalty strategies.
- Identifies customers without commercial activity.
- Provides indicators for customer engagement.

## Technical Implementation

The report applies the following MySQL concepts:

- Scalar and correlated subqueries.
- EXISTS and NOT EXISTS.
- Common Table Expressions (CTEs).
- SQL Views.
- CASE expressions.
- Conditional aggregation.
- String and date functions.
- NULL handling.
- Relational joins.

## Future Improvements

- Optimize queries using indexes.
- Analyze execution plans with EXPLAIN.
- Integrate reports into a Spring Boot REST API.
- Develop interactive business dashboards.

## Conclusion

Advanced SQL techniques allow NovaShop to transform
relational data into meaningful business information,
supporting operational monitoring and decision-making.