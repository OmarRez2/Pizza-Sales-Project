# Pizza sales performance

<p>
  <picture>
    <source media="(max-width: 1011px)" srcset="assets/finding-phone.svg">
    <img src="assets/finding.svg" width="100%" alt="Pizza Sales: the single busiest hour is Thursday at 1 pm, with 438 orders. The heatmap shows orders by weekday and hour in 2015: lunch is busiest Monday to Friday, evenings on Friday and Saturday.">
  </picture>
</p>

The chart covers 21,350 orders in 2015. Friday has the most of them: 3,538.

[Case study](https://omarrez2.github.io/projects/pizza-sales-performance/) · [Power BI report](Pizza%20Sales.pbix) · [SQL queries](Pizza%20Sales.sql)

![Best and Worst Sellers page of the Pizza Sales report, filtered to the Chicken category: five KPI cards and bar charts of the top and bottom five pizzas by revenue, quantity and orders.](dashboard-preview.png)

_The Chicken category is selected here, so the cards cover chicken pizzas only and the charts rank only that category. The text panel on the left still names pizzas from the whole menu._

## The question

What sells, when does demand peak, and which pizzas underperform? The data is one year (2015) of order lines.

## Headline figures

| Measure | Result |
|---|---:|
| Revenue | $817,860.05 |
| Orders | 21,350 |
| Pizzas sold | 49,574 |
| Average order value | $38.31 |
| Average pizzas per order | 2.32 |

## What I found

- **When orders arrive:** Friday leads the week with 3,538 orders, including 1,849 from 5 pm. Planning by day alone would miss the Thursday lunch peak.
- **Size:** Large pizzas bring in $375.3K, 46% of revenue.
- **Category:** Classic leads on revenue ($220.1K) and on quantity (14,888 pizzas).
- **Best sellers:** Thai Chicken earns the most ($43,434.25). Classic Deluxe sells the most (2,453).
- **Weakest seller:** Brie Carre is last on revenue ($11,588.50) and on quantity (490).

My advice from this: plan staff and ingredients by day and hour together, and check margin before dropping a weak pizza. These are suggestions and have not been tested.

## What I built

A Power BI report with two pages and a set of T-SQL queries.

- **Home:** headline figures, orders by weekday and by month, revenue share by category and size, and pizzas sold by category.
- **Best / Worst Sellers:** top and bottom five pizzas by revenue, quantity and number of orders.

Both pages filter by category and date.

The SQL file answers one question per query: the headline figures, orders by weekday and month, category and size shares, and the top and bottom five by revenue and by quantity. It does not rank pizzas by number of orders or break orders down by hour.

## How the numbers were checked

- The SQL queries were run in SQL Server. Headline figures, weekday and month counts, shares and rankings match a separate pandas calculation on `pizza_sales.csv`.
- Orders are counted by distinct order ID, so an order with several lines counts once.
- The hour-by-weekday figures were computed from the CSV with pandas. Neither the report nor the SQL file shows them.

## What the data cannot show

- There are no costs, so it cannot show profit.
- One year cannot separate a seasonal pattern from a one-off.
- This is a public dataset. I have not confirmed its original source.

## How to run it

1. Open `Pizza Sales.pbix` in Power BI Desktop.
2. For the SQL, load `pizza_sales.csv` into a table named `pizza_sales` in a SQL Server database named `Pizza DB`. The CSV writes dates as day-month-year, so import `order_date` as a date in that order.
3. Run `Pizza Sales.sql`.

## Files

| File | What it is |
|---|---|
| [Pizza Sales.pbix](Pizza%20Sales.pbix) | The Power BI report |
| [Pizza Sales.sql](Pizza%20Sales.sql) | KPI, trend, share and ranking queries |
| [pizza_sales.csv](pizza_sales.csv) | Order-line source data |
| [pizza_sales_excel_file.xlsx](pizza_sales_excel_file.xlsx) | Excel copy of the data |
| [Pizza Sales Images](Pizza%20Sales%20Images/) | Icons used in the report |
| [dashboard-preview.png](dashboard-preview.png) | Screenshot of the Best / Worst Sellers page |

Check the dataset's original source and terms before using it commercially.

Built by [Omar Rezk](https://omarrez2.github.io) · [LinkedIn](https://www.linkedin.com/in/omar-rezk-70868b211/) · [More projects](https://omarrez2.github.io/projects/)
