USE esg_reporting;

DROP VIEW IF EXISTS v_month_parsed;

CREATE VIEW v_month_parsed AS
SELECT
    id,
    month_text,
    TRIM(REPLACE(SUBSTRING_INDEX(month_text, ' ', 1), '[provisional]', '')) AS month_name_raw,
    SUBSTRING_INDEX(REPLACE(month_text, '[provisional]', ''), ' ', -1) AS year_raw,
    
    CASE
        WHEN month_name_raw = 'January' THEN 1
        WHEN month_name_raw = 'February' THEN 2
        WHEN month_name_raw = 'March' THEN 3
        WHEN month_name_raw = 'April' THEN 4
        WHEN month_name_raw = 'May' THEN 5
        WHEN month_name_raw = 'June' THEN 6
        WHEN month_name_raw = 'July' THEN 7
        WHEN month_name_raw = 'August' THEN 8
        WHEN month_name_raw = 'September' THEN 9
        WHEN month_name_raw = 'October' THEN 10
        WHEN month_name_raw = 'November' THEN 11
        WHEN month_name_raw = 'December' THEN 12
        ELSE NULL
    END AS month_no,

    CAST(year_raw AS UNSIGNED) AS year_value
FROM stg_energy_monthraw;
