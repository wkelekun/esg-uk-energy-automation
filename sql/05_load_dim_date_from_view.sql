USE esg_reporting;

INSERT INTO dim_date (date_key, date_value, year_value, month_no, month_name, year_month_label)
SELECT
    (year_value * 100) + month_no AS date_key,
    STR_TO_DATE(CONCAT(year_value, '-', month_no, '-01'), '%Y-%m-%d') AS date_value,
    year_value,
    month_no,
    month_name_raw AS month_name,
    CONCAT(year_value, '-', LPAD(month_no, 2, '0')) AS year_month_label
FROM v_month_parsed
GROUP BY year_value, month_no
ORDER BY year_value, month_no;
