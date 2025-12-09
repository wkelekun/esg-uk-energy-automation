USE esg_reporting;

-- 1. Staging table (raw import from ET 1.2)
CREATE TABLE IF NOT EXISTS stg_energy_monthraw (
    id INT AUTO_INCREMENT PRIMARY KEY,
    month_text VARCHAR(255),
    unadj_total DECIMAL(12,2),
    unadj_coal DECIMAL(12,2),
    unadj_petroleum DECIMAL(12,2),
    unadj_natural_gas DECIMAL(12,2),
    unadj_bioenergy_waste DECIMAL(12,2),
    unadj_nuclear_electricity DECIMAL(12,2),
    unadj_prim_elec_wind_solar_hydro DECIMAL(12,2),
    unadj_net_imports DECIMAL(12,2),
    sa_total DECIMAL(12,2),
    sa_coal DECIMAL(12,2),
    sa_petroleum DECIMAL(12,2),
    sa_natural_gas DECIMAL(12,2),
    sa_bioenergy_waste DECIMAL(12,2),
    sa_nuclear_electricity DECIMAL(12,2),
    sa_prim_elec_wind_solar_hydro DECIMAL(12,2),
    sa_net_imports DECIMAL(12,2)
);

-- 2. dim_metric
CREATE TABLE IF NOT EXISTS dim_metric (
    metric_key INT AUTO_INCREMENT PRIMARY KEY,
    metric_code VARCHAR(100),
    metric_label VARCHAR(255),
    fuel_category VARCHAR(255),
    is_seasonally_adj TINYINT,
    sa_label VARCHAR(50)
);

-- 3. dim_date
CREATE TABLE IF NOT EXISTS dim_date (
    date_key INT PRIMARY KEY,
    date_value DATE,
    year_value INT,
    month_no INT,
    month_name VARCHAR(20),
    year_month_label VARCHAR(10)
);

-- 4. fact_energy_monthly
CREATE TABLE IF NOT EXISTS fact_energy_monthly (
    fact_id INT AUTO_INCREMENT PRIMARY KEY,
    date_key INT,
    metric_key INT,
    value DECIMAL(12,2),
    FOREIGN KEY (date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (metric_key) REFERENCES dim_metric(metric_key)
);
