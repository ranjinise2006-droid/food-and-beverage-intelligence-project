USE Food_Beverage_Intelligence;
-- NOTE: recall periods differ (cereals/pulses/sugar-salt = last month; all else = last week).
-- Compare within recall period; subtotal rows excluded everywhere below.

-- 1. Expenditure by category
SELECT category, recall_period, COUNT(DISTINCT hhid) reporting_households,
       SUM(cons_total_value) total_value_rs
FROM fact_consumption WHERE is_subtotal=0 GROUP BY category, recall_period
ORDER BY total_value_rs DESC;

-- 2. Top food items by reporting households
SELECT item_name, category, COUNT(DISTINCT hhid) households, SUM(cons_total_value) value_rs
FROM food_consumption GROUP BY item_name, category ORDER BY households DESC LIMIT 20;

-- 3. Beverage items
SELECT item_name, COUNT(DISTINCT hhid) households, SUM(cons_total_qty) qty, SUM(cons_total_value) value_rs
FROM beverage_consumption GROUP BY item_name ORDER BY households DESC;

-- 4. State-wise expenditure (weekly categories only, like-for-like)
SELECT h.state_name, h.sector, COUNT(DISTINCT f.hhid) households,
       SUM(f.cons_total_value)/COUNT(DISTINCT f.hhid) avg_weekly_rs_per_household
FROM fact_consumption f JOIN household_details h USING(hhid)
WHERE f.is_subtotal=0 AND f.recall_period='Last week'
GROUP BY h.state_name, h.sector ORDER BY avg_weekly_rs_per_household DESC;

-- 5. Rural vs urban by category
SELECT h.sector, f.category, SUM(f.cons_total_value)/COUNT(DISTINCT f.hhid) avg_rs_per_household
FROM fact_consumption f JOIN household_details h USING(hhid)
WHERE f.is_subtotal=0 GROUP BY h.sector, f.category ORDER BY f.category, h.sector;

-- 6. Demographics: members by gender and age group
SELECT gender, age_group, COUNT(*) members FROM household_members
GROUP BY gender, age_group ORDER BY gender, age_group;

-- 7. Household size and meals at home (preference/frequency proxy, genuine fields)
SELECT hh_size, COUNT(*) households FROM household_details GROUP BY hh_size ORDER BY hh_size;
SELECT meals_daily, COUNT(*) members FROM household_members
WHERE meals_daily IS NOT NULL GROUP BY meals_daily ORDER BY meals_daily;

-- 8. District leaders for a chosen item (change item_name)
SELECT h.state_name, h.district_name, COUNT(DISTINCT f.hhid) households, SUM(f.cons_total_value) value_rs
FROM fact_consumption f JOIN household_details h USING(hhid)
WHERE f.item_name='tea leaf (gm)' GROUP BY h.state_name, h.district_name
ORDER BY households DESC LIMIT 20;
