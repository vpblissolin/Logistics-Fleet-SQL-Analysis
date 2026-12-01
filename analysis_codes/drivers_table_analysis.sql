-- A small summary of the drivers table to get an idea of the data 

SELECT
    COUNT(*) AS total_drivers,
    COUNT(*) FILTER (WHERE employment_Status = 'Active') AS active_drivers,
    COUNT(*) FILTER (WHERE employment_Status = 'Terminated') AS inactive_drivers,
    ROUND((( COUNT(*) FILTER 
        (WHERE employment_Status = 'Active')::NUMERIC/COUNT(*)) * 100.0), 2) 
            AS percentage_of_active_drivers
FROM
    drivers



--Number of active, inactive drivers as per home_terminal

SELECT
    home_terminal,
    COUNT(*) AS total_drivers,
    COUNT(*) FILTER (WHERE employment_Status = 'Active') AS active_drivers,
    COUNT(*) FILTER (WHERE employment_Status = 'Terminated') AS inactive_drivers
FROM
    drivers
GROUP BY
    home_terminal
ORDER BY
    total_drivers DESC



--Undersatanding hiring through-out the years and the difference with the previous year

WITH yearly_hiring AS (
    SELECT
        EXTRACT(YEAR FROM hire_date) AS hire_year,
        COUNT(*) AS drivers_hired
    FROM drivers
    GROUP BY hire_year
)
SELECT
    hire_year,
    drivers_hired,
    LAG(drivers_hired) OVER (ORDER BY hire_year) AS previous_year_hires,
    drivers_hired - LAG(drivers_hired) OVER (ORDER BY hire_year) AS hiring_change
FROM 
    yearly_hiring
ORDER BY 
    hire_year



--Analysing driver retention and tenure

SELECT
    employment_status,
    COUNT(*) AS driver_count,
    ROUND(AVG(EXTRACT(YEAR FROM AGE(COALESCE(termination_date, CURRENT_DATE),hire_date)) 
        +EXTRACT(MONTH FROM AGE( COALESCE(termination_date, CURRENT_DATE),hire_date)) / 12.0),2
            ) AS avg_tenure_years
FROM 
    drivers
GROUP BY 
    employment_status



--Drivers split based on experience

SELECT
    CASE
        WHEN years_experience <= 5 THEN '0-5 years'
        WHEN years_experience <= 10 THEN '6-10 years'
        WHEN years_experience <= 15 THEN '11-15 years'
        WHEN years_experience <= 20 THEN '16-20 years'
        ELSE '21+ years'
        END AS experience_group,
    COUNT(*) AS driver_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),2) AS percentage
FROM 
    drivers
GROUP BY 
    experience_group
ORDER BY 
    MIN(years_experience)

