--Overall summary of the delivery_events table

SELECT
    COUNT(*) AS total_events,
    COUNT(*) FILTER (WHERE event_type = 'Pickup') AS total_pickups,
    COUNT(*) FILTER (WHERE event_type = 'Delivery') AS total_deliveries,
    COUNT(*) FILTER (WHERE on_time_flag = true) AS on_time_events,
    COUNT(*) FILTER (WHERE on_time_flag = false) AS late_events
FROM 
    delivery_events



--Percentage of ontime events, shows the efficiency of the company

SELECT
    event_type,
    COUNT(*) AS total_events,
    COUNT(*) FILTER (WHERE on_time_flag = true) AS on_time_events,
    COUNT(*) FILTER (WHERE on_time_flag = false) AS late_events,
    ROUND(COUNT(*) FILTER (WHERE on_time_flag = true) * 100.0 / COUNT(*),2) AS ontime_percentage
FROM 
    delivery_events
GROUP BY 
    event_type
ORDER BY 
    ontime_percentage DESC



--Percentage of ontime events according to location_city, so that the company can focus more on the higher late percentage state

SELECT
    location_city,
    COUNT(*) AS total_events,
    COUNT(*) FILTER (WHERE on_time_flag = false) AS late_events,
    ROUND(COUNT(*) FILTER (WHERE on_time_flag = false) * 100.0 / COUNT(*),2) AS late_percentage
FROM 
    delivery_events
GROUP BY 
    location_city
HAVING 
    COUNT(*) >= 100
ORDER BY 
    late_percentage DESC



--Ranking facility efficiency by checking out the average ontime percentage of each facility

SELECT
    RANK() OVER (ORDER BY COUNT(*) FILTER (WHERE on_time_flag = true) * 100.0 / COUNT(*) DESC) AS performance_rank,
    facility_id,
    COUNT(*) AS total_events,
    COUNT(*) FILTER (WHERE on_time_flag = true) AS ontime_events,
    ROUND(COUNT(*) FILTER (WHERE on_time_flag = true) * 100.0 / COUNT(*),2) AS ontime_percentage,
    ROUND(AVG(detention_minutes), 2) AS avg_detention_minutes
FROM 
    delivery_events
GROUP BY 
    facility_id
HAVING
     COUNT(*) >= 100
ORDER BY
     performance_rank



--Finding the locations that handle most shipment events

SELECT
    location_city,
    location_state,
    COUNT(*) AS event_count
FROM 
    delivery_events
GROUP BY 
    location_city, location_state
ORDER BY 
    event_count DESC

