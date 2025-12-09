USE esg_reporting;

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_refresh_monthly_energy $$
CREATE PROCEDURE sp_refresh_monthly_energy()
BEGIN
    --  This procedure re-imports fresh data into stg_energy_monthraw

    DELETE FROM dim_date;

    INSERT INTO dim_date (date_key, date_value, year_value, month_no, month_name, year_month_label)
    SELECT
        (year_value * 100) + month_no,
        STR_TO_DATE(CONCAT(year_value, '-', month_no, '-01'), '%Y-%m-%d'),
        year_value,
        month_no,
        month_name_raw,
        CONCAT(year_value, '-', LPAD(month_no, 2, '0'))
    FROM v_month_parsed
    GROUP BY year_value, month_no;

    -- Refresh fact table
    DELETE FROM fact_energy_monthly;

    INSERT INTO fact_energy_monthly (date_key, metric_key, value)
    SELECT
        (v.year_value * 100) + v.month_no AS date_key,
        dm.metric_key,
        CASE dm.metric_code
            WHEN 'Unadj_Total' THEN s.unadj_total
            WHEN 'Unadj_Coal' THEN s.unadj_coal
            WHEN 'Unadj_Petroleum' THEN s.unadj_petroleum
            WHEN 'Unadj_Natural_Gas' THEN s.unadj_natural_gas
            WHEN 'Unadj_Bioenergy_Waste' THEN s.unadj_bioenergy_waste
            WHEN 'Unadj_Nuclear_Electricity' THEN s.unadj_nuclear_electricity
            WHEN 'Unadj_PrimElec_WindSolarHydro' THEN s.unadj_prim_elec_wind_solar_hydro
            WHEN 'Unadj_Net_Imports' THEN s.unadj_net_imports
            WHEN 'SA_Total' THEN s.sa_total
            WHEN 'SA_Coal' THEN s.sa_coal
            WHEN 'SA_Petroleum' THEN s.sa_petroleum
            WHEN 'SA_Natural_Gas' THEN s.sa_natural_gas
            WHEN 'SA_Bioenergy_Waste' THEN s.sa_bioenergy_waste
            WHEN 'SA_Nuclear_Electricity' THEN s.sa_nuclear_electricity
            WHEN 'SA_PrimElec_WindSolarHydro' THEN s.sa_prim_elec_wind_solar_hydro
            WHEN 'SA_Net_Imports' THEN s.sa_net_imports
        END
    FROM stg_energy_monthraw s
    JOIN v_month_parsed v ON v.id = s.id
    JOIN dim_metric dm ON 1=1;
END $$

DELIMITER ;
