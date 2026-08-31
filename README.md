# Pizza Sales Performance Analysis

Power BI and SQL project analyzing sales performance, order behavior, product mix, and demand patterns across 48,620 transaction lines.

[![Portfolio](https://img.shields.io/badge/Portfolio-View%20case%20study-2563eb?style=flat-square)](https://omarrez2.github.io/projects/pizza-sales-performance/) ![Power BI](https://img.shields.io/badge/Power%20BI-DAX-f2c811?style=flat-square&logo=powerbi&logoColor=111827) ![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-cc2927?style=flat-square&logo=microsoftsqlserver&logoColor=white)

**Full portfolio case study:** [omarrez2.github.io/projects/pizza-sales-performance](https://omarrez2.github.io/projects/pizza-sales-performance/)

## Decision focus

Translate product and time patterns into practical staffing, inventory, promotion, and menu decisions.

## Dashboard preview

![Pizza Sales dashboard](./dashboard-preview.png)

_Example filtered view: Chicken category selected. The headline KPIs below cover the complete dataset._

## Project overview

The project transforms detailed pizza order data into an interactive sales dashboard. It tracks headline KPIs, identifies demand patterns by day and month, compares category and size performance, and ranks the best- and worst-performing products.

## Key KPIs

| Metric | Result |
|---|---:|
| Total revenue | $817,860.05 |
| Total orders | 21,350 |
| Pizzas sold | 49,574 |
| Average order value | $38.31 |
| Average pizzas per order | 2.32 |

## Key findings

- Friday was the busiest day with 3,538 orders.
- Large pizzas generated the most revenue at approximately $375.3K.
- The Classic category led revenue with approximately $220.1K and volume with 14,888 pizzas.
- The Thai Chicken Pizza was the top product by revenue at $43,434.25.
- The Classic Deluxe Pizza led unit sales among the highest-volume products with 2,453 pizzas.

## Recommended actions

- Plan staffing and ingredient availability around Friday demand peaks.
- Feature high-value Large pizzas and top-selling products in bundles while monitoring average order value.
- Review consistently weak products for pricing, placement, or retirement after validating margin.

## Analysis coverage

- Revenue, orders, quantity, average order value, and basket size
- Daily and monthly demand trends
- Revenue share by pizza category and size
- Top and bottom products by revenue
- Top and bottom products by quantity sold

## Technology

- Power BI and DAX
- SQL Server and T-SQL
- Excel / CSV data preparation

## Repository guide

| Path | Purpose |
|---|---|
| `Pizza Sales.pbix` | Interactive Power BI dashboard |
| `Pizza Sales.sql` | KPI, trend, category, size, and product queries |
| `pizza_sales.csv` | Transaction-level source data |
| `pizza_sales_excel_file.xlsx` | Excel version of the dataset |
| `Pizza Sales Images/` | Dashboard icons and visual assets |

## How to explore

1. Open `Pizza Sales.pbix` in Power BI Desktop.
2. Use the dashboard filters to explore performance by category, size, and time period.
3. Run `Pizza Sales.sql` against a SQL Server database containing the `pizza_sales` table to reproduce the KPI calculations.

## Data note

The dataset is published for educational and portfolio analysis. Confirm the original source and redistribution terms before using it commercially.

## Author

[OmarRez2](https://github.com/OmarRez2)
