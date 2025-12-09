 UK ESG Energy Reporting Automation (MySQL + Excel)

This project automates a monthly ESG-style energy performance report for the UK using
official government statistics (ET 1.2 – Total energy supply).

It demonstrates an end to end workflow:

- Ingest real-world UK energy data into MySQL
- Clean and transform it into a simple star schema (staging + dimensions + fact table)
- Use a stored procedure to refresh monthly energy metrics
- Connect Excel (Power Query + PowerPivot) to MySQL
- Build an interactive **ESG dashboard** with:
  - KPI cards (current month, MoM change, etc.)
  - Monthly trend line
  - Monthly energy mix stacked columns
  - Slicers (fuel category, seasonally adjusted vs unadjusted)
  - Timeline filter

This project:

> Turns a static monthly workbook into an automated reporting pipeline where:
> new data is loaded into MySQL, and the Excel dashboard updates with a refreshh.



 Roadmap

- Database: MySQL (Workbench)
- Modeling: SQL (staging, dimensions, fact table)
- ETL / Automation:
  - View: `v_month_parsed` for parsing month strings
  - Stored procedure: `sp_refresh_monthly_energy`
  - Optional MySQL Event for scheduled refresh
- Frontend: Excel
  - Power Query for connecting to MySQL
  - PowerPivot Data Model (dim_date, dim_metric, fact_energy_monthly)
  - PivotTables, charts, slicers, timeline
  - VBA macro for one-click Export to PowerPoint
- Language: SQL + VBA + Excel formulas



Data

Source: UK Department for Energy Security and Net Zero (DESNZ) –  ET 1.2 Total energy supply (official UK energy statistics).
 see: `data/raw/ET_1.2_total_energy_supply_README.txt` for how to download it.

 Data Model

Schema: `esg_reporting`

 1. Staging Table  `stg_energy_monthraw`



 `month_text` (raw text)
 `unadj_total`, `unadj_coal`, `unadj_petroleum`, …
 `sa_total`, `sa_coal`, `sa_petroleum`, …

See `sql/02_create_tables.sql`.

2. Parsed View – `v_month_parsed`

Extracts:

- `year_value` (e.g. 1995)
- `month_no` (1–12)
- Handles strings like `"August 2025 [provisional]"`.
See `sql/04_view_v_month_parsed.sql`.
 3. Dimensions

dim_date

One row per month.
 Columns:
  `date_key` (YYYYMM)
   `date_value` (`DATE`)
   `year_value`
   `month_no`
   `month_name`
   `year_month_label` (e.g. `1995-01`)

See `sql/05_load_dim_date_from_view.sql`.

dim_metric

 One row per metric (e.g. `Unadj_Total`, `SA_Total`, `Unadj_Coal`, …).
Attributes:
   `metric_code`
   `metric_label`
   `fuel_category`
  `is_seasonally_adj` (0 / 1)
   `sa_label` (“Unadjusted” / “Seasonally Adjusted”)

: See `sql/03_insert_dim_metric.sql`.

 4. Fact Table – `fact_energy_monthly`

Grain: **[Month] × [Metric]**

Columns:

- `fact_id`
- `date_key`
- `metric_key`
- `value` (ktoe)

See `sql/06_load_fact_energy_monthly.sql`.


 Automation (MySQL)
 Stored Procedure – `sp_refresh_monthly_energy`

See: `sql/07_sp_refresh_monthly_energy.sql`.

Responsibilities:

- Clear / rebuild `dim_date` (optional)
- Clear and reload `fact_energy_monthly` based on current staging data
- Use `v_month_parsed` to handle text-based months

Optional MySQL Event – Monthly Refresh

See: `sql/08_optional_event_scheduler.sql`.

Example event:

- Runs monthly on the 1st at midnight
- Executes `CALL sp_refresh_monthly_energy();`

Note: Requires `event_scheduler` to be enabled on the MySQL server.


 Excel ESG Dashboard

File: `excel/ESG_Energy_Dashboard_Template.xlsm` .

Connected to MySQL:

- Power Query → MySQL ODBC driver → `esg_reporting` schema
- Loads:
  - `dim_date`
  - `dim_metric`
  - `fact_energy_monthly`
- Loaded to the Data Model (PowerPivot).

Data Model relationships:

- `fact_energy_monthly.date_key` → `dim_date.date_key`
- `fact_energy_monthly.metric_key` → `dim_metric.metric_key`

Key Features

- KPI cards:
  - Current month total energy (seasonally adjusted)
  - Previous month comparison
  - MoM absolute change and MoM %

- Charts:
  - Line chart: Monthly total energy trend (ktoe)
  - Stacked column chart: Monthly energy mix by fuel category

- Interactivity:
  - Timeline slicer on `dim_date[date_value]`
  - Slicers:
    - `dim_metric[fuel_category]`
    - `dim_metric[sa_label]` (“Unadjusted” / “Seasonally Adjusted”)

- Refresh configuration:
  - Refresh on file open
  - Optional auto-refresh every 60 minutes


