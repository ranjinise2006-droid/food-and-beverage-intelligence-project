# Food & Beverage Intelligence — CSV Final Project Validation

Date: 2026-12-19 (Asia/Calcutta)

## Final copy on the PC

- Project folder: `C:\Food_Beverage_Intelligence\05_final_csv_project\Food_Beverage_Intelligence_csv.pbip`
- Entry file: `C:\Food_Beverage_Intelligence\05_final_csv_project\Food_Beverage_Intelligence_csv.pbip\Food_Beverage_Intelligence.pbip`
- Data folder: `C:\Food_Beverage_Intelligence\05_final_csv_project\data`
- Original MySQL-source project preserved unchanged at:
  `C:\Food_Beverage_Intelligence\04_powerbi_fixed\Food_Beverage_Intelligence.pbip`

No software was installed or reinstalled for this final copy. Power BI was not
launched, reopened, or refreshed during this file-level completion, as instructed.

## What was fixed

The prepared `pbip_csv.zip` copy contained a real defect: every table partition
used `Table.SelectColumns(Nulls, {collist})`, where `collist` was an undefined
placeholder. That would have failed when loading.

The final copy fixes all five partitions by:

1. Removing every `MySQL.Database(...)` source.
2. Reading CSV files from the final data folder above.
3. Specifying the exact CSV column count.
4. Promoting headers.
5. Converting the CSV `\N` marker to null.
6. Selecting the exact semantic-model columns by name.
7. Applying the exact model data types.

## Verified CSV data

| Table | Rows | CSV columns | Bytes |
|---|---:|---:|---:|
| dim_region | 1,289 | 8 | 57,955 |
| dim_item | 183 | 7 | 11,745 |
| household_details | 1,794 | 30 | 495,782 |
| household_members | 7,609 | 20 | 869,452 |
| fact_consumption | 99,673 | 15 | 10,597,998 |

Integrity checks:

- Duplicate `consumption_id`: 0
- Duplicate member key (`hhid` + `person_id`): 0
- Fact rows with missing household: 0
- Fact rows with missing item: 0
- Member rows with missing household: 0
- Household rows with missing region: 0
- Households: 1,794 (1,059 rural, 735 urban)
- Members: 7,609
- States/UTs represented: 36
- Fact rows cover 1,793 households; one sampled household has no fact rows.

Independent KPI checks, excluding subtotal rows:

- Total expenditure: ₹61,53,579.90
- Food expenditure: ₹59,19,147.90
- Beverage expenditure: ₹2,34,432.00

## Preservation checks

Compared with the original 125-file PBIP project:

- Copy also has 125 files; no files added or removed inside the PBIP folder.
- Only six files differ: the five table TMDL partition files and `README.md`.
- Zero report files differ.
- In each table TMDL, everything before the partition is byte-identical:
  table name, columns, data types, lineage, and DAX measures are preserved.
- Relationships preserved: 4.
- DAX measures preserved: 54.
- Calculated columns in the original model: 0.
- Pages preserved in order:
  1. Executive Overview
  2. Food Consumption Intelligence
  3. Beverage Consumption Intelligence
  4. Regional and Rural-Urban Intelligence
  5. Household and Demographic Intelligence
- Visuals preserved: 99 total — 49 cards, 20 slicers, 10 clustered bar charts,
  5 donut charts, 5 page navigators, and 10 text boxes.
- JSON/PBIR/PBIP files parsed successfully: 113; parse failures: 0.
- Visual query references checked: 99; unresolved references: 0.
- Remaining `MySQL.Database`, `localhost`, or `{collist}` references in the
  final copy: 0.

## What cannot be verified without opening Power BI

Because Power BI was not launched or refreshed in this step, these items remain
unverified in the Power BI application itself:

- The first CSV refresh completing inside Power BI Desktop.
- KPI cards and charts rendering with loaded values.
- Slicer, navigation, drill-through, and tooltip interaction after data load.
- Creation of an embedded-data `.pbix` through Save As.

The PBIP project copy and its five CSV sources are complete and staged at the
exact paths used by the Power Query expressions. A `.pbix` with embedded data
can only be produced after Power BI loads the CSV data and saves the file.
