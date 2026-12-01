-- =========================================
-- 1. DRIVERS
-- =========================================

CREATE TABLE drivers (
    driver_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    termination_date DATE,
    license_number VARCHAR(50),
    license_state VARCHAR(10),
    date_of_birth DATE,
    home_terminal VARCHAR(50),
    employment_status VARCHAR(20),
    cdl_class VARCHAR(10),
    years_experience INT
);

-- =========================================
-- 2. TRUCKS
-- =========================================
CREATE TABLE trucks (
    truck_id VARCHAR(20) PRIMARY KEY,
    unit_number INT,
    make VARCHAR(50),
    model_year INT,
    vin VARCHAR(50),
    acquisition_date DATE,
    acquisition_mileage INT,
    fuel_type VARCHAR(20),
    tank_capacity_gallons INT,
    status VARCHAR(20),
    home_terminal VARCHAR(50)
);

-- =========================================
-- 3. TRAILERS
-- =========================================

CREATE TABLE trailers (
    trailer_id VARCHAR(20) PRIMARY KEY,
    trailer_number INT,
    trailer_type VARCHAR(50),
    length_feet INT,
    model_year INT,
    vin VARCHAR(50),
    acquisition_date DATE,
    status VARCHAR(20),
    current_location VARCHAR(50)
);


-- =========================================
-- 4. CUSTOMERS
-- =========================================

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    customer_type VARCHAR(50),
    credit_terms_days INT,
    primary_freight_type VARCHAR(50),
    account_status VARCHAR(20),
    contract_start_date DATE,
    annual_revenue_potential NUMERIC(12, 2)
);

-- =========================================
-- 5. FACILITIES
-- =========================================

CREATE TABLE facilities (
    facility_id VARCHAR(20) PRIMARY KEY,
    facility_name VARCHAR(100),
    facility_type VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(10),
    latitude NUMERIC(10, 6),
    longitude NUMERIC(10, 6),
    dock_doors INT,
    operating_hours VARCHAR(50)
);

-- =========================================
-- 6. ROUTES
-- =========================================
CREATE TABLE routes (
    route_id VARCHAR(20) PRIMARY KEY,
    origin_city VARCHAR(50),
    origin_state VARCHAR(10),
    destination_city VARCHAR(50),
    destination_state VARCHAR(10),
    typical_distance_miles INT,
    base_rate_per_mile NUMERIC(6, 2),
    fuel_surcharge_rate NUMERIC(6, 2),
    typical_transit_days INT
);


-- =========================================
-- 7. LOADS
-- =========================================

CREATE TABLE public.loads (
    load_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    route_id VARCHAR(20),
    load_date DATE,
    load_type VARCHAR(50),
    weight_lbs INT,
    pieces INT,
    revenue NUMERIC(12, 2),
    fuel_surcharge NUMERIC(10, 2),
    accessorial_charges NUMERIC(10, 2),
    load_status VARCHAR(20),
    booking_type VARCHAR(20)
);

-- =========================================
-- 8. TRIPS
-- =========================================

CREATE TABLE public.trips (
    trip_id VARCHAR(20) PRIMARY KEY,
    load_id VARCHAR(20),
    driver_id VARCHAR(20),
    truck_id VARCHAR(20),
    trailer_id VARCHAR(20),
    dispatch_date DATE,
    actual_distance_miles INT,
    actual_duration_hours NUMERIC(6, 2),
    fuel_gallons_used NUMERIC(8, 2),
    average_mpg NUMERIC(5, 2),
    idle_time_hours NUMERIC(6, 2),
    trip_status VARCHAR(20)
);

-- =========================================
-- 9. FUEL PURCHASES
-- =========================================

CREATE TABLE public.fuel_purchases (
    fuel_purchase_id VARCHAR(20) PRIMARY KEY,
    trip_id VARCHAR(20),
    truck_id VARCHAR(20),
    driver_id VARCHAR(20),
    purchase_date TIMESTAMP,
    location_city VARCHAR(50),
    location_state VARCHAR(10),
    gallons NUMERIC(8, 2),
    price_per_gallon NUMERIC(6, 3),
    total_cost NUMERIC(10, 2),
    fuel_card_number VARCHAR(20)
);


-- =========================================
-- 10. MAINTENANCE RECORDS
-- =========================================

CREATE TABLE public.maintenance_records (
    maintenance_id VARCHAR(20) PRIMARY KEY,
    truck_id VARCHAR(20),
    maintenance_date DATE,
    maintenance_type VARCHAR(50),
    odometer_reading INT,
    labor_hours NUMERIC(6, 2),
    labor_cost NUMERIC(10, 2),
    parts_cost NUMERIC(10, 2),
    total_cost NUMERIC(10, 2),
    facility_location VARCHAR(50),
    downtime_hours NUMERIC(6, 2),
    service_description VARCHAR(200)
);


-- =========================================
-- 11. DELIVERY EVENTS
-- =========================================

CREATE TABLE delivery_events (
    event_id VARCHAR(20) PRIMARY KEY,
    load_id VARCHAR(20) REFERENCES loads(load_id),
    trip_id VARCHAR(20) REFERENCES trips(trip_id),
    event_type VARCHAR(50),
    facility_id VARCHAR(20) REFERENCES facilities(facility_id),
    scheduled_datetime TIME,
    actual_datetime TIME,
    detention_minutes INT,
    on_time_flag BOOLEAN,
    location_city VARCHAR(100),
    location_state VARCHAR(50)
);
