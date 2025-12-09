USE esg_reporting;

INSERT INTO dim_metric (metric_code, metric_label, fuel_category, is_seasonally_adj, sa_label)
VALUES
('Unadj_Total', 'Total Energy - Unadjusted', 'Total', 0, 'Unadjusted'),
('Unadj_Coal', 'Coal - Unadjusted', 'Coal', 0, 'Unadjusted'),
('Unadj_Petroleum', 'Petroleum - Unadjusted', 'Petroleum', 0, 'Unadjusted'),
('Unadj_Natural_Gas', 'Natural Gas - Unadjusted', 'Natural gas', 0, 'Unadjusted'),
('Unadj_Bioenergy_Waste', 'Bioenergy & Waste - Unadjusted', 'Bioenergy & Waste', 0, 'Unadjusted'),
('Unadj_Nuclear_Electricity', 'Nuclear Electricity - Unadjusted', 'Nuclear', 0, 'Unadjusted'),
('Unadj_PrimElec_WindSolarHydro', 'Wind/Solar/Hydro - Unadjusted', 'Wind/Solar/Hydro', 0, 'Unadjusted'),
('Unadj_Net_Imports', 'Net Imports - Unadjusted', 'Net Imports', 0, 'Unadjusted'),

('SA_Total', 'Total Energy - Seasonally Adjusted', 'Total', 1, 'Seasonally Adjusted'),
('SA_Coal', 'Coal - Seasonally Adjusted', 'Coal', 1, 'Seasonally Adjusted'),
('SA_Petroleum', 'Petroleum - Seasonally Adjusted', 'Petroleum', 1, 'Seasonally Adjusted'),
('SA_Natural_Gas', 'Natural Gas - Seasonally Adjusted', 'Natural gas', 1, 'Seasonally Adjusted'),
('SA_Bioenergy_Waste', 'Bioenergy & Waste - Seasonally Adjusted', 'Bioenergy & Waste', 1, 'Seasonally Adjusted'),
('SA_Nuclear_Electricity', 'Nuclear Electricity - Seasonally Adjusted', 'Nuclear', 1, 'Seasonally Adjusted'),
('SA_PrimElec_WindSolarHydro', 'Wind/Solar/Hydro - Seasonally Adjusted', 'Wind/Solar/Hydro', 1, 'Seasonally Adjusted'),
('SA_Net_Imports', 'Net Imports - Seasonally Adjusted', 'Net Imports', 1, 'Seasonally Adjusted');
