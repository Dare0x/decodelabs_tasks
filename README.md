# DecodeLabs Project 1: Data Cleaning and Preparation

This notebook uses Python and pandas to check whether the internship order dataset is ready for analysis. An order ID must be unique, while a customer can place multiple orders.

| Check | Result |
| --- | ---: |
| Orders retained | 1,200 of 1,200 |
| Exact duplicate rows | 0 |
| Duplicate order IDs | 0 |
| Customers with multiple orders | 11 |
| Missing or invalid dates after parsing | 0 |
| Totals differing from quantity × unit price by more than 0.01 | 0 |
| Orders with no coupon code recorded | 309 |

The notebook standardized dates and numeric fields and trimmed text. It kept repeat customers’ orders and left blanks in the coupon field as unknown. The local export drops shipping addresses and tracking numbers.

![Aggregate QA output from the notebook run](Project_1_QA.png)

## Run it locally

Install the dependencies with `pip install -r requirements.txt`. Place the official course workbook, `Dataset for Data Analytics.xlsx`, beside the notebook and run all cells. The resulting `orders_clean_local.csv` is for local analysis only. Neither the workbook nor any row-level output is included here.
