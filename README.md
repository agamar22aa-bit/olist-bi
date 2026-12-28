# Olist BI: sales, delivery and customer analytics

A data warehouse and Power BI dashboard for Olist, a Brazilian online marketplace, based on about 99,000 real orders from a public dataset.

![Business overview page](screenshots/1_overview.jpg)

*The dashboard is in Hebrew.*

## The business questions

1. How much do late deliveries hurt customer satisfaction, and where do delays start?
2. Which regions are under-served relative to their population?
3. When does the shipping fee become a barrier to buying?
4. Which sellers damage the customer experience?
5. What happens at seasonal peaks such as Black Friday?
6. Why do so few customers come back?

## What we found

| Finding | Recommendation |
|---|---|
| Late orders score **2.3 out of 5** on average, against **4.3** for on-time orders | Focus on the shipping stage, and set the promised date by region |
| Shipping costs **47% of the price** on items under 50 reais, and 5% on items above 500 reais | Offer cheaper shipping above a minimum basket |
| Bahia has 14.8 million residents but about half the national order rate per resident | Pilot regional distribution there |
| Black Friday week raised daily orders by **173%**, and about 12% of November 2017 orders arrived late | Agree carrier capacity 4–6 weeks ahead |
| Only **3.1%** of customers ordered more than once | Test a second-purchase coupon in a controlled experiment |

These are patterns in the data. They do not prove cause: for example, low order rates in the north appear together with slow delivery, but also with lower income.

## How it is built

- **Warehouse (SQL Server):** 12 staging tables feed 6 fact and 9 dimension tables, in a multiple star schema. It keeps history for customer addresses (SCD Type 2) and seller tiers (SCD Type 3).
- **Extra sources:** population and income by state (IBGE) and a calendar of Brazilian holidays.
- **Model (Power BI):** 92 DAX measures. Each measure is calculated in the fact table that matches its level of detail, so orders with several items or payments are not counted twice.
- **Dashboard:** an overview page and one page per business question, with a drill-through page for a single seller.
- **Checks:** the main figures in the model were compared with an independent first analysis of the source data, and they matched.

## Dashboard pages

| Late deliveries | Regional potential |
|---|---|
| ![Late deliveries](screenshots/2_delivery.jpg) | ![Regional potential](screenshots/3_geography_map.jpg) |
| **Shipping cost** | **Seller performance** |
| ![Shipping cost](screenshots/4_freight.jpg) | ![Seller performance](screenshots/5_sellers.jpg) |
| **Seasonality** | **Returning customers** |
| ![Seasonality](screenshots/6_seasonality.jpg) | ![Returning customers](screenshots/7_repeat_customers.jpg) |

## Files

- [`sql/create_dw_tables.sql`](sql/create_dw_tables.sql): all 27 tables with their keys
- [`dax/measures.tmdl`](dax/measures.tmdl): all 92 measures
- [`screenshots/`](screenshots): the dashboard pages

The Power BI file is not included because of its size (109 MB).

## Credits

Final project in a Business Intelligence course, by a team of four. I was the main contributor to the warehouse, the model and the dashboard.
Data: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).
