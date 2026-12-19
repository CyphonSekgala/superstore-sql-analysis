# Superstore Sales SQL Analysis

An analysis of 9,800 retail sales records (January 2015 to December 2018) using Microsoft SQL Server and T-SQL. The project covers loading and validating the data, exploring sales patterns, and turning the results into business findings and recommendations.

## Business question

Which regions and categories drive sales, how have sales changed over time, and what should the business do about it?

## Dataset

- Public Superstore sales dataset (`train.csv`) from Kaggle. **[ADD THE LINK to the page you downloaded it from.]**
- 9,800 rows and six columns: `Order_ID`, `Order_Date`, `Customer_NAME`, `Region`, `Category`, `Sales`.
- The CSV is not included in this repository. Download it from the source above.

## Tools

Microsoft SQL Server, SQL Server Management Studio (SSMS), T-SQL

## Data cleaning and validation

The checks in `sql/01_cleaning.sql` and their results:

| Check | Result |
|---|---|
| Total rows | 9,800 |
| Dates that could not be read | 0 |
| Date range | 3 January 2015 to 30 December 2018 |
| Invalid sales values (null or zero or negative) | 0 |
| Missing regions | 0 |
| Missing customers | 0 |
| Date format | All dd/mm/yyyy (no value has a month above 12; 5,841 rows have a day above 12, so the format is unambiguous) |
| Rows identical in all six columns | 2 pairs (4 rows). The file has no line-item ID, so they cannot be confirmed as duplicates. Kept in the analysis: 304.33, or 0.01% of sales, and removing them changes no conclusion |
| Reconciliation to the source CSV | Totals by region, category, year and month recomputed from the CSV match the SQL results |

Note: `Order_Date` was imported as a `DATE` column, so `order_date_clean` mirrors it. The check confirms that every value is a valid date.

## Key findings

Full detail, with the reasoning, is in [INSIGHTS.md](INSIGHTS.md).

- **West and East make up 61.0% of sales** (31.4% and 29.6%). South is the smallest at 17.2%.
- **Sales grew 50.5% between 2015 and 2018**, after a 4.3% dip in 2016.
- **West (+70.1%) and East (+64.6%) grew fastest**, while South grew 18.2% and fell 32.2% in 2016.
- **Technology is the largest category (36.6%)** and ranks first in every region, but the three categories are close (spread of 5.4 percentage points).
- **South ranks last in all three categories**, so its gap is regional, not tied to one product line.
- **Sales are seasonal:** September, November and December account for 43.0% of all sales, and February is the weakest month (2.6%).
- **Sales are spread across many customers:** the top 10 customers make up only 6.8% of sales, and the average order value is 459.48.

## Recommendations

1. Protect West and East, and track their share of sales monthly.
2. Investigate South's 2016 drop and slow growth before setting growth targets for it.
3. Plan inventory and staffing around September to December, and test promotions to lift January and February.
4. Treat South as a whole-region question rather than a single-product fix.

## Project structure

```
sql/
  00_create_database.sql        Creates the database (data table imported from CSV)
  01_cleaning.sql               Validation checks and date column
  02_exploratory_analysis.sql   Sales by region, category, customer, year and month
  03_monthly_trend.sql          Monthly sales trend
  04_region_category_sales.sql  Region and category combinations
results/                        Saved query outputs
INSIGHTS.md                     Findings, why they matter, recommendations
```

## How to run

1. Create the database with `00_create_database.sql`.
2. Import `train.csv` into a table named `train` (SSMS: right-click the database, **Tasks, Import Flat File**).
3. Run the scripts in order, 01 to 04.

## Limitations

- The file contains only six columns, so there is no product, sub-category, discount or profit analysis.
- Sales are not profit, so the strongest regions and categories by sales may not be the most profitable.
- The data covers 2015 to 2018 only, and the currency is not stated.
- The analysis shows patterns, not causes.
