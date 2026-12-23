# Indian Food & Beverage Consumer Consumption Behaviour Intelligence
## Final Documentation Pack (prepared 19 Dec 2026)

This pack covers four deliverables from your master instruction:
sampling methodology, data dictionary, validation report, and interview explanation.
All data is genuine HCES 2023-24 microdata. No synthetic records, no invented ratings.

---

## 1. Sampling Methodology

**Why a sample?** The full fact table has 14,511,701 consumption records.
Loading all of it made MySQL Workbench unresponsive. You approved a lightweight,
representative sample of approximately 100,000 genuine fact records instead.
Original files were not changed or deleted.

**Method (reproducible):**
- Stratified household sampling by **State/UT × Rural/Urban (sector)**.
- Proportional allocation: bigger strata contribute more households.
- Minimum 1 household per stratum, so every state/UT and sector is represented.
- Random seed **42** — running the same script gives the same sample every time.
- All fact rows and all member rows for each sampled household were kept,
  so household → member → consumption relationships stay complete (FK-valid).
- The first 100,000 rows were NOT taken; households were sampled across India.
- Full master tables were retained: all 1,289 regions and all 183 items.

**Final sample (verified):**
| Table | Records |
|---|---|
| fact_consumption | 99,673 |
| household_details | 1,794 (1,059 rural, 735 urban) |
| household_members | 7,609 |
| dim_region | 1,289 (789 represented by sampled households) |
| dim_item | 183 |
| States/UTs represented | 36 (all) |

Script: `make_sample_10k.py` · Report: `02_clean_csv_sample/sample_report.json`
Sample files on your PC: `C:\Food_Beverage_Intelligence\02_clean_csv_sample\`

---

## 2. Data Dictionary (summary)

**fact_consumption** — one row = one household's consumption of one item.
`consumption_id` (PK), `hhid` (FK → household), `item_code` (FK → item),
`item_name`, `category`, `section`, `recall_period` (Last week / Last month),
`is_beverage`, `is_subtotal` (1 = section subtotal, excluded from sums),
`cons_home_qty/value`, `cons_total_qty/value` (₹), `source`, `multiplier` (survey weight).

**household_details** — one row per household.
`hhid` (PK), `region_key` (FK → region), `sector` (rural/urban), `state_name`,
`district_name`, `hh_size`, `hh_type`, religion/caste, land/house/energy/ration fields,
`multiplier`, `survey_year` (2023-24).

**household_members** — one row per person.
`hhid` (FK), `person_id`, `gender`, `age`, `age_group` (0-4 … 65+),
`marital_status`, education, meals fields, `multiplier`.

**dim_region** — `region_key` (PK), country (India), state, district, NSS region, sector.
**dim_item** — `item_code` (PK), `item_name`, `category`, `section`, `recall_period`,
`is_beverage`, `is_subtotal`.

Full column lists are in `sample_report.json`; KPI definitions and DAX are in
`KPI_documentation.md` (54 measures).

---

## 3. Validation Report (current verified state)

- Source: github.com/jaidevd/hces-2023-24 (CC0-1.0), HCES 2023-24 (MoSPI).
  16 Parquet files, 16,142,828 original records, PAR1-verified, originals preserved.
- Cleaning: 261,953 households, 1,107,221 members, 14,511,701 fact rows,
  183 items, 1,289 regions, 0 duplicates removed, subtotals flagged not deleted.
- MySQL `food_beverage_intelligence` (existing database/tables/schema preserved):
  sample loaded with 0 warnings, 0 rejected —
  households 1,794 · members 7,609 · fact 99,673 · items 183 · regions 1,289.
  The cancelled 14.5M import left 0 partial fact rows (rolled back).
- Power BI: 5 pages, 99 visuals (49 KPI cards, 20 synced slicers, charts, navigation),
  54 DAX measures, ivory/forest-green/emerald/gold theme.
  PBIR format fixed and validated: zero schema errors across 113 files
  against Microsoft's published schemas. Backup preserved
  (`Food_Beverage_Intelligence.pbip.backup-20261219-2045`).
  Page 1 renders in Power BI Desktop; values appear after Refresh.
- **Still pending:** Refresh from MySQL on your PC, verify KPI values/slicers,
  record Reset-filters bookmark, Save As final `.pbix`.

**Limitations (stated honestly, nothing invented):**
- No dish-level field (no Biryani), no satisfaction ratings, no preference reasons.
- Recall periods differ: cereals/pulses/sugar-salt = last month; others = last week.
  Compare like-for-like.
- Quantity units are item-specific (kg/litre/gm/number) — do not sum across items.
- Expenditure is household-level; age/gender views attribute household spend per member.
- Totals are sample totals unless the `multiplier` survey weight is applied.
- India only, 2023-24 only; geography goes to district level.

---

## 4. Interview Explanation (simple words, ~1 minute)

"I built an end-to-end Business Intelligence project on Indian food and beverage
consumption using genuine HCES 2023-24 survey microdata — no synthetic data.
I cleaned and modelled it into five related tables, loaded a representative
stratified sample of about 100,000 consumption records from 1,794 households
across all 36 states and UTs into MySQL with primary and foreign keys, and built
a five-page Power BI dashboard — Executive Overview, Food, Beverage,
Regional/Rural-Urban, and Household/Demographic — with 49 KPI cards,
54 documented DAX measures, synchronized slicers and page navigation.
I handled real data problems: subtotal rows that would double-count,
different recall periods, item-specific quantity units, and survey weights.
Where the data does not support something — like satisfaction ratings or
dish-level items — I documented the limitation instead of inventing values."

**Likely questions:**
- *Why sample?* Full data is 14.5M fact rows; a stratified household sample keeps
  it lightweight and representative, with reproducible seed 42.
- *How did you avoid double counting?* Flagged `is_subtotal` and excluded it in every measure.
- *Per-capita?* Household expenditure divided by member count, using DIVIDE for safety.
- *Rural vs urban?* Compared per-household so sample size does not distort it.
