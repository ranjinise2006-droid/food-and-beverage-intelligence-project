# Indian Food & Beverage Consumer Consumption Behaviour Intelligence

An Excel, MySQL, and Power BI portfolio project built from genuine HCES 2023-24 Indian household consumption data.

## Overview

- Stratified sample: 1,794 households, 7,609 members, 99,673 consumption fact rows
- 183 food and beverage items across 36 states/UTs
- Total expenditure in sample: ₹61,53,579.90
- Five-page Power BI dashboard: Executive Overview, Food Consumption, Beverage Consumption, Regional & Rural-Urban, Household & Demographic

## Repository contents

- `05_final_csv_project/data/` — cleaned CSV tables (fact and dimension tables; the fact table is split into `fact_consumption_part1.csv`, `part2`, and `part3` for upload size, each with the same header)
- `03_mysql/` — MySQL schema, data loading, and analysis queries
- `05_documentation/` — KPI definitions and documentation pack
- `05_final_csv_project/CSV_FINAL_validation_report.md` — data validation report
- `START_HERE.txt` — project guide

## Notes and limitations

- HCES has no dish-level field and no satisfaction ratings, so none are shown.
- Recall periods differ by section (last week / last month).
- Quantity units differ by item, so total quantity is a mixed-unit sum.
- Sample totals are not population estimates unless survey weights are applied.
- The Power BI file (`project2.pbix`) and Excel validation workbook are kept locally; this repository contains the data, SQL, and documentation.
