-- A small summary of the trucks table according to home terminal and truck status 

SELECT
    home_terminal,
    COUNT(*) AS total_trucks,
    COUNT(*) FILTER (WHERE status = 'Active') AS active_trucks,
    COUNT(*) FILTER (WHERE status = 'Maintenance') AS maintenance_trucks,
    COUNT(*) FILTER (WHERE status = 'Inactive') AS inactive_trucks
FROM trucks
GROUP BY home_terminal
ORDER BY total_trucks DESC



--Number of trucks acquired over years

SELECT
    EXTRACT(YEAR FROM acquisition_date) AS acquired_year,
    COUNT(*) AS no_of_trucks  
FROM    
    trucks
GROUP BY
    acquired_year
ORDER BY
    acquired_year



--Truck age summary

SELECT
    CASE
        WHEN 2026 - model_year <= 5 THEN '0-5 years'
        WHEN 2026 - model_year <= 10 THEN '6-10 years'
        ELSE 'Over 10 years'
    END AS truck_age_category,
    COUNT(*) AS truck_count
FROM trucks
GROUP BY truck_age_category
ORDER BY truck_count DESC



--Percentage of each truck manufacturer used

SELECT
    make,
    COUNT(*) AS truck_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM trucks), 2) AS fleet_percentage
FROM    
    trucks
GROUP BY
    make
ORDER BY    
    truck_count DESC



--Fleet age by different manufacturers with which one can know which truck (Older) needs more maintenance

SELECT
    make,
    COUNT(*) AS truck_count,
    MIN(model_year) AS oldest_model_year,
    MAX(model_year) AS newest_model_year
FROM trucks
GROUP BY make
ORDER BY truck_count DESC
        