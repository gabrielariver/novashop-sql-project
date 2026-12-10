# NovaShop — Business Reports

## Inventory Analytics

| Report | Business purpose |
|---|---|
| NS-301 | Monitor overall inventory KPIs. |
| NS-302 | Analyze inventory by category. |
| NS-303 | Identify high-value inventory categories. |
| NS-304 | Analyze pricing and stock distribution. |
| NS-305 | Support stock planning and data quality monitoring. |

## Expected inventory KPIs

| KPI | Value |
|---|---:|
| Products | 8 |
| Categories | 3 |
| Available units | 173 |
| Inventory value | $21,645.00 |
| Average product price | $203.13 |

## Relational Business Reports

| Report | Business purpose | Expected result |
|---|---|---|
| NS-401 | Retrieve non-canceled order history. | 5 orders |
| NS-402 | Measure customer engagement. | 5 customers, 6 orders, 3 completed |
| NS-403 | Retrieve completed order details and billing subtotals. | 6 lines, 7 units, $1,470 |
| NS-404 | Analyze completed sales by category above $100. | Computación: 3 units, $1,390 |
| NS-405 | Identify customers and products without orders. | Valeria Mora; Webcam |

## Technical implementation

Aggregate functions, grouping, row and group filters, numeric rounding, multi-table joins, conditional aggregation, anti-joins and UNION ALL.

## Validation and future integration

Expected results are calculated from the sample data. Verify them in MySQL Workbench. These reports are intended to support a future administrative dashboard. Completed order amounts are not profit or verified cash receipts.
