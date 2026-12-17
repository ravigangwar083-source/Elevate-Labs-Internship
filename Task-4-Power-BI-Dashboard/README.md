# Sales Performance Dashboard | Elevate Labs Task 4

## Objective
Design an interactive Power BI report to analyze sales performance across time, products, categories and regions.

## Tools
Power BI Desktop, DAX, Excel, and PowerPoint. The embedded model was recovered using PBIXRay 0.15.6.

## Dataset source and recovery

The immediate source is the supplied **Power Bi Practical Dashboard.pbix**, not the Financials sample used in an earlier draft. Its Power Query metadata identifies the original workbook as **Power_BI_Sales_Practical_Dataset.xlsx**. The original workbook and a public Kaggle URL were not available, so Kaggle provenance cannot be verified. The exports reproduce the saved model's cleaned and calculated columns; they are not a byte-for-byte copy of the missing source workbook. Three automatically generated date tables were excluded from the five requested business tables.

| Table | Rows | Columns |
|---|---:|---:|
| Sales | 360 | 15 |
| Products | 20 | 4 |
| Date | 731 | 5 |
| Customer | 80 | 6 |
| Cleaning Practice | 38 | 15 |
| Total | 1,229 | |

The workbook and CSV exports preserve the recovered rows, including calculated columns. Cleaning Practice is a separate training table; do not append it to Sales.

## Dashboard features

- Four existing sales cards: Total Sales, Average Sales, North Region Sales and Electronics Sales.
- Region slicer, category and product bar charts, regional and product donut charts, monthly sales area chart, and order-level sales vs profit scatter chart.
- Second page with category/product analysis.
- Model relationships link Sales to Customer, Products and Date.

## Verified results

All 360 unique order IDs in the Sales table were included, matching the existing SUM(Sales[Sales Amount]) measure. Currency is unspecified in the recovered source, so amounts are presented in source units. The data covers orders dated 8 January 2024 to 30 December 2025.

| Metric | Value |
|---|---:|
| Total sales | 16,310,385.32 |
| Total cost | 12,227,704.86 |
| Total profit | 4,082,680.46 |
| Profit margin | 25.03% |
| Average sales per order | 45,306.63 |
| Total units | 1,102 |
| North Region Sales | 2,946,644.70 |
| Electronics Sales | 4,424,673.41 |
| 2024 sales | 8,347,954.43 |
| 2025 sales | 7,962,430.89 |
| 2025 sales growth vs 2024 | -4.62% |
| Dec 2025 vs Nov 2025 sales growth | -38.73% |

- Appliances led category sales (5,900,395.79).
- North America led region sales (3,125,143.71).
- Laptop led product sales (2,774,446.63).
- August 2025 was the highest recorded sales month (1,225,633.67).
- The model includes 226 Delivered, 69 Pending and 65 Returned orders. All are included in the existing total sales measure. These totals should not be interpreted as recognized revenue or net sales without a separate business rule.
- Profit equals Sales Amount minus Cost for all 360 Sales rows. Growth is calculated from calendar-year or calendar-month sums, not the visually sorted Month chart.

## Repository files

- Power Bi Practical Dashboard.pbix: the original, unchanged native report.
- Dataset/Recovered_Power_BI_Dataset.xlsx: five sheets of extracted model rows.
- Dataset/CSV/: five separate CSV exports.
- Analysis/: monthly, category, region, product and order status summary CSVs; existing DAX and model relationships.
- Dashboard_Summary.pptx: updated summary with verified numbers.
- Final_Enhancements.txt: additional DAX measures and remaining Desktop steps.

## Opening and submission

Open the original PBIX in Power BI Desktop. Its imported data is embedded. Do not click Refresh until the original data source is located or Power Query is deliberately reconnected. The recovered Excel file preserves the model columns, not the original source table layout and query pipeline. Add the recommended Profit and Growth KPI cards, correct chronological month sorting, and test filter interactions. Capture genuine screenshots.

Review the Customer Name and ID fields before uploading to a public repository; use anonymized exports if these are real personal details. Confirm the source license and Kaggle provenance if required by the internship. The PBIX was parsed, but Power BI Desktop itself was not run here.

