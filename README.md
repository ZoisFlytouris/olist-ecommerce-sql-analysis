# olist-ecommerce-sql-analysis

## Overview

I explored the Olist dataset with SQL, exported the results to CSV, and charted some of the key results in Python using pandas and matplotlib.

## Data

The data is sourced from Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce/data, there is approx. 100,000 orders from 2016 to 2018 across nine linked (orders, order items, customers, payments, reviews, products, sellers and more).

Note: Product names are anonymised and there's no cost data, so figures are sales value, not profit.

## Key Findings

- Sales grew through 2017 and peaked at November of that year, at about $1,000,000 in delivered item sales. This is most likely attributed to black Friday sales.
- Revenue is seen to be concentrated to São Paulo. It accounts for about 14% of delivered sales, nearly double Rio de Janeiro (about 7%). Belo Horizonte (2.6%), Brasília (2.2%) and Curitiba (1.6%) follow.
- Voucher payments cancel more often than other payment types. Across payment records for delivered and cancelled orders, vouchers cancelled at about 2.05%, against 0.59% for credit card, 0.49% for boleto and 0.47% for debit card.

## Charts

Monthly sales shows the delivered sales, 2017 onward. 2016 is excluded because it is a partial year.

Revenue by city shows the top 10 cities by delivered revenue. Labels show each city's share of total delivered sales.

## Recommendations


Investigate why voucher orders cancel more often (checkout problem, expired vouchers, a specific campaign or seller) before changing the voucher strategy.

Treat São Paulo concentration as both an opportunity and a risk: protect delivery quality there, and look at what drives growth in other large cities.

Investigate further on why products are receiving worst reviews and see why some take so long to be delivered.

## Repository contents

```
queries/    SQL, one file per question
notebook/   olist_analysis.ipynb (charts)
results/    exported CSV results
images/     chart images
```

| Query | Question |
|---|---|
| `01_monthly_sales_trend.sql` | How have sales changed month by month? |
| `02_top_cities_by_revenue.sql` | Which cities generate the most revenue, and how concentrated is it? |
| `03_sao_paulo_category_mix.sql` | What do São Paulo customers buy? |
| `04_rest_of_brazil_category_mix.sql` | Does São Paulo buy differently from the rest of the country? |
| `05_top_products_monthly_2017.sql` | Which products earned the most in 2017, and when? |
| `06_payment_type_cancellations.sql` | Do some payment methods cancel more often? |
| `07_voucher_cancellation_check.sql` | Does the voucher gap hold at the order level? |
| `08_review_score_breakdown.sql` | How are review scores distributed by product? |
| `09_delivery_time_vs_reviews.sql` | Do late deliveries get lower reviews? |

## Limitations

- **Revenue means sales value, not profit.** The dataset has no cost data, and the marketplace's own income (its commission) is not recorded.
- **Product names are anonymised**, so product-level results use IDs, and categories are the more readable view.
- **2016 and the final months of 2018 are partial**, so 2016 is excluded but 2018 still has some useful information so it is kept.
- **Payment counts are payment records, not orders.** An order paid with several methods appears under each, which could inflate the voucher figure. The order-level query checks this.
- **Correlation is not cause.** The patterns here point to questions worth investigating, not explanations.


## Tools

SQL, Python, Pandas, Matplotlib
