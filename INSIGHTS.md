# Business Insights: Superstore Sales Analysis (2015 to 2018)

These findings come from the SQL queries in the `sql/` folder, run on 9,800 sales records covering January 2015 to December 2018. Total sales in the dataset: **2,261,536.77** (the dataset does not state a currency).

Each insight follows the same format: what the numbers show, why it matters, and one action the data supports. The data shows **what** happened and **when**. It does not show **why**, so recommendations are framed as things to investigate or test.

---

## 1. Two regions generate over 60% of sales

**Finding:** West (710,219.68) and East (669,518.72) together account for **61.0%** of sales (31.4% and 29.6%). Central contributes 21.8% and South 17.2%.
*Source: `02_exploratory_analysis.sql`*

**Why it matters:** The business depends mainly on two regions, so a problem in either one would have a large effect on total sales.

**Recommendation:** Protect and keep investing in West and East, and track their share of sales monthly so any change is spotted early.

---

## 2. Sales grew 50.5% from 2015 to 2018, after a small dip in 2016

**Finding:** Yearly sales were 479,856 (2015), 459,436 (2016), 600,193 (2017) and 722,052 (2018). That is a **4.3% fall** in 2016, then growth of **30.6%** in 2017 and **20.3%** in 2018. 2018 is **50.5% above** 2015.
*Source: `02_exploratory_analysis.sql` (sales by year and region)*

**Why it matters:** The business is growing strongly, which makes 2018 the sensible baseline for targets. The 2016 dip shows growth isn't automatic.

**Recommendation:** Use 2018 as the planning baseline, and look into what changed between 2016 and 2017, since the data shows the timing of the jump but not its cause.

---

## 3. West and East are growing fastest; South is growing slowest

**Finding:** From 2015 to 2018, West grew **70.1%**, East **64.6%**, Central **37.6%** and South **18.2%**. South also fell **32.2%** between 2015 and 2016 (103,375 to 70,076), the sharpest drop in any region in any year.
*Source: `02_exploratory_analysis.sql` (sales by year and region)*

**Why it matters:** The gap between regions is widening. In 2018, West made up 34.4% of sales and South only 16.9%.

**Recommendation:** Investigate South's 2016 drop and slow growth (for example staffing, local demand or the product mix there) before setting South targets that assume West-style growth.

---

## 4. Technology leads, but the three categories are close

**Finding:** Technology 827,455.87 (**36.6%**), Furniture 728,658.57 (**32.2%**) and Office Supplies 705,422.33 (**31.2%**). The gap between the largest and smallest category is only 5.4 percentage points.
*Source: `02_exploratory_analysis.sql`*

**Why it matters:** No single category carries the business, so sales are not heavily exposed to one product line.

**Recommendation:** Keep all three categories in the range, and give Technology slightly more attention since it is the largest.

---

## 5. Technology is the top category in every region, and South is last in every category

**Finding:** Technology ranks first in all four regions. The largest single combination is **East Technology (263,116.53)**, followed by West Technology (247,404.93) and West Furniture (245,348.25). **South is the lowest-ranked region in all three categories**, and its weakest cell is South Furniture (116,531.48).
*Source: `04_region_category_sales.sql`*

**Why it matters:** South's lower sales are not caused by one weak category. The shortfall appears across the whole region. West is the only region where Furniture is almost level with Technology.

**Recommendation:** Treat South as a whole-region question (market size, coverage, customers) rather than a single-product fix, and look at what makes West Furniture so strong as a possible model.

---

## 6. Sales are strongly seasonal: September to December carry the year

**Finding:** Across all four years, **November (350,161.71), December (321,480.17) and September (300,103.41)** are the three biggest months, together **43.0%** of all sales. **February is the weakest month (59,371.12, just 2.6% of sales)**, and January plus February together are 6.8%. The monthly trend shows the same pattern in every year, and November 2018 (117,938.15) is the highest single month.
*Source: `02_exploratory_analysis.sql` and `03_monthly_trend.sql`*

**Why it matters:** Stock, staffing and cash flow need to match a pattern where most sales arrive late in the year.

**Recommendation:** Plan inventory and staffing around September to December, and test promotions in January and February to see whether the early-year dip can be reduced.

---

## 7. Sales are spread across many customers

**Finding:** The top 10 customers account for only **6.8%** of sales. The largest, Sean Miller (25,043.05), is **1.1%**. The average order value is **459.48**.
*Source: `02_exploratory_analysis.sql`*

**Why it matters:** The business doesn't depend on a few large customers, so losing one would have a small effect.

**Recommendation:** Focus on widening and retaining the broad customer base. A follow-up analysis of repeat purchases would show which customers buy often, but this dataset cannot answer that because it has no repeat-purchase measure beyond order records.

---

## 8. Data quality

**Finding:** All 9,800 rows have valid dates (all in day/month/year format), positive sales values, and a region and customer. The checks found **no invalid or missing values.** Two pairs of rows are identical in all six columns: Greg Maxwell, order CA-2015-102988 (Office Supplies, 22.96) and Laurel Beltran, order US-2015-150119 (Furniture, 281.37). The file has no product or line-item ID, so it is not possible to tell whether these are separate line items (the same item bought twice) or accidental duplicates. Both orders contain several other lines, which is normal for multi-line orders. I kept them in the analysis. Together they are 304.33, or **0.01% of total sales**, and removing them changes no ranking or conclusion. As an independent check, totals by region, category, year and month recomputed directly from the source CSV match the SQL results.
*Source: `01_cleaning.sql`*

**Why it matters:** Clean, reconciled data means the figures above can be trusted as a record of the dataset, and the one open question (the repeated rows) is too small to affect any finding.

**Recommendation:** Keep these checks as a standard first step whenever new data is loaded, and use a line-item identifier, where one exists, to settle questions about repeated rows.

---

## Limitations
- The file contains only six columns (order, date, customer, region, category, sales), so there is no product, sub-category, discount or profit analysis.
- Sales are not profit. A region or category with high sales may not be the most profitable.
- The data covers 2015 to 2018 only.
- The analysis shows patterns, not causes.
