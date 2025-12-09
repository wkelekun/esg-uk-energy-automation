-- Enables the event scheduler at the server level 
SET GLOBAL event_scheduler = ON;

USE esg_reporting;

-- creates a monthly event to refresh the data
CREATE EVENT IF NOT EXISTS evt_monthly_energy_refresh
ON SCHEDULE EVERY 1 MONTH
STARTS '2025-01-01 00:00:00'
DO
    CALL sp_refresh_monthly_energy();
