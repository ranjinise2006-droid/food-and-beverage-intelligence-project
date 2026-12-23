-- Run in MySQL Workbench after 01_schema.sql.
-- 1) Enable local infile if needed: SET GLOBAL local_infile=1; (reconnect after)
-- 2) Replace the folder path below with where you extracted 02_clean_csv.
USE Food_Beverage_Intelligence;
SET SESSION foreign_key_checks=0;
LOAD DATA LOCAL INFILE 'C:/Food_Beverage_Intelligence/02_clean_csv/dim_region.csv'
 INTO TABLE dim_region FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'C:/Food_Beverage_Intelligence/02_clean_csv/dim_item.csv'
 INTO TABLE dim_item FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'C:/Food_Beverage_Intelligence/02_clean_csv/household_details.csv'
 INTO TABLE household_details FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'C:/Food_Beverage_Intelligence/02_clean_csv/household_members.csv'
 INTO TABLE household_members FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;
LOAD DATA LOCAL INFILE 'C:/Food_Beverage_Intelligence/02_clean_csv/fact_consumption.csv'
 INTO TABLE fact_consumption FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES;
SET SESSION foreign_key_checks=1;
-- Verification (must match validation_report.json):
SELECT 'households' k, COUNT(*) v FROM household_details
UNION ALL SELECT 'members', COUNT(*) FROM household_members
UNION ALL SELECT 'fact_rows', COUNT(*) FROM fact_consumption
UNION ALL SELECT 'items', COUNT(*) FROM dim_item
UNION ALL SELECT 'regions', COUNT(*) FROM dim_region;
-- Expected: households 261953, members 1107221, fact_rows 14511701, items 183, regions 1289
