-- Food & Beverage Intelligence | HCES 2023-24 microdata (jaidevd/hces-2023-24, CC0-1.0)
CREATE DATABASE IF NOT EXISTS Food_Beverage_Intelligence;
USE Food_Beverage_Intelligence;

CREATE TABLE dim_region (
  region_key INT PRIMARY KEY, country VARCHAR(50), state INT, state_name VARCHAR(100),
  district INT, district_name VARCHAR(150), nss_region INT, sector VARCHAR(10));

CREATE TABLE dim_item (
  item_code INT PRIMARY KEY, item_name VARCHAR(255), category VARCHAR(60),
  section VARCHAR(20), recall_period VARCHAR(20), is_beverage TINYINT, is_subtotal TINYINT);

CREATE TABLE household_details (
  hhid BIGINT PRIMARY KEY, region_key INT, sector VARCHAR(10), state INT,
  state_name VARCHAR(100), district INT, district_name VARCHAR(150), multiplier BIGINT,
  hh_size INT, employed_annual VARCHAR(50), nco_2015 DOUBLE, nic_2008 DOUBLE,
  max_income_from VARCHAR(100), hasincome_selfemp_agri DOUBLE, hasincome_wage_agri DOUBLE,
  hasincome_casual_agri DOUBLE, hh_type INT, hoh_religion VARCHAR(50), caste VARCHAR(50),
  has_land VARCHAR(20), land_type VARCHAR(50), land_owned_in_acres DOUBLE,
  has_house VARCHAR(20), house_type VARCHAR(50), energy_source_cooking VARCHAR(80),
  energy_source_lighting VARCHAR(80), rationcard_type VARCHAR(50), is_rent DOUBLE,
  has_benefited_from_pmgky VARCHAR(20), survey_year VARCHAR(10),
  FOREIGN KEY (region_key) REFERENCES dim_region(region_key));

CREATE TABLE household_members (
  hhid BIGINT, person_id INT, rel_to_hoh VARCHAR(60), gender VARCHAR(20), age INT,
  marital_status VARCHAR(50), edu_level VARCHAR(60), edu_years DOUBLE,
  used_internet VARCHAR(20), days_outside_home DOUBLE, meals_daily DOUBLE,
  meals_school DOUBLE, meals_employer DOUBLE, meals_others DOUBLE, meals_payment DOUBLE,
  meals_home DOUBLE, member_status INT, original_member DOUBLE, multiplier BIGINT,
  age_group VARCHAR(10), PRIMARY KEY (hhid, person_id),
  FOREIGN KEY (hhid) REFERENCES household_details(hhid));

CREATE TABLE fact_consumption (
  consumption_id BIGINT PRIMARY KEY, hhid BIGINT, item_code INT, item_name VARCHAR(255),
  category VARCHAR(60), section VARCHAR(20), recall_period VARCHAR(20),
  is_beverage TINYINT, is_subtotal TINYINT, cons_home_qty DOUBLE, cons_home_value DOUBLE,
  cons_total_qty DOUBLE, cons_total_value DOUBLE, source DOUBLE, multiplier BIGINT,
  FOREIGN KEY (hhid) REFERENCES household_details(hhid),
  FOREIGN KEY (item_code) REFERENCES dim_item(item_code),
  INDEX idx_fact_hhid (hhid), INDEX idx_fact_item (item_code),
  INDEX idx_fact_cat (category, is_subtotal));

-- Requested subject views (subtotal rows always excluded to avoid double-counting)
CREATE VIEW food_consumption AS
  SELECT * FROM fact_consumption WHERE is_beverage=0 AND is_subtotal=0;
CREATE VIEW beverage_consumption AS
  SELECT * FROM fact_consumption WHERE is_beverage=1 AND is_subtotal=0;
CREATE VIEW regional_information AS SELECT * FROM dim_region;
CREATE VIEW household_demographics AS SELECT * FROM household_members;
CREATE VIEW consumption_expenditure AS
  SELECT f.hhid, h.state_name, h.district_name, h.sector, f.category, f.item_name,
         f.recall_period, f.cons_total_qty, f.cons_total_value
  FROM fact_consumption f JOIN household_details h USING(hhid) WHERE f.is_subtotal=0;
